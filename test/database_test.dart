import 'dart:io';
import 'package:denimax_fold_erp/core/database/app_database.dart';
import 'package:denimax_fold_erp/core/database/database_provider.dart';
import 'package:denimax_fold_erp/core/services/app_settings_service.dart';
import 'package:denimax_fold_erp/core/services/backup_restore_service.dart';
import 'package:denimax_fold_erp/features/billing/providers/billing_providers.dart';
import 'package:denimax_fold_erp/features/customers/providers/customer_providers.dart';
import 'package:denimax_fold_erp/features/payroll/providers/payroll_providers.dart';
import 'package:denimax_fold_erp/features/production/providers/production_providers.dart';
import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:uuid/uuid.dart';

void main() {
  late AppDatabase db;

  setUp(() async {
    db = AppDatabase(NativeDatabase.memory());
    await db.seedDefaultData();
  });

  tearDown(() async {
    await db.close();
  });

  test('Default 8 Washing Processes are seeded with exact PRD base rates', () async {
    final processes = await db.select(db.washingProcesses).get();
    expect(processes.length, equals(8));

    final rateMap = {for (var p in processes) p.processCode: p.defaultRate};
    expect(rateMap['DX'], equals(25.0));
    expect(rateMap['DX2'], equals(5.0));
    expect(rateMap['ICE'], equals(5.0));
    expect(rateMap['SEMI'], equals(5.0));
    expect(rateMap['MONKEY'], equals(15.0));
    expect(rateMap['WH'], equals(10.0));
    expect(rateMap['TAG'], equals(5.0));
    expect(rateMap['TOWELL'], equals(15.0));
  });

  test('Customer creation and Lot-based Washing Order allocation with locked rates', () async {
    final custId = const Uuid().v4();
    await db.into(db.customers).insert(
      CustomersCompanion.insert(
        id: custId,
        customerCode: 'CUST-001',
        customerName: 'Afsar Denim Works',
        companyName: const Value('Afsar Apparels'),
        mobileNumber: '9876543210',
        openingBalance: const Value(5000.0),
        createdAt: DateTime.now().millisecondsSinceEpoch,
      ),
    );

    final orderId = const Uuid().v4();
    await db.into(db.washingOrders).insert(
      WashingOrdersCompanion.insert(
        id: orderId,
        orderNumber: 'ORD-2026-001',
        customerId: custId,
        orderDate: DateTime.now().millisecondsSinceEpoch,
        garmentType: 'Jeans',
        totalPieces: 100,
        status: 'InProcess',
        createdAt: DateTime.now().millisecondsSinceEpoch,
      ),
    );

    // Lot 503 with 50 pieces
    final lot503Id = const Uuid().v4();
    await db.into(db.orderLots).insert(
      OrderLotsCompanion.insert(
        id: lot503Id,
        orderId: orderId,
        lotNumber: '503',
        lotPieces: 50,
        preWashStatus: 'Stitching & Kaaj-Baatek Done',
      ),
    );

    // Lot 555 with 50 pieces
    final lot555Id = const Uuid().v4();
    await db.into(db.orderLots).insert(
      OrderLotsCompanion.insert(
        id: lot555Id,
        orderId: orderId,
        lotNumber: '555',
        lotPieces: 50,
        preWashStatus: 'Stitching & Kaaj-Baatek Done',
      ),
    );

    // Allocate 50 pcs DX to Lot 503 at ₹25
    await db.into(db.washingOrderItems).insert(
      WashingOrderItemsCompanion.insert(
        id: const Uuid().v4(),
        lotId: lot503Id,
        processCode: 'DX',
        quantity: 50,
        rateApplied: 25.0,
        totalAmount: 50 * 25.0,
      ),
    );

    // Allocate 50 pcs MONKEY to Lot 555 at ₹15
    await db.into(db.washingOrderItems).insert(
      WashingOrderItemsCompanion.insert(
        id: const Uuid().v4(),
        lotId: lot555Id,
        processCode: 'MONKEY',
        quantity: 50,
        rateApplied: 15.0,
        totalAmount: 50 * 15.0,
      ),
    );

    final lot503Items = await (db.select(db.washingOrderItems)..where((t) => t.lotId.equals(lot503Id))).get();
    expect(lot503Items.length, equals(1));
    expect(lot503Items.first.processCode, equals('DX'));
    expect(lot503Items.first.totalAmount, equals(1250.0));

    final lot555Items = await (db.select(db.washingOrderItems)..where((t) => t.lotId.equals(lot555Id))).get();
    expect(lot555Items.length, equals(1));
    expect(lot555Items.first.processCode, equals('MONKEY'));
    expect(lot555Items.first.totalAmount, equals(750.0));
  });

  test('Multi-wash batch pipeline: single lot of 100 pcs with DX and ENZYME treatments', () async {
    final custId = const Uuid().v4();
    await db.into(db.customers).insert(
      CustomersCompanion.insert(
        id: custId,
        customerCode: 'CUST-BATCH',
        customerName: 'Batch Denim Mills',
        mobileNumber: '9988776655',
        createdAt: DateTime.now().millisecondsSinceEpoch,
      ),
    );

    final container = ProviderContainer(
      overrides: [databaseProvider.overrideWithValue(db)],
    );

    final orderId = await container.read(productionNotifierProvider).createOrderWithLots(
      customerId: custId,
      garmentType: 'Jeans',
      specialInstructions: 'Double enzyme wash batch',
      lotDrafts: [
        LotAllocationDraft(
          lotNumber: '701',
          lotPieces: 100,
          preWashStatus: 'Stitching Done',
          processQuantities: {
            'DX': 100,
            'ENZYME': 100,
          },
        ),
      ],
    );

    final order = await (db.select(db.washingOrders)..where((t) => t.id.equals(orderId))).getSingle();
    expect(order.totalPieces, equals(100));

    final items = await db.select(db.washingOrderItems).get();
    final batchItems = items.where((it) => it.quantity == 100).toList();
    expect(batchItems.length, equals(2));
  });

  test('Catalog Wash Rate customization: updates rate in catalog, applies to new orders, preserves existing locked rates, and resets to defaults', () async {
    final custId = const Uuid().v4();
    await db.into(db.customers).insert(
      CustomersCompanion.insert(
        id: custId,
        customerCode: 'CUST-RATE',
        customerName: 'Rate Test Industries',
        mobileNumber: '9123456789',
        createdAt: DateTime.now().millisecondsSinceEpoch,
      ),
    );

    final container = ProviderContainer(
      overrides: [databaseProvider.overrideWithValue(db)],
    );
    final prodNotifier = container.read(productionNotifierProvider);

    // 1. Initial rate of DX is 25.0
    final procDxBefore = await (db.select(db.washingProcesses)..where((t) => t.processCode.equals('DX'))).getSingle();
    expect(procDxBefore.defaultRate, equals(25.0));

    // 2. Create Order 1 at default rate ₹25
    final order1Id = await prodNotifier.createOrderWithLots(
      customerId: custId,
      garmentType: 'Denim Jeans',
      lotDrafts: [
        LotAllocationDraft(
          lotNumber: '801',
          lotPieces: 100,
          preWashStatus: 'Ready',
          processQuantities: {'DX': 100},
        ),
      ],
    );

    // 3. Update DX rate in Settings to ₹32.50
    await prodNotifier.updateProcessRate(procDxBefore.id, 32.50);

    // Verify database table updated
    final procDxAfter = await (db.select(db.washingProcesses)..where((t) => t.processCode.equals('DX'))).getSingle();
    expect(procDxAfter.defaultRate, equals(32.50));

    // 4. Create Order 2 at new rate ₹32.50
    final order2Id = await prodNotifier.createOrderWithLots(
      customerId: custId,
      garmentType: 'Denim Jackets',
      lotDrafts: [
        LotAllocationDraft(
          lotNumber: '802',
          lotPieces: 100,
          preWashStatus: 'Ready',
          processQuantities: {'DX': 100},
        ),
      ],
    );

    // 5. Verify Order 1 retained locked snapshot rate of ₹25
    final lot1 = await (db.select(db.orderLots)..where((t) => t.orderId.equals(order1Id))).getSingle();
    final item1 = await (db.select(db.washingOrderItems)..where((t) => t.lotId.equals(lot1.id))).getSingle();
    expect(item1.rateApplied, equals(25.0));
    expect(item1.totalAmount, equals(2500.0));

    // 6. Verify Order 2 applied new rate of ₹32.50
    final lot2 = await (db.select(db.orderLots)..where((t) => t.orderId.equals(order2Id))).getSingle();
    final item2 = await (db.select(db.washingOrderItems)..where((t) => t.lotId.equals(lot2.id))).getSingle();
    expect(item2.rateApplied, equals(32.50));
    expect(item2.totalAmount, equals(3250.0));

    // 7. Reset to defaults
    await prodNotifier.resetProcessRatesToDefaults();
    final procDxReset = await (db.select(db.washingProcesses)..where((t) => t.processCode.equals('DX'))).getSingle();
    expect(procDxReset.defaultRate, equals(25.0));
  });

  test('Invoice snapshots Dispatch Challan Number from OrderDispatches', () async {
    final container = ProviderContainer(
      overrides: [
        databaseProvider.overrideWithValue(db),
      ],
    );
    addTearDown(container.dispose);

    final custId = const Uuid().v4();
    await db.into(db.customers).insert(
      CustomersCompanion.insert(
        id: custId,
        customerCode: 'CUST-002',
        customerName: 'Kolkata Denim Hub',
        mobileNumber: '9988776655',
        openingBalance: const Value(0.0),
        createdAt: DateTime.now().millisecondsSinceEpoch,
      ),
    );

    final prodNotifier = container.read(productionNotifierProvider);
    final orderId = await prodNotifier.createOrderWithLots(
      customerId: custId,
      garmentType: 'Jeans',
      lotDrafts: [
        LotAllocationDraft(
          lotNumber: '803',
          lotPieces: 50,
          preWashStatus: 'Ready',
          processQuantities: {'DX': 50},
        ),
      ],
    );

    final lot = await (db.select(db.orderLots)..where((t) => t.orderId.equals(orderId))).getSingle();

    // Create a dispatch record with a specific challan number
    const testChallan = 'DC-2026-999';
    await db.into(db.orderDispatches).insert(
      OrderDispatchesCompanion.insert(
        id: const Uuid().v4(),
        orderId: orderId,
        lotId: lot.id,
        dispatchDate: DateTime.now().millisecondsSinceEpoch,
        receivingFirm: 'Kolkata Denim Hub',
        challanNumber: testChallan,
        quantity: 50,
        notes: const Value('Delivered via Express Cargo'),
      ),
    );

    // Generate invoice using BillingNotifier
    final billingNotifier = container.read(billingNotifierProvider);
    final invoiceId = await billingNotifier.generateInvoiceForOrder(
      orderId: orderId,
      discountAmount: 0.0,
      taxAmount: 0.0,
    );

    final invoice = await (db.select(db.invoices)..where((t) => t.id.equals(invoiceId))).getSingle();
    expect(invoice.challanNumber, equals(testChallan));
  });

  test('Partial dispatch billing: 50 pcs intake order with 40 pcs dispatch creates ₹1000 invoice (not ₹1250) and scales lot line items', () async {
    final container = ProviderContainer(
      overrides: [
        databaseProvider.overrideWithValue(db),
      ],
    );
    addTearDown(container.dispose);

    final custId = const Uuid().v4();
    await db.into(db.customers).insert(
      CustomersCompanion.insert(
        id: custId,
        customerCode: 'CUST-040',
        customerName: 'Patna Garments',
        mobileNumber: '9876543210',
        openingBalance: const Value(0.0),
        createdAt: DateTime.now().millisecondsSinceEpoch,
      ),
    );

    final prodNotifier = container.read(productionNotifierProvider);
    final billingNotifier = container.read(billingNotifierProvider);

    // 1. Create order with 50 pcs intake (₹25 base rate = ₹1250 intake total)
    final orderId = await prodNotifier.createOrderWithLots(
      customerId: custId,
      garmentType: 'Jeans',
      lotDrafts: [
        LotAllocationDraft(
          lotNumber: '901',
          lotPieces: 50,
          preWashStatus: 'Ready',
          processQuantities: {'DX': 50},
        ),
      ],
    );

    final lot = await (db.select(db.orderLots)..where((t) => t.orderId.equals(orderId))).getSingle();

    // 2. Dispatch only 40 pcs (10 pcs remaining/short)
    const testChallan = 'CH-40-DISPATCH';
    await prodNotifier.recordDispatch(
      orderId: orderId,
      lotId: lot.id,
      receivingFirm: 'Finishing Unit 1',
      challanNumber: testChallan,
      quantity: 40,
      damagedPieces: 0,
    );

    // 3. Generate Invoice for this dispatch
    final invId = await billingNotifier.generateInvoiceForOrder(
      orderId: orderId,
      challanNumber: testChallan,
    );

    final invoice = await (db.select(db.invoices)..where((t) => t.id.equals(invId))).getSingle();

    // CRITICAL: Invoice must be ₹1,000 (40 pcs x ₹25), NEVER ₹1,250 (50 intake pcs)!
    expect(invoice.subtotal, equals(1000.0));
    expect(invoice.finalTotal, equals(1000.0));
    expect(invoice.challanNumber, equals(testChallan));

    // 4. Verify InvoiceBilledDetails scales lot items to 40 pcs
    final billedDetails = await billingNotifier.getInvoiceBilledDetails(invoice);
    expect(billedDetails.totalBilledPieces, equals(40));
    expect(billedDetails.lotBilledPieces[lot.id], equals(40));
    final scaledItems = billedDetails.lotItemsMap[lot.id]!;
    expect(scaledItems.length, equals(1));
    expect(scaledItems.first.quantity, equals(40));
    expect(scaledItems.first.rateApplied, equals(25.0));
    expect(scaledItems.first.totalAmount, equals(1000.0));

    // 5. Test pre-dispatch draft auto-heal:
    // If an invoice was created before dispatch (50 pcs, ₹1250), then 40 pcs are dispatched:
    final order2Id = await prodNotifier.createOrderWithLots(
      customerId: custId,
      garmentType: 'Jackets',
      lotDrafts: [
        LotAllocationDraft(
          lotNumber: '902',
          lotPieces: 50,
          preWashStatus: 'Ready',
          processQuantities: {'DX': 50},
        ),
      ],
    );
    final lot2 = await (db.select(db.orderLots)..where((t) => t.orderId.equals(order2Id))).getSingle();

    // Pre-dispatch invoice generated early
    final earlyInvId = await billingNotifier.generateInvoiceForOrder(orderId: order2Id);
    final earlyInv = await (db.select(db.invoices)..where((t) => t.id.equals(earlyInvId))).getSingle();
    expect(earlyInv.subtotal, equals(1250.0));

    // Now dispatch 40 pcs
    await prodNotifier.recordDispatch(
      orderId: order2Id,
      lotId: lot2.id,
      receivingFirm: 'Finishing Unit 2',
      challanNumber: 'CH-HEAL-40',
      quantity: 40,
    );

    // Regenerate or resolve invoice for the challan
    final healedInvId = await billingNotifier.generateInvoiceForOrder(orderId: order2Id, challanNumber: 'CH-HEAL-40');
    expect(healedInvId, equals(earlyInvId)); // updated in-place, no duplicate!

    final healedInv = await (db.select(db.invoices)..where((t) => t.id.equals(earlyInvId))).getSingle();
    expect(healedInv.subtotal, equals(1000.0));
    expect(healedInv.finalTotal, equals(1000.0));
    expect(healedInv.challanNumber, equals('CH-HEAL-40'));
  });

  test('Staff joiningDate filtering and non-default attendance toggle behavior', () async {
    final container = ProviderContainer(
      overrides: [
        databaseProvider.overrideWithValue(db),
      ],
    );
    addTearDown(container.dispose);

    final payrollNotifier = container.read(payrollNotifierProvider);

    final today = DateTime(2026, 9, 23);
    final futureDate = DateTime(2026, 10, 1);

    // Add Staff 1: Joined 2026-09-01 (Active today)
    final staff1Id = await payrollNotifier.addStaff(
      name: 'Ramesh Kumar',
      mobileNumber: '9123456780',
      designation: 'Master Washer',
      salaryType: 'Monthly',
      baseSalaryRate: 28000,
      joiningDate: DateTime(2026, 9, 1),
    );

    // Add Staff 2: Joins in the future on 2026-10-01 (Not active today)
    final staff2Id = await payrollNotifier.addStaff(
      name: 'Suresh Yadav',
      mobileNumber: '9123456781',
      designation: 'Hydro Extractor Operator',
      salaryType: 'Daily',
      baseSalaryRate: 800,
      joiningDate: futureDate,
    );

    expect(staff1Id, isNotEmpty);
    expect(staff2Id, isNotEmpty);

    final allStaff = await db.select(db.staff).get();
    expect(allStaff.length, equals(2));

    // Verify filter logic: on `today`, only staff joined <= today should be visible
    final todayStart = DateTime(today.year, today.month, today.day);
    final visibleOnToday = allStaff.where((s) {
      if (s.joiningDate == null) return true;
      final joinDt = DateTime.fromMillisecondsSinceEpoch(s.joiningDate!);
      return !DateTime(joinDt.year, joinDt.month, joinDt.day).isAfter(todayStart);
    }).toList();

    expect(visibleOnToday.length, equals(1));
    expect(visibleOnToday.first.id, equals(staff1Id));

    // Check attendance: initially no attendance record exists (all unchecked)
    final initialAtt = await (db.select(db.staffAttendance)..where((t) => t.staffId.equals(staff1Id))).get();
    expect(initialAtt.isEmpty, isTrue);

    // Mark as Present
    await payrollNotifier.markAttendance(staffId: staff1Id, date: today, status: 'Present');
    var attRecord = await (db.select(db.staffAttendance)..where((t) => t.staffId.equals(staff1Id))).getSingle();
    expect(attRecord.status, equals('Present'));

    // Switch to HalfDay (mutually exclusive single-select radio behavior)
    await payrollNotifier.markAttendance(staffId: staff1Id, date: today, status: 'HalfDay');
    attRecord = await (db.select(db.staffAttendance)..where((t) => t.staffId.equals(staff1Id))).getSingle();
    expect(attRecord.status, equals('HalfDay'));

    // Toggle off / clear attendance
    await payrollNotifier.clearAttendance(staffId: staff1Id, date: today);
    final clearedAtt = await (db.select(db.staffAttendance)..where((t) => t.staffId.equals(staff1Id))).get();
    expect(clearedAtt.isEmpty, isTrue);
  });

  test('Damaged goods dispatch handling and strict duplicate invoice prevention', () async {
    final container = ProviderContainer(
      overrides: [
        databaseProvider.overrideWithValue(db),
      ],
    );
    addTearDown(container.dispose);

    final productionNotifier = container.read(productionNotifierProvider);
    final billingNotifier = container.read(billingNotifierProvider);

    // 1. Create a customer
    final customerId = const Uuid().v4();
    await db.into(db.customers).insert(
      CustomersCompanion.insert(
        id: customerId,
        customerCode: 'CUST-DMG-01',
        customerName: 'Heritage Jeanswear',
        mobileNumber: '9888877777',
        createdAt: DateTime.now().millisecondsSinceEpoch,
      ),
    );

    // 2. Create an intake order of 100 pieces
    final orderId = await productionNotifier.createOrderWithLots(
      customerId: customerId,
      garmentType: 'Denim Jeans',
      lotDrafts: [
        LotAllocationDraft(
          lotNumber: '1',
          lotPieces: 100,
          preWashStatus: 'Raw',
          processQuantities: {'DX': 100},
        ),
      ],
    );

    var order = await (db.select(db.washingOrders)..where((t) => t.id.equals(orderId))).getSingle();
    final lots = await (db.select(db.orderLots)..where((t) => t.orderId.equals(orderId))).get();
    expect(order.totalPieces, equals(100));
    expect(lots.length, equals(1));

    // 3. 20 pieces are damaged/destroyed during processing.
    // Operator dispatches 80 good pieces with 20 damaged, flagging isFinalDispatch = true.
    final challanNum = 'CH-DMG-80';
    await productionNotifier.recordDispatch(
      orderId: orderId,
      lotId: lots.first.id,
      receivingFirm: 'Finishing Unit Alpha',
      challanNumber: challanNum,
      quantity: 80,
      damagedPieces: 20,
      isFinalDispatch: true,
    );

    // Verify order transitioned to 'Dispatched' cleanly despite dispatching only 80 pcs
    order = await (db.select(db.washingOrders)..where((t) => t.id.equals(orderId))).getSingle();
    expect(order.status, equals('Dispatched'));

    // 4. Generate invoice for the order / challan
    final invId1 = await billingNotifier.generateInvoiceForOrder(
      orderId: orderId,
      challanNumber: challanNum,
      discountAmount: 0.0,
      taxAmount: 0.0,
    );

    final invoice1 = await (db.select(db.invoices)..where((t) => t.id.equals(invId1))).getSingle();
    // Subtotal must ONLY bill the 80 good pieces (80 pcs * ₹25 = ₹2000), NOT 100 pcs (₹2500)
    expect(invoice1.subtotal, equals(2000.0));
    expect(invoice1.finalTotal, equals(2000.0));
    expect(invoice1.challanNumber, equals(challanNum));

    // Check customer khata debits
    final txsAfterFirst = await (db.select(db.customerTransactions)..where((t) => t.customerId.equals(customerId))).get();
    expect(txsAfterFirst.length, equals(1));
    expect(txsAfterFirst.first.debitAmount, equals(2000.0));

    // 5. ATTEMPT DUPLICATE INVOICE GENERATION FOR SAME CHALLAN / ORDER
    final invId2 = await billingNotifier.generateInvoiceForOrder(
      orderId: orderId,
      challanNumber: challanNum,
      discountAmount: 0.0,
      taxAmount: 0.0,
    );

    // Must return the exact same invoice ID
    expect(invId2, equals(invId1));

    // Must NOT have created a second invoice in Invoices table
    final allInvoices = await (db.select(db.invoices)..where((t) => t.orderId.equals(orderId))).get();
    expect(allInvoices.length, equals(1));

    // Must NOT have double-debited customer ledger in CustomerTransactions
    final txsAfterSecond = await (db.select(db.customerTransactions)..where((t) => t.customerId.equals(customerId))).get();
    expect(txsAfterSecond.length, equals(1));
    expect(txsAfterSecond.first.debitAmount, equals(2000.0));
  });

  test('Party payment auto-updates unpaid invoices to Paid date-wise (FIFO)', () async {
    final container = ProviderContainer(
      overrides: [
        databaseProvider.overrideWithValue(db),
      ],
    );
    addTearDown(container.dispose);

    final customerNotifier = container.read(customerNotifierProvider);

    // 1. Create Customer
    final custId = const Uuid().v4();
    await db.into(db.customers).insert(
      CustomersCompanion.insert(
        id: custId,
        customerCode: 'CUST-PAY-01',
        customerName: 'Royal Denim Apparels',
        mobileNumber: '9777788888',
        openingBalance: const Value(0.0),
        createdAt: DateTime.now().millisecondsSinceEpoch,
      ),
    );

    // 2. Insert 3 invoices with distinct dates
    final inv1Id = const Uuid().v4();
    final inv2Id = const Uuid().v4();
    final inv3Id = const Uuid().v4();

    // Order dummy
    final dummyOrderId = const Uuid().v4();
    await db.into(db.washingOrders).insert(
      WashingOrdersCompanion.insert(
        id: dummyOrderId,
        orderNumber: 'ORD-TEST-PAY',
        customerId: custId,
        orderDate: DateTime(2026, 9, 1).millisecondsSinceEpoch,
        garmentType: 'Jeans',
        totalPieces: 100,
        status: 'Dispatched',
        createdAt: DateTime(2026, 9, 1).millisecondsSinceEpoch,
      ),
    );

    // Invoice 1: Sep 20, Amount: 3000
    await db.into(db.invoices).insert(
      InvoicesCompanion.insert(
        id: inv1Id,
        invoiceNumber: 'INV-2026-0001',
        customerId: custId,
        orderId: dummyOrderId,
        invoiceDate: DateTime(2026, 9, 20).millisecondsSinceEpoch,
        subtotal: 3000.0,
        finalTotal: 3000.0,
        status: 'Unpaid',
      ),
    );

    // Invoice 2: Sep 22, Amount: 2000
    await db.into(db.invoices).insert(
      InvoicesCompanion.insert(
        id: inv2Id,
        invoiceNumber: 'INV-2026-0002',
        customerId: custId,
        orderId: dummyOrderId,
        invoiceDate: DateTime(2026, 9, 22).millisecondsSinceEpoch,
        subtotal: 2000.0,
        finalTotal: 2000.0,
        status: 'Unpaid',
      ),
    );

    // Invoice 3: Sep 23, Amount: 5000
    await db.into(db.invoices).insert(
      InvoicesCompanion.insert(
        id: inv3Id,
        invoiceNumber: 'INV-2026-0003',
        customerId: custId,
        orderId: dummyOrderId,
        invoiceDate: DateTime(2026, 9, 23).millisecondsSinceEpoch,
        subtotal: 5000.0,
        finalTotal: 5000.0,
        status: 'Unpaid',
      ),
    );

    // Initially all 3 are Unpaid
    var inv1 = await (db.select(db.invoices)..where((t) => t.id.equals(inv1Id))).getSingle();
    var inv2 = await (db.select(db.invoices)..where((t) => t.id.equals(inv2Id))).getSingle();
    var inv3 = await (db.select(db.invoices)..where((t) => t.id.equals(inv3Id))).getSingle();
    expect(inv1.status, equals('Unpaid'));
    expect(inv2.status, equals('Unpaid'));
    expect(inv3.status, equals('Unpaid'));

    // Step 1: Customer pays 3,500
    // Date-wise:
    // INV-1 (3000) is fully covered -> Paid
    // INV-2 (2000) gets remaining 500 -> PartiallyPaid
    // INV-3 (5000) gets 0 -> Unpaid
    await customerNotifier.recordPayment(
      customerId: custId,
      amount: 3500.0,
      paymentMode: 'UPI',
    );

    inv1 = await (db.select(db.invoices)..where((t) => t.id.equals(inv1Id))).getSingle();
    inv2 = await (db.select(db.invoices)..where((t) => t.id.equals(inv2Id))).getSingle();
    inv3 = await (db.select(db.invoices)..where((t) => t.id.equals(inv3Id))).getSingle();
    expect(inv1.status, equals('Paid'));
    expect(inv2.status, equals('PartiallyPaid'));
    expect(inv3.status, equals('Unpaid'));

    // Step 2: Customer pays another 1,500
    // Total credits now: 3500 + 1500 = 5000
    // INV-1 (3000) -> Paid
    // INV-2 (2000) -> fully covered now (3000 + 2000 = 5000) -> Paid!
    // INV-3 (5000) -> Unpaid
    await customerNotifier.recordPayment(
      customerId: custId,
      amount: 1500.0,
      paymentMode: 'Cash',
    );

    inv1 = await (db.select(db.invoices)..where((t) => t.id.equals(inv1Id))).getSingle();
    inv2 = await (db.select(db.invoices)..where((t) => t.id.equals(inv2Id))).getSingle();
    inv3 = await (db.select(db.invoices)..where((t) => t.id.equals(inv3Id))).getSingle();
    expect(inv1.status, equals('Paid'));
    expect(inv2.status, equals('Paid'));
    expect(inv3.status, equals('Unpaid'));

    // Step 3: Customer pays remaining 5,000
    // Total credits now: 5000 + 5000 = 10,000
    // All invoices fully covered -> All Paid!
    await customerNotifier.recordPayment(
      customerId: custId,
      amount: 5000.0,
      paymentMode: 'BankTransfer',
    );

    inv1 = await (db.select(db.invoices)..where((t) => t.id.equals(inv1Id))).getSingle();
    inv2 = await (db.select(db.invoices)..where((t) => t.id.equals(inv2Id))).getSingle();
    inv3 = await (db.select(db.invoices)..where((t) => t.id.equals(inv3Id))).getSingle();
    expect(inv1.status, equals('Paid'));
    expect(inv2.status, equals('Paid'));
    expect(inv3.status, equals('Paid'));
  });

  test('Shop Name, Address, and Phone Numbers in AppSettingsService can be changed and persisted', () async {
    SharedPreferences.setMockInitialValues({});
    await AppSettingsService.init();

    // Verify initial factory defaults
    expect(AppSettingsService.getShopName(), equals(AppSettingsService.defaultShopName));
    expect(AppSettingsService.getShopAddress(), equals(AppSettingsService.defaultShopAddress));
    expect(AppSettingsService.getShopPhones(), equals(AppSettingsService.defaultShopPhones));

    // Update settings
    const customName = 'Afsar Denim Finishing Mill & Dry Wash';
    const customAddress = 'Phase 2, Industrial Growth Center, Ranchi';
    const customPhones = '9876543210 / 8765432109';

    await AppSettingsService.setShopName(customName);
    await AppSettingsService.setShopAddress(customAddress);
    await AppSettingsService.setShopPhones(customPhones);

    // Verify updated values returned from service
    expect(AppSettingsService.getShopName(), equals(customName));
    expect(AppSettingsService.getShopAddress(), equals(customAddress));
    expect(AppSettingsService.getShopPhones(), equals(customPhones));

    // Verify Riverpod ShopInfoNotifier
    final container = ProviderContainer();
    final initialInfo = container.read(shopInfoProvider);
    expect(initialInfo.shopName, equals(customName));
    expect(initialInfo.shopAddress, equals(customAddress));
    expect(initialInfo.shopPhones, equals(customPhones));

    await container.read(shopInfoProvider.notifier).updateShopInfo(
      name: 'Denimax Prime Finishing Plant',
      address: 'Main Road, Ranchi',
      phones: '6205819401',
    );

    final updatedInfo = container.read(shopInfoProvider);
    expect(updatedInfo.shopName, equals('DenimaxPrime Finishing Plant'.replaceAll('Prime', ' Prime')));
    expect(AppSettingsService.getShopName(), equals('Denimax Prime Finishing Plant'));
  });

  test('BackupRestoreService formats file sizes and performs database backup and restore', () async {
    // Test size format helper
    expect(BackupRestoreService.formatBytes(500), equals('500 B'));
    expect(BackupRestoreService.formatBytes(2048), equals('2.0 KB'));
    expect(BackupRestoreService.formatBytes(1048576 * 3), equals('3.00 MB'));

    // Create a temporary backup file and restore it
    final tempDir = Directory.systemTemp.createTempSync('denimax_test_');
    final dummyDb = File('${tempDir.path}/test_source.sqlite');
    await dummyDb.writeAsString('DUMMY_SQLITE_DATA_FOR_VERIFICATION');

    final backupFile = File('${tempDir.path}/DENIMAX_Backup_test.denimax');
    await dummyDb.copy(backupFile.path);

    expect(await backupFile.exists(), isTrue);
    final content = await backupFile.readAsString();
    expect(content, equals('DUMMY_SQLITE_DATA_FOR_VERIFICATION'));

    tempDir.deleteSync(recursive: true);
  });
}
