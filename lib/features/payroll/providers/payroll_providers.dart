import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';
import 'package:drift/drift.dart';
import '../../../core/database/app_database.dart';
import '../../../core/database/database_provider.dart';

final staffStreamProvider = StreamProvider<List<StaffMember>>((ref) {
  final db = ref.watch(databaseProvider);
  return (db.select(db.staff)..where((t) => t.isActive.equals(1))).watch();
});

final attendanceForDateProvider = StreamProvider.family<List<StaffAttendanceRecord>, DateTime>((ref, date) {
  final db = ref.watch(databaseProvider);
  final startOfDay = DateTime(date.year, date.month, date.day).millisecondsSinceEpoch;
  final endOfDay = DateTime(date.year, date.month, date.day, 23, 59, 59).millisecondsSinceEpoch;
  return (db.select(db.staffAttendance)
        ..where((t) => t.attendanceDate.isBiggerOrEqualValue(startOfDay) & t.attendanceDate.isSmallerOrEqualValue(endOfDay)))
      .watch();
});

final salaryRecordsStreamProvider = StreamProvider.family<List<SalaryRecord>, String>((ref, monthYear) {
  final db = ref.watch(databaseProvider);
  return (db.select(db.salaryRecords)..where((t) => t.monthYear.equals(monthYear))).watch();
});

final staffAttendanceForMonthProvider = StreamProvider.family<List<StaffAttendanceRecord>, ({String staffId, int year, int month})>((ref, arg) {
  final db = ref.watch(databaseProvider);
  final startOfMonth = DateTime(arg.year, arg.month, 1).millisecondsSinceEpoch;
  final endOfMonth = DateTime(arg.year, arg.month + 1, 0, 23, 59, 59).millisecondsSinceEpoch;
  return (db.select(db.staffAttendance)
        ..where((t) => t.staffId.equals(arg.staffId) & t.attendanceDate.isBiggerOrEqualValue(startOfMonth) & t.attendanceDate.isSmallerOrEqualValue(endOfMonth)))
      .watch();
});

class PayrollNotifier {
  final Ref ref;
  PayrollNotifier(this.ref);
  PayrollNotifier get notifier => this;
  AppDatabase get db => ref.read(databaseProvider);

  Future<String> addStaff({
    required String name,
    required String mobileNumber,
    required String designation,
    required String salaryType, // Monthly, Daily, PieceRate
    required double baseSalaryRate,
    DateTime? joiningDate,
  }) async {
    final id = const Uuid().v4();
    final count = await db.select(db.staff).get();
    final code = 'EMP-${(count.length + 1).toString().padLeft(3, '0')}';
    final joinMillis = (joiningDate ?? DateTime.now()).millisecondsSinceEpoch;

    await db.into(db.staff).insert(
      StaffCompanion.insert(
        id: id,
        staffCode: code,
        fullName: name,
        mobileNumber: mobileNumber,
        designation: designation,
        salaryType: salaryType,
        baseSalaryRate: baseSalaryRate,
        joiningDate: Value(joinMillis),
        isActive: const Value(1),
      ),
    );

    return id;
  }

  Future<void> clearAttendance({
    required String staffId,
    required DateTime date,
  }) async {
    final startOfDay = DateTime(date.year, date.month, date.day).millisecondsSinceEpoch;
    final endOfDay = DateTime(date.year, date.month, date.day, 23, 59, 59).millisecondsSinceEpoch;

    await (db.delete(db.staffAttendance)
          ..where((t) => t.staffId.equals(staffId) & t.attendanceDate.isBiggerOrEqualValue(startOfDay) & t.attendanceDate.isSmallerOrEqualValue(endOfDay)))
        .go();
  }

  Future<void> markAttendance({
    required String staffId,
    required DateTime date,
    required String status,
    int unitsCompleted = 0,
  }) async {
    final startOfDay = DateTime(date.year, date.month, date.day).millisecondsSinceEpoch;
    final endOfDay = DateTime(date.year, date.month, date.day, 23, 59, 59).millisecondsSinceEpoch;

    final existing = await (db.select(db.staffAttendance)
          ..where((t) => t.staffId.equals(staffId) & t.attendanceDate.isBiggerOrEqualValue(startOfDay) & t.attendanceDate.isSmallerOrEqualValue(endOfDay)))
        .getSingleOrNull();

    if (existing != null) {
      await (db.update(db.staffAttendance)..where((t) => t.id.equals(existing.id))).write(
        StaffAttendanceCompanion(
          status: Value(status),
          unitsCompleted: Value(unitsCompleted),
        ),
      );
    } else {
      await db.into(db.staffAttendance).insert(
        StaffAttendanceCompanion.insert(
          id: const Uuid().v4(),
          staffId: staffId,
          attendanceDate: date.millisecondsSinceEpoch,
          status: status,
          unitsCompleted: Value(unitsCompleted),
        ),
      );
    }
  }

