import 'package:drift/drift.dart';
import 'connection.dart';
import 'tables.dart';

part 'app_database.g.dart';

@DriftDatabase(tables: [
  Customers,
  WashingOrders,
  OrderLots,
  WashingProcesses,
  WashingOrderItems,
  OrderDispatches,
  Invoices,
  CustomerTransactions,
  Vendors,
  VendorTransactions,
  RawMaterials,
  MaterialPurchases,
  MaterialPurchaseItems,
  InventoryConsumption,
  Staff,
  StaffAttendance,
  SalaryRecords,
  MiscellaneousExpenses,
])
class AppDatabase extends _$AppDatabase {
  AppDatabase([QueryExecutor? e]) : super(e ?? openDatabaseConnection());

  @override
  int get schemaVersion => 2;

  @override
  MigrationStrategy get migration {
    return MigrationStrategy(
      onCreate: (Migrator m) async {
        await m.createAll();
        await seedDefaultData();
      },
      onUpgrade: (Migrator m, int from, int to) async {
        if (from < 2) {
          await m.addColumn(staff, staff.joiningDate);
          await m.addColumn(invoices, invoices.challanNumber);
        }
      },
    );
  }

  /// Seeds standard processes and initial test data
  Future<void> seedDefaultData() async {
    final existingProcesses = await select(washingProcesses).get();
    if (existingProcesses.isEmpty) {
      final defaultProcesses = [
        WashingProcessesCompanion.insert(
          id: 'proc_dx',
          processCode: 'DX',
          processName: 'Standard Denim Wash',
          defaultRate: 25.0,
        ),
        WashingProcessesCompanion.insert(
          id: 'proc_dx2',
          processCode: 'DX2',
          processName: 'Double Processing Wash',
          defaultRate: 5.0,
        ),
        WashingProcessesCompanion.insert(
          id: 'proc_ice',
          processCode: 'ICE',
          processName: 'Ice Wash / Light Bleach',
          defaultRate: 5.0,
        ),
        WashingProcessesCompanion.insert(
          id: 'proc_semi',
          processCode: 'SEMI',
          processName: 'Semi Wash Treatment',
          defaultRate: 5.0,
        ),
        WashingProcessesCompanion.insert(
          id: 'proc_monkey',
          processCode: 'MONKEY',
          processName: 'Monkey Spray / Scraping Finish',
          defaultRate: 15.0,
        ),
        WashingProcessesCompanion.insert(
          id: 'proc_wh',
          processCode: 'WH',
          processName: 'Whisker Treatment',
          defaultRate: 10.0,
        ),
        WashingProcessesCompanion.insert(
          id: 'proc_tag',
          processCode: 'TAG',
          processName: 'Tagging Application',
          defaultRate: 5.0,
        ),
        WashingProcessesCompanion.insert(
          id: 'proc_towell',
          processCode: 'TOWELL',
          processName: 'Towel Bleach Wash',
          defaultRate: 15.0,
        ),
      ];

      for (final p in defaultProcesses) {
        await into(washingProcesses).insertOnConflictUpdate(p);
      }
    }

    final existingMaterials = await select(rawMaterials).get();
    if (existingMaterials.isEmpty) {
      final rawMaterialsInit = [
        RawMaterialsCompanion.insert(
          id: 'mat_enz_01',
          materialCode: 'ENZ-01',
          materialName: 'Cellulase Bio-Enzyme',
          unitOfMeasure: 'Litre',
          currentStock: const Value(250.0),
          reorderLevel: const Value(50.0),
        ),
        RawMaterialsCompanion.insert(
          id: 'mat_blc_02',
          materialCode: 'BLC-02',
          materialName: 'Sodium Hypochlorite Bleach',
          unitOfMeasure: 'Litre',
          currentStock: const Value(400.0),
          reorderLevel: const Value(100.0),
        ),
        RawMaterialsCompanion.insert(
          id: 'mat_sft_03',
          materialCode: 'SFT-03',
          materialName: 'Silicone Softener DX',
          unitOfMeasure: 'Litre',
          currentStock: const Value(180.0),
          reorderLevel: const Value(30.0),
        ),
        RawMaterialsCompanion.insert(
          id: 'mat_det_04',
          materialCode: 'DET-04',
          materialName: 'Heavy Industrial Detergent',
          unitOfMeasure: 'Bag',
          currentStock: const Value(35.0),
          reorderLevel: const Value(10.0),
        ),
        RawMaterialsCompanion.insert(
          id: 'mat_pms_05',
          materialCode: 'PMS-05',
          materialName: 'Pumice Stone Turkish Med',
          unitOfMeasure: 'Kg',
          currentStock: const Value(600.0),
          reorderLevel: const Value(150.0),
        ),
      ];

      for (final rm in rawMaterialsInit) {
        await into(rawMaterials).insertOnConflictUpdate(rm);
      }
    }
  }
}
