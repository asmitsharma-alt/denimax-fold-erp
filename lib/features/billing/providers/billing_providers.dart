import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';
import 'package:drift/drift.dart';
import '../../../core/database/app_database.dart';
import '../../../core/database/database_provider.dart';
import '../../customers/providers/customer_providers.dart';

final invoicesStreamProvider = StreamProvider<List<Invoice>>((ref) {
  final db = ref.watch(databaseProvider);
  return (db.select(db.invoices)..orderBy([(t) => OrderingTerm(expression: t.invoiceDate, mode: OrderingMode.desc)])).watch();
});

final invoiceByIdProvider = StreamProvider.family<Invoice?, String>((ref, invoiceId) {
  final db = ref.watch(databaseProvider);
  return (db.select(db.invoices)..where((t) => t.id.equals(invoiceId))).watchSingleOrNull();
});

final invoicesByCustomerIdProvider = StreamProvider.family<List<Invoice>, String>((ref, customerId) {
  final db = ref.watch(databaseProvider);
  return (db.select(db.invoices)
        ..where((t) => t.customerId.equals(customerId))
        ..orderBy([(t) => OrderingTerm(expression: t.invoiceDate, mode: OrderingMode.desc)]))
      .watch();
});

final invoicesByOrderIdProvider = StreamProvider.family<List<Invoice>, String>((ref, orderId) {
  final db = ref.watch(databaseProvider);
  return (db.select(db.invoices)
        ..where((t) => t.orderId.equals(orderId))
        ..orderBy([(t) => OrderingTerm(expression: t.invoiceDate, mode: OrderingMode.desc)]))
      .watch();
});

class InvoiceBilledDetails {
  final int totalBilledPieces;
  final Map<String, int> lotBilledPieces;
  final Map<String, List<WashingOrderItem>> lotItemsMap;
  final List<OrderDispatch> targetDispatches;
  final double billedSubtotal;

  InvoiceBilledDetails({
    required this.totalBilledPieces,
    required this.lotBilledPieces,
    required this.lotItemsMap,
    required this.targetDispatches,
    required this.billedSubtotal,
  });
}

class BillingNotifier {
  final Ref ref;
  BillingNotifier(this.ref);
  BillingNotifier get notifier => this;
  AppDatabase get db => ref.read(databaseProvider);

