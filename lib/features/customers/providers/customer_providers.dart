import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';
import 'package:drift/drift.dart';
import '../../../core/database/app_database.dart';
import '../../../core/database/database_provider.dart';

final customersStreamProvider = StreamProvider<List<Customer>>((ref) {
  final db = ref.watch(databaseProvider);
  return (db.select(db.customers)..orderBy([(t) => OrderingTerm(expression: t.customerName)])).watch();
});

final customerByIdProvider = StreamProvider.family<Customer?, String>((ref, customerId) {
  final db = ref.watch(databaseProvider);
  return (db.select(db.customers)..where((t) => t.id.equals(customerId))).watchSingleOrNull();
});

final customerTransactionsProvider = StreamProvider.family<List<CustomerTransaction>, String>((ref, customerId) {
  final db = ref.watch(databaseProvider);
  return (db.select(db.customerTransactions)
        ..where((t) => t.customerId.equals(customerId))
        ..orderBy([(t) => OrderingTerm(expression: t.transactionDate, mode: OrderingMode.desc)]))
      .watch();
});

class CustomerNotifier {
  final Ref ref;
  CustomerNotifier(this.ref);
  CustomerNotifier get notifier => this;
  AppDatabase get db => ref.read(databaseProvider);

  Future<String> createCustomer({
    required String name,
    String? companyName,
    required String mobileNumber,
    String? address,
    String? gstNumber,
    double openingBalance = 0.0,
  }) async {
    final id = const Uuid().v4();
    final count = await db.select(db.customers).get();
    final code = 'CUST-${(count.length + 1).toString().padLeft(3, '0')}';

    await db.into(db.customers).insert(
      CustomersCompanion.insert(
        id: id,
        customerCode: code,
        customerName: name,
        companyName: Value(companyName),
        mobileNumber: mobileNumber,
        address: Value(address),
        gstNumber: Value(gstNumber),
        openingBalance: Value(openingBalance),
        createdAt: DateTime.now().millisecondsSinceEpoch,
      ),
    );

    // If opening balance > 0, create an initial opening balance ledger entry
    if (openingBalance != 0.0) {
      await db.into(db.customerTransactions).insert(
        CustomerTransactionsCompanion.insert(
          id: const Uuid().v4(),
          customerId: id,
          transactionDate: DateTime.now().millisecondsSinceEpoch,
          transactionType: 'OpeningBalance',
          referenceId: const Value(null),
          debitAmount: Value(openingBalance > 0 ? openingBalance : 0.0),
          creditAmount: Value(openingBalance < 0 ? openingBalance.abs() : 0.0),
          balanceAfter: openingBalance,
          paymentMode: const Value(null),
          notes: const Value('Opening Ledger Balance'),
        ),
      );
    }

    return id;
  }

  Future<void> recordPayment({
    required String customerId,
    required double amount,
    required String paymentMode,
    String? referenceId,
    String? notes,
  }) async {
    final customer = await (db.select(db.customers)..where((t) => t.id.equals(customerId))).getSingle();

    final latestTx = await (db.select(db.customerTransactions)
          ..where((t) => t.customerId.equals(customerId))
          ..orderBy([(t) => OrderingTerm(expression: t.transactionDate, mode: OrderingMode.desc)])
          ..limit(1))
        .getSingleOrNull();

    final currentBalance = latestTx?.balanceAfter ?? customer.openingBalance;
    final newBalance = currentBalance - amount;

    await db.into(db.customerTransactions).insert(
      CustomerTransactionsCompanion.insert(
        id: const Uuid().v4(),
        customerId: customerId,
        transactionDate: DateTime.now().millisecondsSinceEpoch,
        transactionType: 'Credit (Payment)',
        referenceId: Value(referenceId),
        debitAmount: const Value(0.0),
        creditAmount: Value(amount),
        balanceAfter: newBalance,
        paymentMode: Value(paymentMode),
        notes: Value(notes ?? 'Payment received via $paymentMode'),
      ),
    );

    // Auto-update invoices date-wise (oldest to newest): Unpaid -> Paid / PartiallyPaid
    await allocatePaymentsToInvoices(customerId);
  }

  /// Allocates customer payments against invoices date-wise (FIFO: oldest unpaid invoice first).
  /// Updates invoice statuses: 'Paid' when fully covered, 'PartiallyPaid' if partially covered, or 'Unpaid'.
  Future<void> allocatePaymentsToInvoices(String customerId) async {
    final customer = await (db.select(db.customers)..where((t) => t.id.equals(customerId))).getSingleOrNull();
    if (customer == null) return;

    // 1. Fetch total credits from customer transactions
    final allTxs = await (db.select(db.customerTransactions)..where((t) => t.customerId.equals(customerId))).get();
    final totalCredits = allTxs.fold<double>(0.0, (sum, tx) => sum + tx.creditAmount);

    // Opening balance (if positive debit) is absorbed by credits first
    final openingBalance = customer.openingBalance > 0 ? customer.openingBalance : 0.0;
    double availableCredit = (totalCredits - openingBalance).clamp(0.0, double.infinity);

    // 2. Fetch all non-cancelled invoices for this customer ordered by invoiceDate ASC
    final customerInvoices = await (db.select(db.invoices)
          ..where((t) => t.customerId.equals(customerId) & t.status.isNotValue('Cancelled'))
          ..orderBy([(t) => OrderingTerm(expression: t.invoiceDate, mode: OrderingMode.asc)]))
        .get();

    for (final inv in customerInvoices) {
      if (availableCredit >= inv.finalTotal) {
        if (inv.status != 'Paid') {
          await (db.update(db.invoices)..where((t) => t.id.equals(inv.id))).write(
            const InvoicesCompanion(status: Value('Paid')),
          );
        }
        availableCredit -= inv.finalTotal;
      } else if (availableCredit > 0) {
        if (inv.status != 'PartiallyPaid') {
          await (db.update(db.invoices)..where((t) => t.id.equals(inv.id))).write(
            const InvoicesCompanion(status: Value('PartiallyPaid')),
          );
        }
        availableCredit = 0.0;
      } else {
        if (inv.status != 'Unpaid') {
          await (db.update(db.invoices)..where((t) => t.id.equals(inv.id))).write(
            const InvoicesCompanion(status: Value('Unpaid')),
          );
        }
      }
    }
  }

  /// Recalculates running balance for all ledger transactions of a customer in chronological order
  /// and automatically synchronizes invoice payment allocations.
  Future<void> recalculateCustomerLedger(String customerId) async {
    final customer = await (db.select(db.customers)..where((t) => t.id.equals(customerId))).getSingleOrNull();
    if (customer == null) return;

    final txs = await (db.select(db.customerTransactions)
          ..where((t) => t.customerId.equals(customerId))
          ..orderBy([(t) => OrderingTerm(expression: t.transactionDate, mode: OrderingMode.asc)]))
        .get();

    double runningBalance = 0.0;
    for (final tx in txs) {
      if (tx.transactionType == 'OpeningBalance') {
        runningBalance = tx.debitAmount > 0 ? tx.debitAmount : -tx.creditAmount;
      } else {
        runningBalance = runningBalance + tx.debitAmount - tx.creditAmount;
      }
      if ((tx.balanceAfter - runningBalance).abs() > 0.001) {
        await (db.update(db.customerTransactions)..where((t) => t.id.equals(tx.id))).write(
          CustomerTransactionsCompanion(balanceAfter: Value(runningBalance)),
        );
      }
    }
    await allocatePaymentsToInvoices(customerId);
  }
}

final customerNotifierProvider = Provider<CustomerNotifier>((ref) {
  return CustomerNotifier(ref);
});

