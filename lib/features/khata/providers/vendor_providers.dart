import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';
import 'package:drift/drift.dart';
import '../../../core/database/app_database.dart';
import '../../../core/database/database_provider.dart';

final vendorsStreamProvider = StreamProvider<List<Vendor>>((ref) {
  final db = ref.watch(databaseProvider);
  return (db.select(db.vendors)..orderBy([(t) => OrderingTerm(expression: t.vendorName)])).watch();
});

final vendorByIdProvider = StreamProvider.family<Vendor?, String>((ref, vendorId) {
  final db = ref.watch(databaseProvider);
  return (db.select(db.vendors)..where((t) => t.id.equals(vendorId))).watchSingleOrNull();
});

final vendorTransactionsProvider = StreamProvider.family<List<VendorTransaction>, String>((ref, vendorId) {
  final db = ref.watch(databaseProvider);
  return (db.select(db.vendorTransactions)
        ..where((t) => t.vendorId.equals(vendorId))
        ..orderBy([(t) => OrderingTerm(expression: t.transactionDate, mode: OrderingMode.desc)]))
      .watch();
});

class VendorNotifier {
  final Ref ref;
  VendorNotifier(this.ref);
  VendorNotifier get notifier => this;
  AppDatabase get db => ref.read(databaseProvider);

  Future<String> createVendor({
    required String name,
    required String mobileNumber,
    String? gstNumber,
    double openingBalance = 0.0,
  }) async {
    final id = const Uuid().v4();

    await db.into(db.vendors).insert(
      VendorsCompanion.insert(
        id: id,
        vendorName: name,
        mobileNumber: mobileNumber,
        gstNumber: Value(gstNumber),
        openingBalance: Value(openingBalance),
      ),
    );

    if (openingBalance != 0.0) {
      await db.into(db.vendorTransactions).insert(
        VendorTransactionsCompanion.insert(
          id: const Uuid().v4(),
          vendorId: id,
          transactionDate: DateTime.now().millisecondsSinceEpoch,
          transactionType: 'OpeningBalance',
          referenceId: const Value(null),
          debitAmount: Value(openingBalance < 0 ? openingBalance.abs() : 0.0),
          creditAmount: Value(openingBalance > 0 ? openingBalance : 0.0),
          balanceAfter: openingBalance,
          paymentMode: const Value(null),
          notes: const Value('Opening Vendor Payable'),
        ),
      );
    }

    return id;
  }

  Future<void> recordVendorPayment({
    required String vendorId,
    required double amount,
    required String paymentMode,
    String? notes,
  }) async {
    final vendor = await (db.select(db.vendors)..where((t) => t.id.equals(vendorId))).getSingle();

    final latestTx = await (db.select(db.vendorTransactions)
          ..where((t) => t.vendorId.equals(vendorId))
          ..orderBy([(t) => OrderingTerm(expression: t.transactionDate, mode: OrderingMode.desc)])
          ..limit(1))
        .getSingleOrNull();

    final currentBalance = latestTx?.balanceAfter ?? vendor.openingBalance;
    final newBalance = currentBalance - amount; // Decreases payable

    await db.into(db.vendorTransactions).insert(
      VendorTransactionsCompanion.insert(
        id: const Uuid().v4(),
        vendorId: vendorId,
        transactionDate: DateTime.now().millisecondsSinceEpoch,
        transactionType: 'Payment (Disbursed)',
        referenceId: const Value(null),
        debitAmount: Value(amount),
        creditAmount: const Value(0.0),
        balanceAfter: newBalance,
        paymentMode: Value(paymentMode),
        notes: Value(notes ?? 'Disbursed via $paymentMode'),
      ),
    );
  }
}

final vendorNotifierProvider = Provider<VendorNotifier>((ref) {
  return VendorNotifier(ref);
});