  /// Resolves exact dispatched pieces and scaled lot items for an invoice.
  /// If an invoice was created with pre-dispatch totals (e.g. 50 intake pcs) and dispatches (e.g. 40 pcs)
  /// were later recorded, this method automatically updates the stored invoice to match.
  Future<InvoiceBilledDetails> getInvoiceBilledDetails(Invoice invoice, {bool autoHeal = true}) async {
    final order = await (db.select(db.washingOrders)..where((t) => t.id.equals(invoice.orderId))).getSingle();
    final lots = await (db.select(db.orderLots)..where((t) => t.orderId.equals(invoice.orderId))).get();
    final allDispatches = await (db.select(db.orderDispatches)
          ..where((t) => t.orderId.equals(invoice.orderId))
          ..orderBy([(t) => OrderingTerm(expression: t.dispatchDate, mode: OrderingMode.asc)]))
        .get();

    List<OrderDispatch> targetDispatches = [];
    if (invoice.challanNumber != null && invoice.challanNumber!.trim().isNotEmpty) {
      final challanSet = invoice.challanNumber!
          .split(',')
          .map((s) => s.trim())
          .where((s) => s.isNotEmpty)
          .toSet();
      targetDispatches = allDispatches.where((d) => challanSet.contains(d.challanNumber.trim())).toList();
    }

    // If no matching dispatches found by challan, but dispatches exist for this order
    if (targetDispatches.isEmpty && allDispatches.isNotEmpty) {
      final orderInvoices = await (db.select(db.invoices)..where((t) => t.orderId.equals(invoice.orderId))).get();
      if (orderInvoices.length <= 1) {
        targetDispatches = allDispatches;
      }
    }

    final lotBilledPieces = <String, int>{};
    int totalBilledPieces = 0;

    if (targetDispatches.isNotEmpty) {
      for (final d in targetDispatches) {
        lotBilledPieces[d.lotId] = (lotBilledPieces[d.lotId] ?? 0) + d.quantity;
        totalBilledPieces += d.quantity;
      }
    } else {
      // Pre-dispatch / intake: use lot intake pieces
      for (final lot in lots) {
        lotBilledPieces[lot.id] = lot.lotPieces;
        totalBilledPieces += lot.lotPieces;
      }
      if (totalBilledPieces == 0) {
        totalBilledPieces = order.totalPieces;
      }
    }

    final lotItemsMap = <String, List<WashingOrderItem>>{};
    double calculatedSubtotal = 0.0;

    for (final lot in lots) {
      final rawItems = await (db.select(db.washingOrderItems)..where((t) => t.lotId.equals(lot.id))).get();
      final billedPcs = lotBilledPieces[lot.id] ?? (targetDispatches.isEmpty ? lot.lotPieces : 0);

      if (rawItems.isNotEmpty) {
        lotItemsMap[lot.id] = rawItems.map((item) {
          final lineAmt = billedPcs * item.rateApplied;
          calculatedSubtotal += lineAmt;
          return WashingOrderItem(
            id: item.id,
            lotId: item.lotId,
            processCode: item.processCode,
            rateApplied: item.rateApplied,
            quantity: billedPcs,
            totalAmount: lineAmt,
          );
        }).toList();
      } else if (billedPcs > 0) {
        final lineAmt = billedPcs * 25.0;
        calculatedSubtotal += lineAmt;
        lotItemsMap[lot.id] = [
          WashingOrderItem(
            id: 'fallback-${lot.id}',
            lotId: lot.id,
            processCode: 'DX',
            rateApplied: 25.0,
            quantity: billedPcs,
            totalAmount: lineAmt,
          ),
        ];
      } else {
        lotItemsMap[lot.id] = [];
      }
    }

    // Auto-heal stale invoice if dispatches exist and subtotal was calculated from pre-dispatch intake
    if (autoHeal && targetDispatches.isNotEmpty && (invoice.subtotal - calculatedSubtotal).abs() > 0.01) {
      final assignedChallan = (invoice.challanNumber != null && invoice.challanNumber!.trim().isNotEmpty)
          ? invoice.challanNumber
          : targetDispatches.map((d) => d.challanNumber).toSet().join(', ');

      final newFinalTotal = (calculatedSubtotal - invoice.discountAmount) + invoice.taxAmount;

      await (db.update(db.invoices)..where((t) => t.id.equals(invoice.id))).write(
        InvoicesCompanion(
          subtotal: Value(calculatedSubtotal),
          finalTotal: Value(newFinalTotal),
          challanNumber: Value(assignedChallan),
        ),
      );

      // Update customer ledger debit transaction
      await (db.update(db.customerTransactions)
            ..where((t) => t.referenceId.equals(invoice.id) & t.transactionType.equals('Debit (Invoice)')))
          .write(
        CustomerTransactionsCompanion(
          debitAmount: Value(newFinalTotal),
          notes: Value(assignedChallan != null
              ? 'Invoice for Challan: $assignedChallan (${invoice.invoiceNumber})'
              : 'Billed for Order ${order.orderNumber} (${invoice.invoiceNumber})'),
        ),
      );

      await ref.read(customerNotifierProvider).recalculateCustomerLedger(invoice.customerId);
    }

    return InvoiceBilledDetails(
      totalBilledPieces: totalBilledPieces,
      lotBilledPieces: lotBilledPieces,
      lotItemsMap: lotItemsMap,
      targetDispatches: targetDispatches,
      billedSubtotal: calculatedSubtotal,
    );
  }

