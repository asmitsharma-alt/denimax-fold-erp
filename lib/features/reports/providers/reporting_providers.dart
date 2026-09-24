import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:drift/drift.dart';
import '../../../core/database/database_provider.dart';

class MonthlyFinancialReport {
  final String monthYear; // e.g. '09-2026'
  final int invoiceCount;
  final double recognizedRevenue;

  // Three Pillars of Operating Expenses
  final double staffCostsAccrued;
  final double rawMaterialsConsumedCost;
  final double miscellaneousOverheadCost;

  final double totalOperatingExpenses;
  final double netOperatingProfit;

  // Cash Flow Metrics
  final double cashCollected;
  final double cashDisbursed;
  final double netCashFlow;

  // Detailed breakdowns
  final Map<String, double> expenseCategoryBreakdown;
  final Map<String, int> processPopularity;

  MonthlyFinancialReport({
    required this.monthYear,
    required this.invoiceCount,
    required this.recognizedRevenue,
    required this.staffCostsAccrued,
    required this.rawMaterialsConsumedCost,
    required this.miscellaneousOverheadCost,
    required this.totalOperatingExpenses,
    required this.netOperatingProfit,
    required this.cashCollected,
    required this.cashDisbursed,
    required this.netCashFlow,
    required this.expenseCategoryBreakdown,
    required this.processPopularity,
  });

  double get operatingProfitMargin => recognizedRevenue > 0 ? (netOperatingProfit / recognizedRevenue) * 100 : 0.0;
}

final monthlyFinancialReportProvider = FutureProvider.family<MonthlyFinancialReport, String>((ref, monthYear) async {
  final db = ref.watch(databaseProvider);

  final parts = monthYear.split('-');
  final month = int.parse(parts[0]);
  final year = int.parse(parts[1]);

  final startOfMonth = DateTime(year, month, 1).millisecondsSinceEpoch;
  final endOfMonth = DateTime(year, month + 1, 0, 23, 59, 59).millisecondsSinceEpoch;

  // 1. Recognized Revenue: All confirmed & billed invoices within month
  final monthlyInvoices = await (db.select(db.invoices)
        ..where((t) => t.invoiceDate.isBiggerOrEqualValue(startOfMonth) & t.invoiceDate.isSmallerOrEqualValue(endOfMonth)))
      .get();

  final recognizedRevenue = monthlyInvoices.fold(0.0, (sum, inv) => sum + inv.finalTotal);

  // 2. Pillar 1: Staff Costs (Accrued wages for the month)
  final salaryRecords = await (db.select(db.salaryRecords)..where((t) => t.monthYear.equals(monthYear))).get();
  final staffCostsAccrued = salaryRecords.fold(0.0, (sum, r) => sum + r.netPayable);

  // 3. Pillar 2: Raw Materials Consumed (matched to washed lots)
  final consumptions = await (db.select(db.inventoryConsumption)
        ..where((t) => t.consumptionDate.isBiggerOrEqualValue(startOfMonth) & t.consumptionDate.isSmallerOrEqualValue(endOfMonth)))
      .get();
  final rawMaterialsConsumedCost = consumptions.fold(0.0, (sum, c) => sum + c.calculatedCost);

  // 4. Pillar 3: Miscellaneous Factory Overhead
  final overheadExpenses = await (db.select(db.miscellaneousExpenses)
        ..where((t) => t.expenseDate.isBiggerOrEqualValue(startOfMonth) & t.expenseDate.isSmallerOrEqualValue(endOfMonth)))
      .get();
  final miscellaneousOverheadCost = overheadExpenses.fold(0.0, (sum, e) => sum + e.amount);

  // Total Operating Expenses & Net Operating Profit
  final totalOperatingExpenses = staffCostsAccrued + rawMaterialsConsumedCost + miscellaneousOverheadCost;
  final netOperatingProfit = recognizedRevenue - totalOperatingExpenses;

  // 5. Cash Flow Calculations
  // Cash Inflow: Customer payments received during month
  final customerTxs = await (db.select(db.customerTransactions)
        ..where((t) => t.transactionDate.isBiggerOrEqualValue(startOfMonth) & t.transactionDate.isSmallerOrEqualValue(endOfMonth)))
      .get();
  final cashCollected = customerTxs.fold(0.0, (sum, tx) => sum + tx.creditAmount);

  // Cash Outflows: Actual disbursements made
  final staffCashPaid = salaryRecords.fold(0.0, (sum, r) => sum + r.paidAmount);
  final purchases = await (db.select(db.materialPurchases)
        ..where((t) => t.purchaseDate.isBiggerOrEqualValue(startOfMonth) & t.purchaseDate.isSmallerOrEqualValue(endOfMonth)))
      .get();
  final vendorPurchasesPaid = purchases.fold(0.0, (sum, p) => sum + p.paidAmount);
  final overheadCashPaid = overheadExpenses.fold(0.0, (sum, e) => sum + e.paidAmount);

  final cashDisbursed = staffCashPaid + vendorPurchasesPaid + overheadCashPaid;
  final netCashFlow = cashCollected - cashDisbursed;

  // Breakdown dictionaries
  final expenseCategoryBreakdown = <String, double>{
    'Staff Costs': staffCostsAccrued,
    'Materials Consumed': rawMaterialsConsumedCost,
  };
  for (final exp in overheadExpenses) {
    expenseCategoryBreakdown[exp.category] = (expenseCategoryBreakdown[exp.category] ?? 0.0) + exp.amount;
  }

  // Process popularity
  final processPopularity = <String, int>{};
  for (final inv in monthlyInvoices) {
    final lots = await (db.select(db.orderLots)..where((t) => t.orderId.equals(inv.orderId))).get();
    for (final lot in lots) {
      final items = await (db.select(db.washingOrderItems)..where((t) => t.lotId.equals(lot.id))).get();
      for (final item in items) {
        processPopularity[item.processCode] = (processPopularity[item.processCode] ?? 0) + item.quantity;
      }
    }
  }

  return MonthlyFinancialReport(
    monthYear: monthYear,
    invoiceCount: monthlyInvoices.length,
    recognizedRevenue: recognizedRevenue,
    staffCostsAccrued: staffCostsAccrued,
    rawMaterialsConsumedCost: rawMaterialsConsumedCost,
    miscellaneousOverheadCost: miscellaneousOverheadCost,
    totalOperatingExpenses: totalOperatingExpenses,
    netOperatingProfit: netOperatingProfit,
    cashCollected: cashCollected,
    cashDisbursed: cashDisbursed,
    netCashFlow: netCashFlow,
    expenseCategoryBreakdown: expenseCategoryBreakdown,
    processPopularity: processPopularity,
  );
});
