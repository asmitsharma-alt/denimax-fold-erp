import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';
import 'package:drift/drift.dart';
import '../../../core/database/app_database.dart';
import '../../../core/database/database_provider.dart';

final rawMaterialsStreamProvider = StreamProvider<List<RawMaterial>>((ref) {
  final db = ref.watch(databaseProvider);
  return (db.select(db.rawMaterials)..orderBy([(t) => OrderingTerm(expression: t.materialName)])).watch();
});

final materialPurchasesStreamProvider = StreamProvider<List<MaterialPurchase>>((ref) {
  final db = ref.watch(databaseProvider);
  return (db.select(db.materialPurchases)..orderBy([(t) => OrderingTerm(expression: t.purchaseDate, mode: OrderingMode.desc)])).watch();
});

final consumptionLogStreamProvider = StreamProvider<List<InventoryConsumptionData>>((ref) {
  final db = ref.watch(databaseProvider);
  return (db.select(db.inventoryConsumption)..orderBy([(t) => OrderingTerm(expression: t.consumptionDate, mode: OrderingMode.desc)])).watch();
});

class InventoryNotifier {
  final Ref ref;
  InventoryNotifier(this.ref);
  InventoryNotifier get notifier => this;
  AppDatabase get db => ref.read(databaseProvider);

  Future<String> addRawMaterial({
    required String code,
    required String name,
    required String unitOfMeasure,
    double initialStock = 0.0,
    double reorderLevel = 10.0,
  }) async {
    final id = const Uuid().v4();
    await db.into(db.rawMaterials).insert(
      RawMaterialsCompanion.insert(
        id: id,
        materialCode: code,
        materialName: name,
        unitOfMeasure: unitOfMeasure,
        currentStock: Value(initialStock),
        reorderLevel: Value(reorderLevel),
      ),
    );
    return id;
  }

  Future<void> recordPurchase({
    required String vendorId,
    required double totalAmount,
    required double paidAmount,
    required List<Map<String, dynamic>> items, // {materialId, quantity, rate, totalCost}
  }) async {
    final purchaseId = const Uuid().v4();
    final count = await db.select(db.materialPurchases).get();
    final purchaseNumber = 'PO-${DateTime.now().year}-${(count.length + 1).toString().padLeft(4, '0')}';
    final balanceDue = totalAmount - paidAmount;

    await db.transaction(() async {
      // 1. Insert Purchase
      await db.into(db.materialPurchases).insert(
        MaterialPurchasesCompanion.insert(
          id: purchaseId,
          purchaseNumber: purchaseNumber,
          vendorId: vendorId,
          purchaseDate: DateTime.now().millisecondsSinceEpoch,
          totalAmount: totalAmount,
          paidAmount: paidAmount,
          balanceDue: balanceDue,
        ),
      );

      // 2. Insert Line Items & update current stock
      for (final it in items) {
        final materialId = it['materialId'] as String;
        final qty = (it['quantity'] as num).toDouble();
        final rate = (it['rate'] as num).toDouble();
        final total = (it['totalCost'] as num).toDouble();

        await db.into(db.materialPurchaseItems).insert(
          MaterialPurchaseItemsCompanion.insert(
            id: const Uuid().v4(),
            purchaseId: purchaseId,
            materialId: materialId,
            quantity: qty,
            purchaseRate: rate,
            totalCost: total,
          ),
        );

        // Increment stock
        final mat = await (db.select(db.rawMaterials)..where((t) => t.id.equals(materialId))).getSingle();
        await (db.update(db.rawMaterials)..where((t) => t.id.equals(materialId))).write(
          RawMaterialsCompanion(currentStock: Value(mat.currentStock + qty)),
        );
      }

      // 3. Post to Vendor Khata
      final latestTx = await (db.select(db.vendorTransactions)
            ..where((t) => t.vendorId.equals(vendorId))
            ..orderBy([(t) => OrderingTerm(expression: t.transactionDate, mode: OrderingMode.desc)])
            ..limit(1))
          .getSingleOrNull();

      final currentBalance = latestTx?.balanceAfter ?? 0.0;
      final postBillBalance = currentBalance + totalAmount; // Payable increases

      await db.into(db.vendorTransactions).insert(
        VendorTransactionsCompanion.insert(
          id: const Uuid().v4(),
          vendorId: vendorId,
          transactionDate: DateTime.now().millisecondsSinceEpoch,
          transactionType: 'Purchase (Bill)',
          referenceId: Value(purchaseId),
          debitAmount: const Value(0.0),
          creditAmount: Value(totalAmount),
          balanceAfter: postBillBalance,
          paymentMode: const Value(null),
          notes: Value('Bill $purchaseNumber'),
        ),
      );

      if (paidAmount > 0) {
        final postPaymentBalance = postBillBalance - paidAmount;
        await db.into(db.vendorTransactions).insert(
          VendorTransactionsCompanion.insert(
            id: const Uuid().v4(),
            vendorId: vendorId,
            transactionDate: DateTime.now().millisecondsSinceEpoch + 100,
            transactionType: 'Payment (Disbursed)',
            referenceId: Value(purchaseId),
            debitAmount: Value(paidAmount),
            creditAmount: const Value(0.0),
            balanceAfter: postPaymentBalance,
            paymentMode: const Value('BankTransfer'),
            notes: Value('Paid on purchase $purchaseNumber'),
          ),
        );
      }
    });
  }

  Future<void> logConsumption({
    required String materialId,
    String? lotId,
    required double quantityUsed,
    required double calculatedCost,
  }) async {
    await db.transaction(() async {
      await db.into(db.inventoryConsumption).insert(
        InventoryConsumptionCompanion.insert(
          id: const Uuid().v4(),
          consumptionDate: DateTime.now().millisecondsSinceEpoch,
          materialId: materialId,
          lotId: Value(lotId),
          quantityUsed: quantityUsed,
          calculatedCost: calculatedCost,
        ),
      );

      // Decrement stock
      final mat = await (db.select(db.rawMaterials)..where((t) => t.id.equals(materialId))).getSingle();
      final updatedStock = (mat.currentStock - quantityUsed).clamp(0.0, double.infinity);
      await (db.update(db.rawMaterials)..where((t) => t.id.equals(materialId))).write(
        RawMaterialsCompanion(currentStock: Value(updatedStock)),
      );
    });
  }
}

final inventoryNotifierProvider = Provider<InventoryNotifier>((ref) {
  return InventoryNotifier(ref);
});