  Future<String> generateInvoiceForOrder({
    required String orderId,
    String? challanNumber, // If specific challan or null for consolidated / all dispatches
    double discountAmount = 0.0,
    double taxAmount = 0.0,
    bool markPaidImmediately = false,
    String? paymentMode,
  }) async {
    final order = await (db.select(db.washingOrders)..where((t) => t.id.equals(orderId))).getSingle();
    final lots = await (db.select(db.orderLots)..where((t) => t.orderId.equals(orderId))).get();
    final existingInvoices = await (db.select(db.invoices)..where((t) => t.orderId.equals(orderId))).get();
    final allDispatches = await (db.select(db.orderDispatches)
          ..where((t) => t.orderId.equals(orderId))
          ..orderBy([(t) => OrderingTerm(expression: t.dispatchDate, mode: OrderingMode.desc)]))
        .get();

    final List<OrderDispatch> targetDispatches;
    final String? assignedChallanNumber;

    if (challanNumber != null && challanNumber.trim().isNotEmpty) {
      targetDispatches = allDispatches.where((d) => d.challanNumber == challanNumber.trim()).toList();
      assignedChallanNumber = challanNumber.trim();
    } else {
      targetDispatches = allDispatches;
      assignedChallanNumber = allDispatches.isNotEmpty
          ? allDispatches.map((d) => d.challanNumber).toSet().join(', ')
          : null;
    }

    // 1. Strict Duplicate Invoice Prevention
    if (challanNumber != null && challanNumber.trim().isNotEmpty) {
      // Check if an invoice was already generated for this exact challan
      final alreadyForChallan = existingInvoices.where((i) => i.challanNumber == challanNumber.trim()).firstOrNull;
      if (alreadyForChallan != null) {
        return alreadyForChallan.id;
      }
    } else {
      // Consolidated bill: check if consolidated invoice already exists
      final existingConsolidated = existingInvoices.where((i) {
        if (i.challanNumber == null || i.challanNumber!.trim().isEmpty) return false;
        return i.challanNumber!.contains(',');
      }).firstOrNull;
      if (existingConsolidated != null) {
        return existingConsolidated.id;
      }
    }

    // Check if an unattached pre-dispatch invoice exists (created when dispatches were 0)
    final unattachedInvoice = existingInvoices.where((i) => i.challanNumber == null || i.challanNumber!.trim().isEmpty).firstOrNull;
    if (allDispatches.isEmpty && unattachedInvoice != null) {
      return unattachedInvoice.id;
    }

    // 2. Compute Subtotal based on actual good dispatched pieces (damaged pieces excluded!)
    double subtotal = 0.0;

    if (targetDispatches.isNotEmpty) {
      for (final dispatch in targetDispatches) {
        final items = await (db.select(db.washingOrderItems)..where((t) => t.lotId.equals(dispatch.lotId))).get();
        if (items.isNotEmpty) {
          for (final item in items) {
            subtotal += dispatch.quantity * item.rateApplied;
          }
        } else {
          final lot = lots.where((l) => l.id == dispatch.lotId).firstOrNull ?? lots.firstOrNull;
          if (lot != null) {
            final allItems = await (db.select(db.washingOrderItems)..where((t) => t.lotId.equals(lot.id))).get();
            final lotUnitRate = allItems.fold(0.0, (sum, it) => sum + it.rateApplied);
            subtotal += dispatch.quantity * (lotUnitRate > 0 ? lotUnitRate : 25.0);
          } else {
            subtotal += dispatch.quantity * 25.0;
          }
        }
      }
    } else {
      // Pre-dispatch / intake fallback: sum order items
      for (final lot in lots) {
        final items = await (db.select(db.washingOrderItems)..where((t) => t.lotId.equals(lot.id))).get();
        for (final item in items) {
          subtotal += item.totalAmount;
        }
      }
    }

    final finalTotal = (subtotal - discountAmount) + taxAmount;

    // 3. If an unattached pre-dispatch invoice already exists and dispatches are now present:
    // Update the unattached invoice in-place rather than creating a duplicate debit!
    if (unattachedInvoice != null && targetDispatches.isNotEmpty) {
      await db.transaction(() async {
        await (db.update(db.invoices)..where((t) => t.id.equals(unattachedInvoice.id))).write(
          InvoicesCompanion(
            subtotal: Value(subtotal),
            discountAmount: Value(discountAmount),
            taxAmount: Value(taxAmount),
            finalTotal: Value(finalTotal),
            challanNumber: Value(assignedChallanNumber),
            status: markPaidImmediately ? const Value('Paid') : Value(unattachedInvoice.status),
          ),
        );

        // Update customer ledger debit entry
        await (db.update(db.customerTransactions)
              ..where((t) => t.referenceId.equals(unattachedInvoice.id) & t.transactionType.equals('Debit (Invoice)')))
            .write(
          CustomerTransactionsCompanion(
            debitAmount: Value(finalTotal),
            notes: Value(assignedChallanNumber != null
                ? 'Invoice for Challan: $assignedChallanNumber (${unattachedInvoice.invoiceNumber})'
                : 'Billed for Order ${order.orderNumber} (${unattachedInvoice.invoiceNumber})'),
          ),
        );

        // If markPaidImmediately
        if (markPaidImmediately && paymentMode != null) {
          await (db.update(db.customerTransactions)
                ..where((t) => t.referenceId.equals(unattachedInvoice.id) & t.transactionType.equals('Credit (Payment)')))
              .write(
            CustomerTransactionsCompanion(
              creditAmount: Value(finalTotal),
              paymentMode: Value(paymentMode),
            ),
          );
        }

        // Complete order if final
        await (db.update(db.washingOrders)..where((t) => t.id.equals(orderId))).write(
          const WashingOrdersCompanion(status: Value('Completed')),
        );
      });

      await ref.read(customerNotifierProvider).recalculateCustomerLedger(order.customerId);
      return unattachedInvoice.id;
    }

    final invoiceId = const Uuid().v4();
    final count = await db.select(db.invoices).get();
    final invoiceNumber = 'INV-${DateTime.now().year}-${(count.length + 1).toString().padLeft(4, '0')}';

    await db.transaction(() async {
      // 1. Insert Invoice
      await db.into(db.invoices).insert(
        InvoicesCompanion.insert(
          id: invoiceId,
          invoiceNumber: invoiceNumber,
          customerId: order.customerId,
          orderId: order.id,
          invoiceDate: DateTime.now().millisecondsSinceEpoch,
          subtotal: subtotal,
          discountAmount: Value(discountAmount),
          taxAmount: Value(taxAmount),
          finalTotal: finalTotal,
          challanNumber: Value(assignedChallanNumber),
          status: markPaidImmediately ? 'Paid' : 'Unpaid',
        ),
      );

      // 2. Fetch current customer Khata balance
      final latestTx = await (db.select(db.customerTransactions)
            ..where((t) => t.customerId.equals(order.customerId))
            ..orderBy([(t) => OrderingTerm(expression: t.transactionDate, mode: OrderingMode.desc)])
            ..limit(1))
          .getSingleOrNull();

      final currentBalance = latestTx?.balanceAfter ?? 0.0;
      final postInvoiceBalance = currentBalance + finalTotal;

      // 3. Financial Decoupling: Debit Customer Khata
      await db.into(db.customerTransactions).insert(
        CustomerTransactionsCompanion.insert(
          id: const Uuid().v4(),
          customerId: order.customerId,
          transactionDate: DateTime.now().millisecondsSinceEpoch,
          transactionType: 'Debit (Invoice)',
          referenceId: Value(invoiceId),
          debitAmount: Value(finalTotal),
          creditAmount: const Value(0.0),
          balanceAfter: postInvoiceBalance,
          paymentMode: const Value(null),
          notes: Value(assignedChallanNumber != null
              ? 'Invoice for Challan: $assignedChallanNumber ($invoiceNumber)'
              : 'Billed for Order ${order.orderNumber} ($invoiceNumber)'),
        ),
      );

      // 4. If paid immediately, record credit payment
      if (markPaidImmediately && paymentMode != null) {
        final postPaymentBalance = postInvoiceBalance - finalTotal;
        await db.into(db.customerTransactions).insert(
          CustomerTransactionsCompanion.insert(
            id: const Uuid().v4(),
            customerId: order.customerId,
            transactionDate: DateTime.now().millisecondsSinceEpoch + 100,
            transactionType: 'Credit (Payment)',
            referenceId: Value(invoiceId),
            debitAmount: const Value(0.0),
            creditAmount: Value(finalTotal),
            balanceAfter: postPaymentBalance,
            paymentMode: Value(paymentMode),
            notes: Value('Settled immediately via $paymentMode for $invoiceNumber'),
          ),
        );
      }

      // 5. Update order status to Completed
      await (db.update(db.washingOrders)..where((t) => t.id.equals(orderId))).write(
        const WashingOrdersCompanion(status: Value('Completed')),
      );
    });

    // Automatically check and allocate date-wise if customer already has credits/advance
    await ref.read(customerNotifierProvider).allocatePaymentsToInvoices(order.customerId);

    return invoiceId;
  }
}

final invoiceBilledDetailsProvider = FutureProvider.family<InvoiceBilledDetails, Invoice>((ref, invoice) async {
  return ref.watch(billingNotifierProvider).getInvoiceBilledDetails(invoice);
});

final billingNotifierProvider = Provider<BillingNotifier>((ref) {
  return BillingNotifier(ref);
});

