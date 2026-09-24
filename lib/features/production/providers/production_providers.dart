import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';
import 'package:drift/drift.dart';
import '../../../core/database/app_database.dart';
import '../../../core/database/database_provider.dart';

final washingProcessesStreamProvider = StreamProvider<List<WashingProcess>>((ref) {
  final db = ref.watch(databaseProvider);
  return db.select(db.washingProcesses).watch();
});

final ordersStreamProvider = StreamProvider.family<List<WashingOrder>, String?>((ref, statusFilter) {
  final db = ref.watch(databaseProvider);
  final query = db.select(db.washingOrders);
  if (statusFilter != null && statusFilter.isNotEmpty && statusFilter != 'All') {
    query.where((t) => t.status.equals(statusFilter));
  }
  query.orderBy([(t) => OrderingTerm(expression: t.createdAt, mode: OrderingMode.desc)]);
  return query.watch();
});

final orderByIdProvider = StreamProvider.family<WashingOrder?, String>((ref, orderId) {
  final db = ref.watch(databaseProvider);
  return (db.select(db.washingOrders)..where((t) => t.id.equals(orderId))).watchSingleOrNull();
});

final lotsByOrderIdProvider = StreamProvider.family<List<OrderLot>, String>((ref, orderId) {
  final db = ref.watch(databaseProvider);
  return (db.select(db.orderLots)..where((t) => t.orderId.equals(orderId))).watch();
});

final itemsByLotIdProvider = StreamProvider.family<List<WashingOrderItem>, String>((ref, lotId) {
  final db = ref.watch(databaseProvider);
  return (db.select(db.washingOrderItems)..where((t) => t.lotId.equals(lotId))).watch();
});

final dispatchesByOrderIdProvider = StreamProvider.family<List<OrderDispatch>, String>((ref, orderId) {
  final db = ref.watch(databaseProvider);
  return (db.select(db.orderDispatches)..where((t) => t.orderId.equals(orderId))).watch();
});

class LotAllocationDraft {
  final String lotNumber;
  final int lotPieces;
  final String preWashStatus;
  final String? remarks;
  final Map<String, int> processQuantities; // processCode -> quantity

  LotAllocationDraft({
    required this.lotNumber,
    required this.lotPieces,
    required this.preWashStatus,
    this.remarks,
    required this.processQuantities,
  });

  int get totalAllocatedPieces => processQuantities.values.fold(0, (sum, q) => sum + q);
  int get unallocatedPieces => 0;
  bool get isOverAllocated => false;
  bool get isFullyAllocated => processQuantities.isNotEmpty;
}

class ProductionNotifier {
  final Ref ref;
  ProductionNotifier(this.ref);
  ProductionNotifier get notifier => this;
  AppDatabase get db => ref.read(databaseProvider);

  Future<String> createOrderWithLots({
    required String customerId,
    required String garmentType,
    String? specialInstructions,
    required List<LotAllocationDraft> lotDrafts,
  }) async {
    // Validate overall
    int totalPieces = 0;
    for (final lot in lotDrafts) {
      if (lot.lotPieces <= 0) {
        throw Exception('Lot ${lot.lotNumber} received pieces must be greater than zero!');
      }
      if (lot.processQuantities.isEmpty) {
        throw Exception('Lot ${lot.lotNumber} must have at least one washing treatment selected!');
      }
      totalPieces += lot.lotPieces;
    }

    final orderId = const Uuid().v4();
    final count = await db.select(db.washingOrders).get();
    final orderNumber = 'ORD-${DateTime.now().year}-${(count.length + 1).toString().padLeft(4, '0')}';

    // Fetch live process rates to lock them in snapshot
    final processes = await db.select(db.washingProcesses).get();
    final rateMap = {for (var p in processes) p.processCode: p.defaultRate};

    await db.transaction(() async {
      await db.into(db.washingOrders).insert(
        WashingOrdersCompanion.insert(
          id: orderId,
          orderNumber: orderNumber,
          customerId: customerId,
          orderDate: DateTime.now().millisecondsSinceEpoch,
          garmentType: garmentType,
          totalPieces: totalPieces,
          status: 'InProcess',
          specialInstructions: Value(specialInstructions),
          createdAt: DateTime.now().millisecondsSinceEpoch,
        ),
      );

      for (final lot in lotDrafts) {
        final lotId = const Uuid().v4();
        await db.into(db.orderLots).insert(
          OrderLotsCompanion.insert(
            id: lotId,
            orderId: orderId,
            lotNumber: lot.lotNumber,
            lotPieces: lot.lotPieces,
            preWashStatus: lot.preWashStatus,
            remarks: Value(lot.remarks),
          ),
        );

        for (final entry in lot.processQuantities.entries) {
          if (entry.value > 0) {
            final rate = rateMap[entry.key] ?? 25.0; // Locked rate
            await db.into(db.washingOrderItems).insert(
              WashingOrderItemsCompanion.insert(
                id: const Uuid().v4(),
                lotId: lotId,
                processCode: entry.key,
                quantity: entry.value,
                rateApplied: rate,
                totalAmount: (entry.value * rate).toDouble(),
              ),
            );
          }
        }
      }
    });

    return orderId;
  }