  /// Calculates gross, deductions, and net payable for staff member for a specific month
  Future<void> calculateAndApproveSalary({
    required String staffId,
    required String monthYear, // 'MM-yyyy'
    double customDeductions = 0.0,
  }) async {
    final employee = await (db.select(db.staff)..where((t) => t.id.equals(staffId))).getSingle();

    final parts = monthYear.split('-');
    final month = int.parse(parts[0]);
    final year = int.parse(parts[1]);

    final startOfMonth = DateTime(year, month, 1).millisecondsSinceEpoch;
    final endOfMonth = DateTime(year, month + 1, 0, 23, 59, 59).millisecondsSinceEpoch;
    final totalDaysInMonth = DateTime(year, month + 1, 0).day;

    final attendances = await (db.select(db.staffAttendance)
          ..where((t) => t.staffId.equals(staffId) & t.attendanceDate.isBiggerOrEqualValue(startOfMonth) & t.attendanceDate.isSmallerOrEqualValue(endOfMonth)))
        .get();

    double calculatedGross = 0.0;

    switch (employee.salaryType) {
      case 'Monthly':
        double paidDays = 0.0;
        for (final att in attendances) {
          if (att.status == 'Present' || att.status == 'PaidLeave' || att.status == 'WeeklyOff') {
            paidDays += 1.0;
          } else if (att.status == 'HalfDay') {
            paidDays += 0.5;
          }
        }
        // If employee has unmarked days, assume standard attendance or proportional calculation
        final effectiveDays = paidDays > 0 ? paidDays : totalDaysInMonth.toDouble();
        calculatedGross = (employee.baseSalaryRate / totalDaysInMonth) * effectiveDays;
        break;

      case 'Daily':
        double earnedDays = 0.0;
        for (final att in attendances) {
          if (att.status == 'Present' || att.status == 'PaidLeave') {
            earnedDays += 1.0;
          } else if (att.status == 'HalfDay') {
            earnedDays += 0.5;
          }
        }
        calculatedGross = earnedDays * employee.baseSalaryRate;
        break;

      case 'PieceRate':
        int totalUnits = 0;
        for (final att in attendances) {
          totalUnits += att.unitsCompleted.toInt();
        }
        calculatedGross = (totalUnits * employee.baseSalaryRate).toDouble();
        break;

      default:
        calculatedGross = employee.baseSalaryRate;
    }

    final netPayable = (calculatedGross - customDeductions).clamp(0.0, double.infinity);

    final existingRecord = await (db.select(db.salaryRecords)
          ..where((t) => t.staffId.equals(staffId) & t.monthYear.equals(monthYear)))
        .getSingleOrNull();

    if (existingRecord != null) {
      await (db.update(db.salaryRecords)..where((t) => t.id.equals(existingRecord.id))).write(
        SalaryRecordsCompanion(
          calculatedGross: Value(calculatedGross),
          deductions: Value(customDeductions),
          netPayable: Value(netPayable),
          balanceDue: Value(netPayable - existingRecord.paidAmount),
          isApproved: const Value(1),
        ),
      );
    } else {
      await db.into(db.salaryRecords).insert(
        SalaryRecordsCompanion.insert(
          id: const Uuid().v4(),
          staffId: staffId,
          monthYear: monthYear,
          calculatedGross: calculatedGross,
          deductions: customDeductions,
          netPayable: netPayable,
          paidAmount: const Value(0.0),
          balanceDue: netPayable,
          isApproved: const Value(1),
        ),
      );
    }
  }

  Future<void> disburseSalaryPayment({
    required String recordId,
    required double amount,
  }) async {
    final record = await (db.select(db.salaryRecords)..where((t) => t.id.equals(recordId))).getSingle();
    final newPaid = record.paidAmount + amount;
    final newBalance = (record.netPayable - newPaid).clamp(0.0, double.infinity);

    await (db.update(db.salaryRecords)..where((t) => t.id.equals(recordId))).write(
      SalaryRecordsCompanion(
        paidAmount: Value(newPaid),
        balanceDue: Value(newBalance),
      ),
    );
  }
}

final payrollNotifierProvider = Provider<PayrollNotifier>((ref) {
  return PayrollNotifier(ref);
});
