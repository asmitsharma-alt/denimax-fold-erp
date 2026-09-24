import 'package:denimax_fold_erp/core/database/app_database.dart';
import 'package:denimax_fold_erp/core/database/database_provider.dart';
import 'package:denimax_fold_erp/features/reports/providers/reporting_providers.dart';
import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:uuid/uuid.dart';

void main() {
  late AppDatabase db;
  late ProviderContainer container;

  setUp(() async {
    db = AppDatabase(NativeDatabase.memory());
    await db.seedDefaultData();
    container = ProviderContainer(
      overrides: [
        databaseProvider.overrideWithValue(db),
      ],
    );
  });

  tearDown(() async {
    container.dispose();
    await db.close();
  });

  test('Accrual Integrity Test: ₹2,00,000 revenue, ₹40,000 staff, ₹25,000 chem, ₹10,000 electricity = ₹1,25,000 operating profit', () async {
    final testDate = DateTime(2026, 9, 15);
    final monthYear = '09-2026';

    // 1. Create Customer & Washing Order & Invoice of ₹2,00,000
    final custId = const Uuid().v4();
    await db.into(db.customers).insert(
      CustomersCompanion.insert(
        id: custId,
        customerCode: 'CUST-002',
        customerName: 'Rahman Textiles',
        mobileNumber: '9988776655',
        createdAt: testDate.millisecondsSinceEpoch,
      ),
    );

    final orderId = const Uuid().v4();
    await db.into(db.washingOrders).insert(
      WashingOrdersCompanion.insert(
        id: orderId,
        orderNumber: 'ORD-2026-999',
        customerId: custId,
        orderDate: testDate.millisecondsSinceEpoch,
        garmentType: 'Jeans',
        totalPieces: 8000,
        status: 'Completed',
        createdAt: testDate.millisecondsSinceEpoch,
      ),
    );

    await db.into(db.invoices).insert(
      InvoicesCompanion.insert(
        id: const Uuid().v4(),
        invoiceNumber: 'INV-2026-999',
        customerId: custId,
        orderId: orderId,
        invoiceDate: testDate.millisecondsSinceEpoch,
        subtotal: 200000.0,
        finalTotal: 200000.0,
        status: 'Unpaid', // Customer has NOT paid yet!
      ),
    );

    // 2. Accrue Staff Salary of ₹40,000
    final staffId = const Uuid().v4();
    await db.into(db.staff).insert(
      StaffCompanion.insert(
        id: staffId,
        staffCode: 'EMP-001',
        fullName: 'Iqbal Washing Master',
        mobileNumber: '9123456780',
        designation: 'Washing Master',
        salaryType: 'Monthly',
        baseSalaryRate: 40000.0,
      ),
    );

    await db.into(db.salaryRecords).insert(
      SalaryRecordsCompanion.insert(
        id: const Uuid().v4(),
        staffId: staffId,
        monthYear: monthYear,
        calculatedGross: 40000.0,
        deductions: 0.0,
        netPayable: 40000.0,
        paidAmount: const Value(0.0), // Unpaid salary liability!
        balanceDue: 40000.0,
        isApproved: const Value(1),
      ),
    );

    // 3. Chemical Consumed of ₹25,000 (matched to washed lot)
    final matId = 'mat_enz_01';
    await db.into(db.inventoryConsumption).insert(
      InventoryConsumptionCompanion.insert(
        id: const Uuid().v4(),
        consumptionDate: testDate.millisecondsSinceEpoch,
        materialId: matId,
        quantityUsed: 100.0,
        calculatedCost: 25000.0,
      ),
    );

    // 4. Incurred Electricity overhead of ₹10,000
    await db.into(db.miscellaneousExpenses).insert(
      MiscellaneousExpensesCompanion.insert(
        id: const Uuid().v4(),
        expenseDate: testDate.millisecondsSinceEpoch,
        category: 'Electricity / EB',
        amount: 10000.0,
        paidAmount: 0.0, // Bill received, not yet paid!
        paymentMode: 'Cash',
      ),
    );

    // Fetch report from provider
    final report = await container.read(monthlyFinancialReportProvider(monthYear).future);

    expect(report.recognizedRevenue, equals(200000.0));
    expect(report.staffCostsAccrued, equals(40000.0));
    expect(report.rawMaterialsConsumedCost, equals(25000.0));
    expect(report.miscellaneousOverheadCost, equals(10000.0));
    expect(report.totalOperatingExpenses, equals(75000.0));
    expect(report.netOperatingProfit, equals(125000.0));

    // Cash flow: Customer has paid 0, no expenses paid out yet
    expect(report.cashCollected, equals(0.0));
    expect(report.cashDisbursed, equals(0.0));
    expect(report.netCashFlow, equals(0.0));
  });

  test('Factory UAT Financial Accuracy Test: ₹5,00,000 revenue, ₹80,000 staff, ₹50,000 chem, ₹30,000 electricity = ₹3,40,000 profit', () async {
    final testDate = DateTime(2026, 9, 20);
    final monthYear = '09-2026';

    // 1. Create Customer & Washing Order & Invoice of ₹5,00,000
    final custId = const Uuid().v4();
    await db.into(db.customers).insert(
      CustomersCompanion.insert(
        id: custId,
        customerCode: 'CUST-UAT-01',
        customerName: 'Rajesh Denim Textiles',
        mobileNumber: '9876543210',
        createdAt: testDate.millisecondsSinceEpoch,
      ),
    );

    final orderId = const Uuid().v4();
    await db.into(db.washingOrders).insert(
      WashingOrdersCompanion.insert(
        id: orderId,
        orderNumber: 'ORD-2026-UAT',
        customerId: custId,
        orderDate: testDate.millisecondsSinceEpoch,
        garmentType: 'Jeans',
        totalPieces: 20000,
        status: 'Completed',
        createdAt: testDate.millisecondsSinceEpoch,
      ),
    );

    await db.into(db.invoices).insert(
      InvoicesCompanion.insert(
        id: const Uuid().v4(),
        invoiceNumber: 'INV-2026-UAT',
        customerId: custId,
        orderId: orderId,
        invoiceDate: testDate.millisecondsSinceEpoch,
        subtotal: 500000.0,
        finalTotal: 500000.0,
        status: 'Unpaid',
      ),
    );

    // 2. Accrue Staff Salary of ₹80,000
    final staffId = const Uuid().v4();
    await db.into(db.staff).insert(
      StaffCompanion.insert(
        id: staffId,
        staffCode: 'EMP-UAT-01',
        fullName: 'Master Operator Team',
        mobileNumber: '9876500000',
        designation: 'Washing Master',
        salaryType: 'Monthly',
        baseSalaryRate: 80000.0,
      ),
    );

    await db.into(db.salaryRecords).insert(
      SalaryRecordsCompanion.insert(
        id: const Uuid().v4(),
        staffId: staffId,
        monthYear: monthYear,
        calculatedGross: 80000.0,
        deductions: 0.0,
        netPayable: 80000.0,
        paidAmount: const Value(0.0),
        balanceDue: 80000.0,
        isApproved: const Value(1),
      ),
    );

    // 3. Chemical Consumed of ₹50,000
    await db.into(db.inventoryConsumption).insert(
      InventoryConsumptionCompanion.insert(
        id: const Uuid().v4(),
        consumptionDate: testDate.millisecondsSinceEpoch,
        materialId: 'mat_enz_01',
        quantityUsed: 200.0,
        calculatedCost: 50000.0,
      ),
    );

    // 4. Incurred Electricity overhead of ₹30,000
    await db.into(db.miscellaneousExpenses).insert(
      MiscellaneousExpensesCompanion.insert(
        id: const Uuid().v4(),
        expenseDate: testDate.millisecondsSinceEpoch,
        category: 'Electricity / EB',
        amount: 30000.0,
        paidAmount: 0.0,
        paymentMode: 'Bank Transfer',
      ),
    );

    // Fetch report from provider
    final report = await container.read(monthlyFinancialReportProvider(monthYear).future);

    expect(report.recognizedRevenue, equals(500000.0));
    expect(report.staffCostsAccrued, equals(80000.0));
    expect(report.rawMaterialsConsumedCost, equals(50000.0));
    expect(report.miscellaneousOverheadCost, equals(30000.0));
    expect(report.totalOperatingExpenses, equals(160000.0));
    expect(report.netOperatingProfit, equals(340000.0));
    expect(report.operatingProfitMargin, closeTo(68.0, 0.01));
  });
}