  Future<void> updateOrderStatus(String orderId, String newStatus) async {
    await (db.update(db.washingOrders)..where((t) => t.id.equals(orderId))).write(
      WashingOrdersCompanion(status: Value(newStatus)),
    );
  }

  Future<void> recordDispatch({
    required String orderId,
    required String lotId,
    required String receivingFirm,
    required String challanNumber,
    required int quantity,
    bool isFinalDispatch = false,
    int damagedPieces = 0,
    String? gatePassSignature,
    String? notes,
  }) async {
    await db.transaction(() async {
      String? combinedNotes = notes;
      if (damagedPieces > 0) {
        final damagedTag = 'Damaged/Rejected: $damagedPieces pcs';
        combinedNotes = (combinedNotes != null && combinedNotes.isNotEmpty)
            ? '$damagedTag | $combinedNotes'
            : damagedTag;
      }

      await db.into(db.orderDispatches).insert(
        OrderDispatchesCompanion.insert(
          id: const Uuid().v4(),
          orderId: orderId,
          lotId: lotId,
          dispatchDate: DateTime.now().millisecondsSinceEpoch,
          receivingFirm: receivingFirm,
          challanNumber: challanNumber,
          quantity: quantity,
          gatePassSignature: Value(gatePassSignature),
          notes: Value(combinedNotes),
        ),
      );

      // Check if all pieces for this order have been dispatched or if explicitly marked final
      final order = await (db.select(db.washingOrders)..where((t) => t.id.equals(orderId))).getSingle();
      final dispatches = await (db.select(db.orderDispatches)..where((t) => t.orderId.equals(orderId))).get();
      final totalDispatched = dispatches.fold(0, (sum, d) => sum + d.quantity);

      if (isFinalDispatch || (totalDispatched + damagedPieces >= order.totalPieces)) {
        await (db.update(db.washingOrders)..where((t) => t.id.equals(orderId))).write(
          const WashingOrdersCompanion(status: Value('Dispatched')),
        );
      }
    });
  }

  Future<void> updateProcessRate(String processId, double newRate) async {
    await (db.update(db.washingProcesses)..where((t) => t.id.equals(processId))).write(
      WashingProcessesCompanion(
        defaultRate: Value(newRate),
      ),
    );
  }

  Future<void> resetProcessRatesToDefaults() async {
    const defaults = {
      'DX': 25.0,
      'DX2': 5.0,
      'ICE': 5.0,
      'SEMI': 5.0,
      'MONKEY': 15.0,
      'WH': 10.0,
      'TAG': 5.0,
      'TOWELL': 15.0,
    };
    await db.transaction(() async {
      for (final entry in defaults.entries) {
        await (db.update(db.washingProcesses)..where((t) => t.processCode.equals(entry.key))).write(
          WashingProcessesCompanion(
            defaultRate: Value(entry.value),
          ),
        );
      }
    });
  }
}

final productionNotifierProvider = Provider<ProductionNotifier>((ref) {
  return ProductionNotifier(ref);
});
