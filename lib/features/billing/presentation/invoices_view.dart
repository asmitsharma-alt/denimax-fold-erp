import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:drift/drift.dart' show OrderingTerm;
import '../../../core/constants/app_colors.dart';
import '../../../core/database/app_database.dart';
import '../../../core/database/database_provider.dart';
import '../../../core/printer/pdf_invoice_generator.dart';
import '../../../core/printer/thermal_printer_service.dart';
import '../../../core/services/app_settings_service.dart';
import '../../customers/providers/customer_providers.dart';
import '../../production/providers/production_providers.dart';
import '../providers/billing_providers.dart';

class InvoicesView extends ConsumerStatefulWidget {
  const InvoicesView({super.key});

  @override
  ConsumerState<InvoicesView> createState() => _InvoicesViewState();
}

class _InvoicesViewState extends ConsumerState<InvoicesView> {
  Invoice? _selectedInvoice;
  String _statusFilter = 'All';

  final currencyFormat = NumberFormat.currency(locale: 'en_IN', symbol: '₹ ', decimalDigits: 2);
  final dateFormat = DateFormat('dd MMM yyyy, hh:mm a');

  @override
  Widget build(BuildContext context) {
    final invoicesAsync = ref.watch(invoicesStreamProvider);

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: invoicesAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (err, _) => Center(child: Text('Error loading invoices: $err')),
        data: (invoices) {
          final filtered = invoices.where((i) {
            if (_statusFilter == 'All') return true;
            return i.status == _statusFilter;
          }).toList();

          return LayoutBuilder(
            builder: (context, constraints) {
              final isWide = constraints.maxWidth >= 720;

              if (!isWide) {
                return _buildInvoiceList(filtered, false);
              }

              return Row(
                children: [
                  SizedBox(
                    width: 320,
                    child: _buildInvoiceList(filtered, true),
                  ),
                  const VerticalDivider(width: 1, color: AppColors.border),
                  Expanded(
                    child: _selectedInvoice != null
                        ? _buildInvoiceDetailPane(_selectedInvoice!)
                        : const Center(
                            child: Text(
                              'Select an invoice to preview PDF, print 80mm thermal slip, or log payment',
                              style: TextStyle(color: AppColors.textMuted),
                            ),
                          ),
                  ),
                ],
              );
            },
          );
        },
      ),
    );
  }

  Widget _buildInvoiceList(List<Invoice> invoices, bool isDualPane) {
    final statusList = ['All', 'Unpaid', 'Paid'];

    return Column(
      children: [
        // iOS Cupertino Segmented Control
        Container(
          margin: const EdgeInsets.fromLTRB(16, 10, 16, 8),
          padding: const EdgeInsets.all(3),
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: AppColors.border, width: 0.5),
          ),
          child: Row(
            children: statusList.map((st) {
              final isSelected = _statusFilter == st;
              return Expanded(
                child: GestureDetector(
                  onTap: () => setState(() => _statusFilter = st),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 180),
                    curve: Curves.easeOutCubic,
                    padding: const EdgeInsets.symmetric(vertical: 6),
                    decoration: BoxDecoration(
                      color: isSelected ? AppColors.surfaceLight : Colors.transparent,
                      borderRadius: BorderRadius.circular(8),
                      border: isSelected ? Border.all(color: AppColors.border, width: 0.5) : null,
                      boxShadow: isSelected
                          ? [
                              BoxShadow(
                                color: Colors.black.withValues(alpha: 0.25),
                                blurRadius: 4,
                                offset: const Offset(0, 1),
                              ),
                            ]
                          : null,
                    ),
                    child: Text(
                      st,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
                        color: isSelected ? Colors.white : AppColors.textSecondary,
                        letterSpacing: -0.2,
                      ),
                    ),
                  ),
                ),
              );
            }).toList(),
          ),
        ),

        Expanded(
          child: invoices.isEmpty
              ? const Center(child: Text('No invoices found', style: TextStyle(color: AppColors.textMuted)))
              : ListView.builder(
                  padding: const EdgeInsets.symmetric(vertical: 4),
                  itemCount: invoices.length,
                  itemBuilder: (context, index) {
                    final inv = invoices[index];
                    final isSelected = _selectedInvoice?.id == inv.id && isDualPane;
                    final isPaid = inv.status == 'Paid';
                    final statusColor = isPaid ? AppColors.success : AppColors.warning;

                    return Container(
                      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 5),
                      decoration: BoxDecoration(
                        color: isSelected ? AppColors.surfaceLight : AppColors.surface,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(
                          color: isSelected ? AppColors.primary : AppColors.border,
                          width: isSelected ? 1.5 : 0.75,
                        ),
                      ),
                      child: InkWell(
                        borderRadius: BorderRadius.circular(16),
                        onTap: () {
                          setState(() => _selectedInvoice = inv);
                          if (!isDualPane) {
                            _showInvoiceModal(context, inv);
                          }
                        },
                        child: Padding(
                          padding: const EdgeInsets.all(14),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Container(
                                    width: 32,
                                    height: 32,
                                    decoration: BoxDecoration(
                                      color: statusColor.withValues(alpha: 0.15),
                                      borderRadius: BorderRadius.circular(9),
                                      border: Border.all(color: statusColor.withValues(alpha: 0.3), width: 0.5),
                                    ),
                                    child: Icon(Icons.receipt_long_rounded, color: statusColor, size: 17),
                                  ),
                                  const SizedBox(width: 10),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Row(
                                          children: [
                                            Text(
                                              inv.invoiceNumber,
                                              style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14, letterSpacing: -0.2, color: AppColors.textPrimary),
                                            ),
                                            if (inv.challanNumber != null && inv.challanNumber!.trim().isNotEmpty) ...[
                                              const SizedBox(width: 6),
                                              Container(
                                                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                                                decoration: BoxDecoration(
                                                  color: AppColors.secondary.withValues(alpha: 0.15),
                                                  borderRadius: BorderRadius.circular(4),
                                                  border: Border.all(color: AppColors.secondary.withValues(alpha: 0.3), width: 0.5),
                                                ),
                                                child: Text(
                                                  'DC: ${inv.challanNumber}',
                                                  style: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: AppColors.secondary),
                                                ),
                                              ),
                                            ],
                                          ],
                                        ),
                                        Text(
                                          dateFormat.format(DateTime.fromMillisecondsSinceEpoch(inv.invoiceDate)),
                                          style: const TextStyle(fontSize: 11, color: AppColors.textMuted),
                                        ),
                                      ],
                                    ),
                                  ),
                                  Text(
                                    currencyFormat.format(inv.finalTotal),
                                    style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 15, letterSpacing: -0.2, color: AppColors.textPrimary),
                                  ),
                                  const SizedBox(width: 6),
                                  const Icon(Icons.chevron_right_rounded, size: 18, color: AppColors.textMuted),
                                ],
                              ),
                              const SizedBox(height: 8),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.end,
                                children: [
                                  Container(
                                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2.5),
                                    decoration: BoxDecoration(
                                      color: statusColor.withValues(alpha: 0.15),
                                      borderRadius: BorderRadius.circular(8),
                                      border: Border.all(color: statusColor.withValues(alpha: 0.3), width: 0.5),
                                    ),
                                    child: Text(
                                      inv.status,
                                      style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: statusColor),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  },
                ),
        ),
      ],
    );
  }

  Widget _buildInvoiceDetailPane(Invoice invoice, [WidgetRef? modalRef]) {
    final effectiveRef = modalRef ?? ref;
    final customerAsync = effectiveRef.watch(customerByIdProvider(invoice.customerId));
    final lotsAsync = effectiveRef.watch(lotsByOrderIdProvider(invoice.orderId));
    final billedDetailsAsync = effectiveRef.watch(invoiceBilledDetailsProvider(invoice));

    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Actions bar
          LayoutBuilder(
            builder: (context, constraints) {
              final isNarrow = constraints.maxWidth < 600;
              final invoiceHeader = Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(invoice.invoiceNumber, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                  if (invoice.challanNumber != null && invoice.challanNumber!.trim().isNotEmpty)
                    Padding(
                      padding: const EdgeInsets.only(top: 4, bottom: 4),
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                        decoration: BoxDecoration(
                          color: AppColors.secondary.withOpacity(0.15),
                          borderRadius: BorderRadius.circular(6),
                          border: Border.all(color: AppColors.secondary.withOpacity(0.4)),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(Icons.local_shipping_outlined, size: 14, color: AppColors.secondary),
                            const SizedBox(width: 4),
                            Text(
                              'Dispatch Challan #: ${invoice.challanNumber}',
                              style: const TextStyle(color: AppColors.secondary, fontSize: 12, fontWeight: FontWeight.bold),
                            ),
                          ],
                        ),
                      ),
                    ),
                  Text(
                    'Issued: ${dateFormat.format(DateTime.fromMillisecondsSinceEpoch(invoice.invoiceDate))}',
                    style: const TextStyle(color: AppColors.textMuted, fontSize: 12),
                  ),
                ],
              );

              final actionButtons = Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  OutlinedButton.icon(
                    onPressed: () => _printThermalReceipt(invoice),
                    icon: const Icon(Icons.receipt_rounded, size: 16),
                    label: const Text('2" Thermal Slip'),
                  ),
                  OutlinedButton.icon(
                    onPressed: () => _shareInvoicePdf(invoice),
                    icon: const Icon(Icons.share_rounded, size: 16, color: Color(0xFF64B5F6)),
                    label: const Text('Share PDF', style: TextStyle(color: Color(0xFF64B5F6))),
                  ),
                  ElevatedButton.icon(
                    onPressed: () => _printOrShareA4Pdf(invoice),
                    icon: const Icon(Icons.picture_as_pdf_rounded, size: 16),
                    label: const Text('Print A4 / UPI QR'),
                  ),
                ],
              );

              if (isNarrow) {
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    invoiceHeader,
                    const SizedBox(height: 12),
                    actionButtons,
                  ],
                );
              }

              return Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  invoiceHeader,
                  actionButtons,
                ],
              );
            },
          ),
          const SizedBox(height: 16),

          // Total & Status Card
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppColors.surface,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: AppColors.border),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('NET INVOICE AMOUNT', style: TextStyle(fontSize: 11, color: AppColors.textSecondary, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 4),
                    Text(
                      currencyFormat.format(invoice.finalTotal),
                      style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: AppColors.primaryLight),
                    ),
                    Text('Subtotal: ${currencyFormat.format(invoice.subtotal)}', style: const TextStyle(fontSize: 12, color: AppColors.textMuted)),
                  ],
                ),
                Chip(
                  label: Text(invoice.status, style: TextStyle(fontWeight: FontWeight.bold, color: invoice.status == 'Paid' ? AppColors.success : AppColors.warning)),
                  backgroundColor: (invoice.status == 'Paid' ? AppColors.success : AppColors.warning).withOpacity(0.15),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),

          // Customer info
          customerAsync.when(
            loading: () => const LinearProgressIndicator(),
            error: (_, __) => const SizedBox.shrink(),
            data: (customer) {
              if (customer == null) return const SizedBox.shrink();
              return Card(
                child: Padding(
                  padding: const EdgeInsets.all(14),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text('BILLED TO', style: TextStyle(fontSize: 10, color: AppColors.textSecondary, fontWeight: FontWeight.bold)),
                          Text(customer.customerName, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold)),
                          if (customer.companyName != null) Text(customer.companyName!, style: const TextStyle(fontSize: 12)),
                          Text('Phone: ${customer.mobileNumber}', style: const TextStyle(fontSize: 11, color: AppColors.textMuted)),
                        ],
                      ),
                      if (customer.gstNumber != null)
                        Text('GST: ${customer.gstNumber}', style: const TextStyle(fontFamily: 'monospace', fontSize: 12)),
                    ],
                  ),
                ),
              );
            },
          ),
          const SizedBox(height: 16),

          // Order lots
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('LOT BREAKDOWN', style: TextStyle(fontSize: 13, fontWeight: FontWeight.bold, color: AppColors.primaryLight)),
              billedDetailsAsync.maybeWhen(
                data: (details) => Text(
                  '${details.totalBilledPieces} pcs billed',
                  style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: AppColors.secondary),
                ),
                orElse: () => const SizedBox.shrink(),
              ),
            ],
          ),
          const SizedBox(height: 8),

          billedDetailsAsync.when(
            loading: () => const LinearProgressIndicator(),
            error: (_, __) => lotsAsync.when(
              loading: () => const LinearProgressIndicator(),
              error: (_, __) => const SizedBox.shrink(),
              data: (lots) => _buildLotsList(lots, null),
            ),
            data: (details) => lotsAsync.when(
              loading: () => const LinearProgressIndicator(),
              error: (_, __) => const SizedBox.shrink(),
              data: (lots) => _buildLotsList(lots, details),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLotsList(List<OrderLot> lots, InvoiceBilledDetails? details) {
    return Column(
      children: lots.map((lot) {
        final billedPcs = details?.lotBilledPieces[lot.id] ?? lot.lotPieces;
        final isPartial = details != null && billedPcs != lot.lotPieces;
        return Card(
          margin: const EdgeInsets.only(bottom: 8),
          child: ListTile(
            title: Text(
              isPartial
                  ? 'Lot ${lot.lotNumber} ($billedPcs pcs billed / ${lot.lotPieces} intake)'
                  : 'Lot ${lot.lotNumber} ($billedPcs pieces)',
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            subtitle: Text(lot.preWashStatus, style: const TextStyle(fontSize: 12, color: AppColors.textMuted)),
          ),
        );
      }).toList(),
    );
  }

  void _showInvoiceModal(BuildContext context, Invoice invoice) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppColors.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (ctx) {
        return Consumer(
          builder: (context, ref, _) {
            return SizedBox(
              height: MediaQuery.of(context).size.height * 0.85,
              child: Column(
                children: [
                  Container(
                    margin: const EdgeInsets.only(top: 10, bottom: 6),
                    width: 36,
                    height: 5,
                    decoration: BoxDecoration(
                      color: const Color(0x4DEBEBF5),
                      borderRadius: BorderRadius.circular(2.5),
                    ),
                  ),
                  Expanded(child: _buildInvoiceDetailPane(invoice, ref)),
                ],
              ),
            );
          },
        );
      },
    );
  }

  Future<void> _printOrShareA4Pdf(Invoice invoice) async {
    final db = ref.read(databaseProvider);
    final customer = await (db.select(db.customers)..where((t) => t.id.equals(invoice.customerId))).getSingle();
    final order = await (db.select(db.washingOrders)..where((t) => t.id.equals(invoice.orderId))).getSingle();
    final lots = await (db.select(db.orderLots)..where((t) => t.orderId.equals(order.id))).get();

    final billedDetails = await ref.read(billingNotifierProvider).getInvoiceBilledDetails(invoice);
    final currentUpi = ref.read(upiIdProvider);

    await PdfInvoiceGenerator.printOrShareInvoice(
      invoice: invoice,
      customer: customer,
      order: order,
      lots: lots,
      lotItemsMap: billedDetails.lotItemsMap,
      billedPieces: billedDetails.totalBilledPieces,
      lotBilledPieces: billedDetails.lotBilledPieces,
      upiId: currentUpi,
    );
  }

  Future<void> _shareInvoicePdf(Invoice invoice) async {
    final db = ref.read(databaseProvider);
    final customer = await (db.select(db.customers)..where((t) => t.id.equals(invoice.customerId))).getSingle();
    final order = await (db.select(db.washingOrders)..where((t) => t.id.equals(invoice.orderId))).getSingle();
    final lots = await (db.select(db.orderLots)..where((t) => t.orderId.equals(order.id))).get();

    final billedDetails = await ref.read(billingNotifierProvider).getInvoiceBilledDetails(invoice);
    final currentUpi = ref.read(upiIdProvider);

    await PdfInvoiceGenerator.shareInvoicePdf(
      invoice: invoice,
      customer: customer,
      order: order,
      lots: lots,
      lotItemsMap: billedDetails.lotItemsMap,
      billedPieces: billedDetails.totalBilledPieces,
      lotBilledPieces: billedDetails.lotBilledPieces,
      upiId: currentUpi,
    );
  }

  Future<void> _printThermalReceipt(Invoice invoice) async {
    final db = ref.read(databaseProvider);
    final customer = await (db.select(db.customers)..where((t) => t.id.equals(invoice.customerId))).getSingle();
    final order = await (db.select(db.washingOrders)..where((t) => t.id.equals(invoice.orderId))).getSingle();
    final lots = await (db.select(db.orderLots)..where((t) => t.orderId.equals(order.id))).get();

    final billedDetails = await ref.read(billingNotifierProvider).getInvoiceBilledDetails(invoice);

    // Ledger transactions for payment & balance info
    final txs = await (db.select(db.customerTransactions)
          ..where((t) => t.customerId.equals(customer.id))
          ..orderBy([(t) => OrderingTerm.desc(t.transactionDate)]))
        .get();

    double customerBalance = txs.isNotEmpty ? txs.first.balanceAfter : 0.0;
    double paidForThisInvoice = 0.0;
    for (final tx in txs) {
      if (tx.referenceId == invoice.id && tx.transactionType == 'Credit') {
        paidForThisInvoice += tx.creditAmount;
      }
    }
    if (invoice.status == 'Paid' && paidForThisInvoice == 0.0) {
      paidForThisInvoice = invoice.finalTotal;
    }

    final currentUpi = ref.read(upiIdProvider);
    final structured = ThermalPrinterService.generateStructuredInvoiceReceipt(
      invoice: invoice,
      customer: customer,
      order: order,
      lots: lots,
      lotItemsMap: billedDetails.lotItemsMap,
      billedPieces: billedDetails.totalBilledPieces,
      lotBilledPieces: billedDetails.lotBilledPieces,
      paidAmount: paidForThisInvoice,
      customerBalance: customerBalance,
      upiId: currentUpi,
    );

    if (!mounted) return;
    await ThermalPrinterService.pickAndPrint(
      context: context,
      bytes: structured.bodyBytes,
      qrData: structured.qrData,
      qrLabel: structured.qrLabel,
      footerBytes: structured.footerBytes,
      title: 'Print Invoice ${invoice.invoiceNumber}',
    );
  }
}
