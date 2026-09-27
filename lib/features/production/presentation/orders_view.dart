import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:drift/drift.dart' hide Column, Table;
import 'package:uuid/uuid.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/database/app_database.dart';
import '../../../core/database/database_provider.dart';
import '../../../core/printer/pdf_invoice_generator.dart';
import '../../../core/printer/thermal_printer_service.dart';
import '../../../core/services/app_settings_service.dart';
import '../../../core/widgets/signature_dialog.dart';
import '../../billing/providers/billing_providers.dart';
import '../../customers/providers/customer_providers.dart';
import '../providers/production_providers.dart';
import 'lot_intake_modal.dart';

class OrdersView extends ConsumerStatefulWidget {
  const OrdersView({super.key});

  @override
  ConsumerState<OrdersView> createState() => _OrdersViewState();
}

class _OrdersViewState extends ConsumerState<OrdersView> {
  String _selectedStatus = 'All';
  WashingOrder? _selectedOrder;

  final currencyFormat = NumberFormat.currency(locale: 'en_IN', symbol: '₹ ', decimalDigits: 2);
  final dateFormat = DateFormat('dd MMM yyyy, hh:mm a');

  @override
  Widget build(BuildContext context) {
    final ordersAsync = ref.watch(ordersStreamProvider(_selectedStatus == 'All' ? null : _selectedStatus));

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: ordersAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (err, _) => Center(child: Text('Error loading orders: $err')),
        data: (orders) {
          return LayoutBuilder(
            builder: (context, constraints) {
              final isWide = constraints.maxWidth >= 720;

              if (!isWide) {
                // Single column
                return _buildOrderList(orders, false);
              }

              // Dual-pane for Fold Inner Screen (~7.6") & DeX
              return Row(
                children: [
                  SizedBox(
                    width: 320,
                    child: _buildOrderList(orders, true),
                  ),
                  VerticalDivider(width: 1, color: AppColors.border),
                  Expanded(
                    child: _selectedOrder != null
                        ? _buildOrderDetailPane(_selectedOrder!)
                        : Center(
                            child: Text(
                              'Select an order from the list to view lots, allocate drums, or dispatch',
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
      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: AppColors.primaryLight,
        onPressed: () => LotIntakeModal.show(context),
        icon: const Icon(Icons.add_task_rounded, color: Colors.white),
        label: const Text('Intake Lot / Order', style: TextStyle(color: Colors.white)),
      ),
    );
  }

  Widget _buildOrderList(List<WashingOrder> orders, bool isDualPane) {
    final statusList = ['All', 'InProcess', 'Completed', 'Dispatched'];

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
            children: statusList.map((status) {
              final isSelected = _selectedStatus == status;
              final label = status == 'InProcess' ? 'In Wash' : status;
              return Expanded(
                child: GestureDetector(
                  onTap: () => setState(() => _selectedStatus = status),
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
                      label,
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

        // List
        Expanded(
          child: orders.isEmpty
              ? Center(
                  child: Padding(
                    padding: const EdgeInsets.all(28),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          padding: const EdgeInsets.all(18),
                          decoration: BoxDecoration(
                            color: AppColors.surface,
                            shape: BoxShape.circle,
                            border: Border.all(color: AppColors.border, width: 0.75),
                          ),
                          child: Icon(Icons.local_laundry_service_rounded, size: 40, color: AppColors.primary),
                        ),
                        const SizedBox(height: 16),
                        Text(
                          'No Washing Orders Active',
                          style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: AppColors.textPrimary, letterSpacing: -0.3),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          'Receive denim fabrics, allocate across 8 specialized wash treatments, and lock rates snapshot.',
                          textAlign: TextAlign.center,
                          style: TextStyle(fontSize: 13, color: AppColors.textSecondary),
                        ),
                        const SizedBox(height: 18),
                        ElevatedButton.icon(
                          onPressed: () => LotIntakeModal.show(context),
                          icon: const Icon(Icons.add_task_rounded, size: 18),
                          label: const Text('Intake First Lot / Order'),
                        ),
                      ],
                    ),
                  ),
                )
              : ListView.builder(
                  padding: const EdgeInsets.fromLTRB(0, 4, 0, 80),
                  itemCount: orders.length,
                  itemBuilder: (context, index) {
                    final order = orders[index];
                    final isSelected = _selectedOrder?.id == order.id && isDualPane;
                    final statusColor = _getStatusColor(order.status);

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
                          setState(() => _selectedOrder = order);
                          if (!isDualPane) {
                            _showOrderDetailModal(context, order);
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
                                    child: Icon(Icons.inventory_2_rounded, color: statusColor, size: 17),
                                  ),
                                  const SizedBox(width: 10),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          order.orderNumber,
                                          style: TextStyle(fontWeight: FontWeight.w600, fontSize: 15, letterSpacing: -0.3, color: AppColors.textPrimary),
                                        ),
                                        Text(
                                          dateFormat.format(DateTime.fromMillisecondsSinceEpoch(order.orderDate)),
                                          style: TextStyle(fontSize: 11, color: AppColors.textMuted),
                                        ),
                                      ],
                                    ),
                                  ),
                                  Container(
                                    padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
                                    decoration: BoxDecoration(
                                      color: statusColor.withValues(alpha: 0.15),
                                      borderRadius: BorderRadius.circular(10),
                                      border: Border.all(color: statusColor.withValues(alpha: 0.3), width: 0.5),
                                    ),
                                    child: Text(
                                      order.status == 'InProcess' ? 'In Wash' : order.status,
                                      style: TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: statusColor),
                                    ),
                                  ),
                                  const SizedBox(width: 4),
                                  Icon(Icons.chevron_right_rounded, size: 18, color: AppColors.textMuted),
                                ],
                              ),
                              const SizedBox(height: 10),
                              Container(
                                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                                decoration: BoxDecoration(
                                  color: AppColors.surfaceLight.withValues(alpha: 0.5),
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Row(
                                      children: [
                                        Icon(Icons.checkroom_rounded, size: 14, color: AppColors.textSecondary),
                                        const SizedBox(width: 6),
                                        Text(
                                          order.garmentType,
                                          style: TextStyle(fontSize: 12, fontWeight: FontWeight.w500, color: AppColors.textSecondary),
                                        ),
                                      ],
                                    ),
                                    Text(
                                      '${order.totalPieces} pcs',
                                      style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: AppColors.textPrimary),
                                    ),
                                  ],
                                ),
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

  Widget _buildOrderDetailPane(WashingOrder order, [WidgetRef? modalRef]) {
    final effectiveRef = modalRef ?? ref;
    final customerAsync = effectiveRef.watch(customerByIdProvider(order.customerId));
    final lotsAsync = effectiveRef.watch(lotsByOrderIdProvider(order.id));

    return LayoutBuilder(
      builder: (context, constraints) {
        final isMobile = constraints.maxWidth < 600;

        return SingleChildScrollView(
          padding: EdgeInsets.all(isMobile ? 14 : 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Order Header
              if (isMobile) ...[
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Text(order.orderNumber, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold), overflow: TextOverflow.ellipsis),
                    ),
                    const SizedBox(width: 8),
                    Chip(
                      label: Text(order.status, style: TextStyle(fontWeight: FontWeight.bold, fontSize: 11, color: _getStatusColor(order.status))),
                      backgroundColor: _getStatusColor(order.status).withValues(alpha: 0.2),
                      padding: EdgeInsets.zero,
                    ),
                  ],
                ),
                Text(
                  'Intake Date: ${dateFormat.format(DateTime.fromMillisecondsSinceEpoch(order.orderDate))}',
                  style: TextStyle(color: AppColors.textMuted, fontSize: 11),
                ),
                const SizedBox(height: 12),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    OutlinedButton.icon(
                      onPressed: () => _handleThermalSlipPrint(order),
                      icon: const Icon(Icons.print_rounded, size: 15),
                      label: const Text('Thermal Slip', style: TextStyle(fontSize: 12)),
                      style: OutlinedButton.styleFrom(minimumSize: const Size(36, 36)),
                    ),
                    if (order.status != 'Dispatched')
                      ElevatedButton.icon(
                        onPressed: () => _showDispatchModal(context, order),
                        icon: const Icon(Icons.local_shipping_rounded, size: 15),
                        label: const Text('Dispatch', style: TextStyle(fontSize: 12)),
                        style: ElevatedButton.styleFrom(backgroundColor: AppColors.secondary, minimumSize: const Size(36, 36)),
                      ),
                    _buildInvoiceActionButton(context, order, effectiveRef, isMobile: true),
                  ],
                ),
              ] else ...[
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Text(order.orderNumber, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                            const SizedBox(width: 12),
                            Chip(
                              label: Text(order.status, style: TextStyle(fontWeight: FontWeight.bold, color: _getStatusColor(order.status))),
                              backgroundColor: _getStatusColor(order.status).withValues(alpha: 0.2),
                            ),
                          ],
                        ),
                        Text(
                          'Intake Date: ${dateFormat.format(DateTime.fromMillisecondsSinceEpoch(order.orderDate))}',
                          style: TextStyle(color: AppColors.textMuted, fontSize: 12),
                        ),
                      ],
                    ),

                    // Action Buttons
                    Wrap(
                      spacing: 8,
                      children: [
                        OutlinedButton.icon(
                          onPressed: () => _handleThermalSlipPrint(order),
                          icon: const Icon(Icons.print_rounded, size: 16),
                          label: const Text('2" Thermal Slip'),
                        ),
                        if (order.status != 'Dispatched')
                          ElevatedButton.icon(
                            onPressed: () => _showDispatchModal(context, order),
                            icon: const Icon(Icons.local_shipping_rounded, size: 16),
                            label: const Text('Dispatch Lot'),
                            style: ElevatedButton.styleFrom(backgroundColor: AppColors.secondary),
                          ),
                        _buildInvoiceActionButton(context, order, effectiveRef, isMobile: false),
                      ],
                    ),
                  ],
                ),
              ],
              const SizedBox(height: 16),

          // Client & Summary Banner
          customerAsync.when(
            loading: () => const LinearProgressIndicator(),
            error: (_, __) => const SizedBox.shrink(),
            data: (customer) {
              if (customer == null) return const SizedBox.shrink();
              return Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: AppColors.surface,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: AppColors.border, width: 0.75),
                ),
                child: isMobile
                    ? Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text('CLIENT / SOURCING FIRM', style: TextStyle(fontSize: 10, color: AppColors.textSecondary, fontWeight: FontWeight.w600)),
                              Container(
                                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                                decoration: BoxDecoration(
                                  color: AppColors.primary.withValues(alpha: 0.15),
                                  borderRadius: BorderRadius.circular(6),
                                ),
                                child: Text(
                                  '${order.totalPieces} pcs',
                                  style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: AppColors.primary),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 4),
                          Text('${customer.customerName} (${customer.customerCode})', style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600, letterSpacing: -0.2)),
                          Text('Contact: ${customer.mobileNumber} • ${order.garmentType}', style: TextStyle(fontSize: 12, color: AppColors.textMuted)),
                        ],
                      )
                    : Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text('CLIENT / SOURCING FIRM', style: TextStyle(fontSize: 10, color: AppColors.textSecondary, fontWeight: FontWeight.w600)),
                                const SizedBox(height: 2),
                                Text('${customer.customerName} (${customer.customerCode})', style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600)),
                                Text('Contact: ${customer.mobileNumber}', style: TextStyle(fontSize: 12, color: AppColors.textMuted)),
                              ],
                            ),
                          ),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              Text('GARMENT CLASSIFICATION', style: TextStyle(fontSize: 10, color: AppColors.textSecondary, fontWeight: FontWeight.w600)),
                              const SizedBox(height: 2),
                              Text(order.garmentType, style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600, color: AppColors.primary)),
                              Text('${order.totalPieces} total pieces', style: TextStyle(fontSize: 12, color: AppColors.textMuted)),
                            ],
                          ),
                        ],
                      ),
              );
            },
          ),
          const SizedBox(height: 20),

          // Physical Lots & Allocation Breakdown
          Text('PHYSICAL BATCH LOTS & PROCESS BREAKDOWN', style: TextStyle(fontSize: 13, fontWeight: FontWeight.bold, color: AppColors.primaryLight)),
          const SizedBox(height: 10),

          lotsAsync.when(
            loading: () => const CircularProgressIndicator(),
            error: (err, _) => Text('Error loading lots: $err'),
            data: (lots) {
              return Column(
                children: lots.map((lot) => _buildLotDetailCard(lot, effectiveRef)).toList(),
              );
            },
          ),
          const SizedBox(height: 20),

          // Dispatch tracking section
          _buildDispatchHistorySection(order, effectiveRef),
        ],
      ),
    );
  },
);
}

  Widget _buildLotDetailCard(OrderLot lot, [WidgetRef? modalRef]) {
    final effectiveRef = modalRef ?? ref;
    final itemsAsync = effectiveRef.watch(itemsByLotIdProvider(lot.id));

    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(color: AppColors.primary, borderRadius: BorderRadius.circular(4)),
                      child: Text('LOT ${lot.lotNumber}', style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.white, fontSize: 12)),
                    ),
                    const SizedBox(width: 10),
                    Text('${lot.lotPieces} pieces', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                    const SizedBox(width: 10),
                    Chip(
                      label: Text(lot.preWashStatus, style: const TextStyle(fontSize: 10)),
                      backgroundColor: AppColors.surfaceLight,
                      padding: EdgeInsets.zero,
                    ),
                  ],
                ),
              ],
            ),
            Divider(height: 16, color: AppColors.border),

            itemsAsync.when(
              loading: () => const LinearProgressIndicator(),
              error: (e, _) => Text('Error: $e'),
              data: (items) {
                if (items.isEmpty) {
                  return Text('No processes allocated yet', style: TextStyle(color: AppColors.textMuted));
                }

                return Table(
                  columnWidths: const {
                    0: FlexColumnWidth(3),
                    1: FlexColumnWidth(2),
                    2: FlexColumnWidth(2),
                    3: FlexColumnWidth(2),
                  },
                  children: [
                    TableRow(
                      children: [
                        Text('Wash Treatment', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 11, color: AppColors.textSecondary)),
                        Text('Allocated Qty', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 11, color: AppColors.textSecondary)),
                        Text('Locked Rate', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 11, color: AppColors.textSecondary)),
                        Text('Subtotal', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 11, color: AppColors.textSecondary)),
                      ],
                    ),
                    ...items.map((it) {
                      return TableRow(
                        children: [
                          Padding(
                            padding: const EdgeInsets.symmetric(vertical: 4),
                            child: Text(it.processCode, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 12)),
                          ),
                          Padding(
                            padding: const EdgeInsets.symmetric(vertical: 4),
                            child: Text('${it.quantity} pcs', style: const TextStyle(fontSize: 12)),
                          ),
                          Padding(
                            padding: const EdgeInsets.symmetric(vertical: 4),
                            child: Text('₹${it.rateApplied.toInt()}', style: const TextStyle(fontSize: 12)),
                          ),
                          Padding(
                            padding: const EdgeInsets.symmetric(vertical: 4),
                            child: Text('₹${it.totalAmount.toInt()}', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12, color: AppColors.primaryLight)),
                          ),
                        ],
                      );
                    }),
                  ],
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDispatchHistorySection(WashingOrder order, [WidgetRef? modalRef]) {
    final effectiveRef = modalRef ?? ref;
    final dispatchesAsync = effectiveRef.watch(dispatchesByOrderIdProvider(order.id));

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Row(
                children: [
                  Icon(Icons.local_shipping_rounded, size: 16, color: AppColors.secondary),
                  SizedBox(width: 6),
                  Flexible(
                    child: Text(
                      'DISPATCH & GATE PASS',
                      style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: AppColors.secondary, letterSpacing: 0.2),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 8),
            if (dispatchesAsync.hasValue && dispatchesAsync.value!.isNotEmpty) ...[
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                decoration: BoxDecoration(
                  color: AppColors.secondary.withValues(alpha: 0.15),
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Text(
                  '${dispatchesAsync.value!.fold(0, (sum, d) => sum + d.quantity)} / ${order.totalPieces} pcs',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 11, color: AppColors.secondary),
                ),
              ),
            ] else ...[
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                decoration: BoxDecoration(
                  color: AppColors.surfaceLight,
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Text(
                  'Pending 0/${order.totalPieces} pcs',
                  style: TextStyle(fontSize: 11, color: AppColors.textMuted),
                ),
              ),
            ],
          ],
        ),
        const SizedBox(height: 8),

        dispatchesAsync.when(
          skipLoadingOnReload: true,
          loading: () => Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: AppColors.surfaceLight.withOpacity(0.2),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Row(
              children: [
                SizedBox(width: 16, height: 16, child: CircularProgressIndicator(strokeWidth: 2)),
                SizedBox(width: 10),
                Text('Checking dispatch records...', style: TextStyle(color: AppColors.textMuted, fontSize: 12)),
              ],
            ),
          ),
          error: (err, _) => Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: AppColors.error.withOpacity(0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text('Error loading dispatches: $err', style: TextStyle(color: AppColors.error, fontSize: 12)),
          ),
          data: (dispatches) {
            if (dispatches.isEmpty) {
              return Container(
                width: double.infinity,
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: AppColors.surfaceLight.withOpacity(0.25),
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: AppColors.border.withOpacity(0.5)),
                ),
                child: Row(
                  children: [
                    Icon(Icons.inventory_2_outlined, color: AppColors.textMuted, size: 22),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            order.status == 'Dispatched' ? 'Order Marked Dispatched' : 'No Gate Pass Issued Yet',
                            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12, color: AppColors.textPrimary),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            order.status == 'Dispatched'
                                ? 'All lots dispatched. Historical gate pass records will appear here.'
                                : 'Complete wash cycles and tap "Dispatch" to record vehicle, driver signature & print gate pass.',
                            style: TextStyle(color: AppColors.textMuted, fontSize: 11),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              );
            }

            final invoicesAsync = effectiveRef.watch(invoicesByOrderIdProvider(order.id));
            final invoices = invoicesAsync.asData?.value ?? [];

            return Column(
              children: dispatches.map((d) {
                final matchingInvoice = invoices.where((inv) =>
                  inv.challanNumber == d.challanNumber
                ).firstOrNull;

                return Card(
                  margin: const EdgeInsets.only(bottom: 12),
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                    side: BorderSide(color: AppColors.border),
                  ),
                  color: AppColors.surfaceLight.withValues(alpha: 0.35),
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Top Header: Gate Challan Badge + Receiving Firm + S-Pen Badge
                        Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                              decoration: BoxDecoration(
                                color: AppColors.secondary,
                                borderRadius: BorderRadius.circular(6),
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  const Icon(Icons.tag_rounded, size: 13, color: Colors.white),
                                  const SizedBox(width: 4),
                                  Text(
                                    d.challanNumber,
                                    style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12, color: Colors.white),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(width: 8),
                            Expanded(
                              child: Text(
                                d.receivingFirm,
                                style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                            if (d.gatePassSignature != null)
                              Container(
                                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 3),
                                decoration: BoxDecoration(
                                  color: AppColors.success.withValues(alpha: 0.15),
                                  borderRadius: BorderRadius.circular(4),
                                  border: Border.all(color: AppColors.success.withValues(alpha: 0.4)),
                                ),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Icon(Icons.edit_note_rounded, size: 12, color: AppColors.success),
                                    SizedBox(width: 3),
                                    Text('Signed', style: TextStyle(color: AppColors.success, fontSize: 10, fontWeight: FontWeight.bold)),
                                  ],
                                ),
                              ),
                          ],
                        ),
                        const SizedBox(height: 10),

                        // Middle: Dispatched Qty & Date
                        Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                              decoration: BoxDecoration(
                                color: AppColors.surface,
                                borderRadius: BorderRadius.circular(4),
                                border: Border.all(color: AppColors.border),
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Icon(Icons.inventory_2_outlined, size: 13, color: AppColors.primaryLight),
                                  const SizedBox(width: 4),
                                  Text('${d.quantity} pcs dispatched', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12, color: AppColors.primaryLight)),
                                ],
                              ),
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: Text(
                                dateFormat.format(DateTime.fromMillisecondsSinceEpoch(d.dispatchDate)),
                                style: TextStyle(color: AppColors.textMuted, fontSize: 11),
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                          ],
                        ),
                        if (d.notes != null && d.notes!.isNotEmpty) ...[
                          const SizedBox(height: 6),
                          Text(
                            'Logistics: ${d.notes}',
                            style: TextStyle(fontSize: 11, color: AppColors.textMuted, fontStyle: FontStyle.italic),
                          ),
                        ],

                        Divider(height: 18, color: AppColors.border),

                        // Action Buttons: Print Gate Pass & Invoice Bill (Full width, balanced)
                        Row(
                          children: [
                            Expanded(
                              child: OutlinedButton.icon(
                                onPressed: () => _handleThermalGatePassPrint(order, d),
                                icon: Icon(Icons.print_outlined, size: 15, color: AppColors.secondary),
                                label: Text('Print Gate Pass', style: TextStyle(fontSize: 12, color: AppColors.secondary, fontWeight: FontWeight.w600)),
                                style: OutlinedButton.styleFrom(
                                  side: BorderSide(color: AppColors.secondary),
                                  padding: const EdgeInsets.symmetric(vertical: 8),
                                  minimumSize: const Size(0, 36),
                                ),
                              ),
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: matchingInvoice != null
                                  ? ElevatedButton.icon(
                                      onPressed: () => _showSingleInvoiceDetail(context, matchingInvoice, order),
                                      icon: const Icon(Icons.receipt_rounded, size: 15, color: Colors.white),
                                      label: Text('Bill: ${matchingInvoice.invoiceNumber}', style: const TextStyle(fontSize: 11, color: Colors.white, fontWeight: FontWeight.bold)),
                                      style: ElevatedButton.styleFrom(
                                        backgroundColor: AppColors.success,
                                        padding: const EdgeInsets.symmetric(vertical: 8),
                                        minimumSize: const Size(0, 36),
                                      ),
                                    )
                                  : ElevatedButton.icon(
                                      onPressed: () => _handleGenerateInvoice(order, challanNumber: d.challanNumber),
                                      icon: const Icon(Icons.receipt_long, size: 15),
                                      label: const Text('Bill Challan', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600)),
                                      style: ElevatedButton.styleFrom(
                                        padding: const EdgeInsets.symmetric(vertical: 8),
                                        minimumSize: const Size(0, 36),
                                      ),
                                    ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                );
              }).toList(),
            );
          },
        ),
      ],
    );
  }

  Color _getStatusColor(String status) {
    switch (status) {
      case 'InProcess':
        return AppColors.primaryLight;
      case 'Completed':
        return AppColors.success;
      case 'Dispatched':
        return AppColors.secondary;
      default:
        return AppColors.textSecondary;
    }
  }

  void _showOrderDetailModal(BuildContext context, WashingOrder order) {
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
              height: MediaQuery.of(context).size.height * 0.9,
              child: _buildOrderDetailPane(order, ref),
            );
          },
        );
      },
    );
  }

  Widget _buildInvoiceActionButton(BuildContext context, WashingOrder order, WidgetRef effectiveRef, {required bool isMobile}) {
    final invoicesAsync = effectiveRef.watch(invoicesByOrderIdProvider(order.id));

    return invoicesAsync.when(
      loading: () => const SizedBox(
        width: 24,
        height: 24,
        child: CircularProgressIndicator(strokeWidth: 2),
      ),
      error: (_, __) => ElevatedButton.icon(
        onPressed: () => _showBillingChoiceModal(context, order),
        icon: Icon(Icons.receipt_long_rounded, size: isMobile ? 15 : 16),
        label: Text(isMobile ? 'Bill' : 'Generate Bill / Invoice', style: TextStyle(fontSize: isMobile ? 12 : 14)),
        style: ElevatedButton.styleFrom(
          minimumSize: isMobile ? const Size(36, 36) : null,
        ),
      ),
      data: (invoices) {
        if (invoices.isNotEmpty) {
          final label = invoices.length == 1
              ? 'View Bill (${invoices.first.invoiceNumber})'
              : 'View Bills (${invoices.length})';
          return ElevatedButton.icon(
            onPressed: () => _showInvoicesSheet(context, order, invoices),
            icon: Icon(Icons.receipt_rounded, size: isMobile ? 15 : 16, color: Colors.white),
            label: Text(isMobile ? 'View Bill' : label, style: TextStyle(fontSize: isMobile ? 12 : 14, fontWeight: FontWeight.bold, color: Colors.white)),
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.success,
              minimumSize: isMobile ? const Size(36, 36) : null,
            ),
          );
        }

        return ElevatedButton.icon(
          onPressed: () => _showBillingChoiceModal(context, order),
          icon: Icon(Icons.receipt_long_rounded, size: isMobile ? 15 : 16),
          label: Text(isMobile ? 'Invoice' : 'Generate Bill / Invoice', style: TextStyle(fontSize: isMobile ? 12 : 14)),
          style: ElevatedButton.styleFrom(
            minimumSize: isMobile ? const Size(36, 36) : null,
          ),
        );
      },
    );
  }

  Future<void> _handleGenerateInvoice(WashingOrder order, {String? challanNumber}) async {
    try {
      final invoiceId = await ref.read(billingNotifierProvider).generateInvoiceForOrder(
            orderId: order.id,
            challanNumber: challanNumber,
            discountAmount: 0.0,
            taxAmount: 0.0,
          );

      final db = ref.read(databaseProvider);
      final inv = await (db.select(db.invoices)..where((t) => t.id.equals(invoiceId))).getSingleOrNull();

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(challanNumber != null
                ? 'Tax Invoice ${inv?.invoiceNumber ?? ''} ready for Challan $challanNumber!'
                : 'Tax Invoice ${inv?.invoiceNumber ?? ''} generated and debited to Customer Khata!'),
            backgroundColor: AppColors.success,
            duration: const Duration(seconds: 2),
            action: inv != null
                ? SnackBarAction(
                    label: 'VIEW BILL',
                    textColor: Colors.white,
                    onPressed: () {
                      if (mounted) {
                        _showSingleInvoiceDetail(context, inv, order);
                      }
                    },
                  )
                : null,
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error generating invoice: $e'), backgroundColor: AppColors.error),
        );
      }
    }
  }

  Future<void> _showBillingChoiceModal(BuildContext context, WashingOrder order) async {
    final db = ref.read(databaseProvider);
    final dispatches = await (db.select(db.orderDispatches)..where((t) => t.orderId.equals(order.id))).get();
    final existingInvoices = await (db.select(db.invoices)..where((t) => t.orderId.equals(order.id))).get();

    if (!context.mounted) return;

    // If order has existing invoices and no extra dispatches, open directly
    if (existingInvoices.isNotEmpty && dispatches.isEmpty) {
      _showInvoicesSheet(context, order, existingInvoices);
      return;
    }

    // If multiple dispatches exist, give operator choice of combined or separate bills
    if (dispatches.length > 1) {
      showModalBottomSheet(
        context: context,
        backgroundColor: AppColors.surface,
        shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(16))),
        builder: (ctx) {
          final totalPiecesDispatched = dispatches.fold(0, (sum, d) => sum + d.quantity);
          return Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(Icons.receipt_long_rounded, color: AppColors.primaryLight, size: 24),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text('Billing Options: ${order.orderNumber}', style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                Text(
                  'Choose whether to combine all challans in one bill or generate separate bills:',
                  style: TextStyle(color: AppColors.textMuted, fontSize: 13),
                ),
                const SizedBox(height: 20),
                Card(
                  color: AppColors.surfaceLight.withValues(alpha: 0.4),
                  child: ListTile(
                    leading: CircleAvatar(
                      backgroundColor: AppColors.primary,
                      child: Icon(Icons.all_inbox_rounded, color: Colors.white, size: 20),
                    ),
                    title: const Text('Combined Bill (All Challans in One)', style: TextStyle(fontWeight: FontWeight.bold)),
                    subtitle: Text('One consolidated tax invoice for all $totalPiecesDispatched dispatched pieces across ${dispatches.length} challans.'),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () {
                      Navigator.of(ctx).pop();
                      _handleGenerateInvoice(order);
                    },
                  ),
                ),
                const SizedBox(height: 10),
                Card(
                  color: AppColors.surfaceLight.withValues(alpha: 0.4),
                  child: ListTile(
                    leading: CircleAvatar(
                      backgroundColor: AppColors.secondary,
                      child: Icon(Icons.receipt_outlined, color: Colors.white, size: 20),
                    ),
                    title: const Text('Separate Bill Per Challan', style: TextStyle(fontWeight: FontWeight.bold)),
                    subtitle: const Text('Generate distinct tax invoices for each dispatch gate pass.'),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () {
                      Navigator.of(ctx).pop();
                      _showChallanBillingListModal(context, order, dispatches, existingInvoices);
                    },
                  ),
                ),
                const SizedBox(height: 10),
              ],
            ),
          );
        },
      );
    } else {
      // 1 dispatch or 0 dispatches: generate or open single invoice directly
      _handleGenerateInvoice(order, challanNumber: dispatches.isNotEmpty ? dispatches.first.challanNumber : null);
    }
  }

  void _showChallanBillingListModal(
    BuildContext context,
    WashingOrder order,
    List<OrderDispatch> dispatches,
    List<Invoice> existingInvoices,
  ) {
    showModalBottomSheet(
      context: context,
      backgroundColor: AppColors.surface,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(16))),
      builder: (ctx) {
        return Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text('Select Challan to Bill', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  IconButton(icon: const Icon(Icons.close), onPressed: () => Navigator.of(ctx).pop()),
                ],
              ),
              const SizedBox(height: 4),
              Text('Generate or view bill for individual gate passes:', style: TextStyle(color: AppColors.textMuted, fontSize: 13)),
              const SizedBox(height: 16),
              ...dispatches.map((d) {
                final existing = existingInvoices.where((inv) =>
                  inv.challanNumber == d.challanNumber
                ).firstOrNull;

                return Card(
                  margin: const EdgeInsets.only(bottom: 8),
                  child: ListTile(
                    leading: CircleAvatar(
                      backgroundColor: (existing != null ? AppColors.success : AppColors.secondary).withValues(alpha: 0.2),
                      child: Icon(
                        existing != null ? Icons.check_circle_outline : Icons.local_shipping_outlined,
                        color: existing != null ? AppColors.success : AppColors.secondary,
                        size: 20,
                      ),
                    ),
                    title: Text('Challan ${d.challanNumber} (${d.quantity} pcs)', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                    subtitle: Text(d.receivingFirm, style: const TextStyle(fontSize: 12)),
                    trailing: existing != null
                        ? ElevatedButton.icon(
                            style: ElevatedButton.styleFrom(backgroundColor: AppColors.success),
                            onPressed: () {
                              Navigator.of(ctx).pop();
                              _showSingleInvoiceDetail(context, existing, order);
                            },
                            icon: const Icon(Icons.visibility_outlined, size: 14, color: Colors.white),
                            label: Text('View (${existing.invoiceNumber})', style: const TextStyle(fontSize: 11, color: Colors.white)),
                          )
                        : ElevatedButton.icon(
                            onPressed: () {
                              Navigator.of(ctx).pop();
                              _handleGenerateInvoice(order, challanNumber: d.challanNumber);
                            },
                            icon: const Icon(Icons.receipt_long, size: 14),
                            label: const Text('Generate Bill', style: TextStyle(fontSize: 11)),
                          ),
                  ),
                );
              }),
            ],
          ),
        );
      },
    );
  }

  void _showInvoicesSheet(BuildContext context, WashingOrder order, List<Invoice> invoices) {
    if (invoices.length == 1) {
      _showSingleInvoiceDetail(context, invoices.first, order);
      return;
    }

    showModalBottomSheet(
      context: context,
      backgroundColor: AppColors.surface,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(16))),
      builder: (ctx) {
        return Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Order Bills (${invoices.length})', style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  IconButton(icon: const Icon(Icons.close), onPressed: () => Navigator.of(ctx).pop()),
                ],
              ),
              const SizedBox(height: 12),
              ...invoices.map((inv) {
                return Card(
                  margin: const EdgeInsets.only(bottom: 8),
                  child: ListTile(
                    leading: CircleAvatar(
                      backgroundColor: AppColors.success,
                      child: Icon(Icons.receipt_rounded, color: Colors.white, size: 20),
                    ),
                    title: Text(inv.invoiceNumber, style: const TextStyle(fontWeight: FontWeight.bold)),
                    subtitle: Text('₹${inv.finalTotal.toStringAsFixed(2)} • ${inv.challanNumber != null ? "Challan: ${inv.challanNumber}" : "Full Order"}'),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () {
                      Navigator.of(ctx).pop();
                      _showSingleInvoiceDetail(context, inv, order);
                    },
                  ),
                );
              }),
            ],
          ),
        );
      },
    );
  }

  Future<void> _showSingleInvoiceDetail(BuildContext context, Invoice invoice, WashingOrder order) async {
    final billedDetails = await ref.read(billingNotifierProvider).getInvoiceBilledDetails(invoice);
    if (!context.mounted) return;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppColors.surface,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(16))),
      builder: (ctx) {
        return DraggableScrollableSheet(
          initialChildSize: 0.65,
          maxChildSize: 0.9,
          minChildSize: 0.4,
          expand: false,
          builder: (context, scrollCtrl) {
            return SingleChildScrollView(
              controller: scrollCtrl,
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(invoice.invoiceNumber, style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: AppColors.primaryLight)),
                          const SizedBox(height: 2),
                          Text('Order: ${order.orderNumber}', style: TextStyle(color: AppColors.textMuted, fontSize: 13)),
                          if (invoice.challanNumber != null)
                            Text('Challan #: ${invoice.challanNumber}', style: TextStyle(color: AppColors.secondary, fontSize: 13, fontWeight: FontWeight.bold)),
                        ],
                      ),
                      Chip(
                        label: Text(invoice.status.toUpperCase(), style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 11)),
                        backgroundColor: (invoice.status == 'Paid' ? AppColors.success : AppColors.warning).withValues(alpha: 0.2),
                      ),
                    ],
                  ),
                  const Divider(height: 24),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('Invoice Date:', style: TextStyle(color: AppColors.textMuted)),
                      Text(dateFormat.format(DateTime.fromMillisecondsSinceEpoch(invoice.invoiceDate)), style: const TextStyle(fontWeight: FontWeight.bold)),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('Billed Pieces:', style: TextStyle(color: AppColors.textMuted)),
                      Text(
                        '${billedDetails.totalBilledPieces} pcs${billedDetails.totalBilledPieces != order.totalPieces ? " (of ${order.totalPieces} intake)" : ""}',
                        style: TextStyle(fontWeight: FontWeight.bold, color: AppColors.primaryLight),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('Subtotal:', style: TextStyle(color: AppColors.textMuted)),
                      Text('₹${invoice.subtotal.toStringAsFixed(2)}', style: const TextStyle(fontWeight: FontWeight.bold)),
                    ],
                  ),
                  if (invoice.discountAmount > 0) ...[
                    const SizedBox(height: 8),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('Discount:', style: TextStyle(color: AppColors.textMuted)),
                        Text('-₹${invoice.discountAmount.toStringAsFixed(2)}', style: TextStyle(fontWeight: FontWeight.bold, color: AppColors.success)),
                      ],
                    ),
                  ],
                  if (invoice.taxAmount > 0) ...[
                    const SizedBox(height: 8),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('GST Tax:', style: TextStyle(color: AppColors.textMuted)),
                        Text('+₹${invoice.taxAmount.toStringAsFixed(2)}', style: const TextStyle(fontWeight: FontWeight.bold)),
                      ],
                    ),
                  ],
                  const Divider(height: 20),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text('Total Amount:', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                      Text('₹${invoice.finalTotal.toStringAsFixed(2)}', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: AppColors.success)),
                    ],
                  ),
                  const SizedBox(height: 24),
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed: () => _handlePrintThermalInvoice(invoice, order),
                          icon: const Icon(Icons.print_outlined),
                          label: const Text('2" Thermal Bill'),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: ElevatedButton.icon(
                          onPressed: () => _handlePrintPdfInvoice(invoice, order),
                          icon: const Icon(Icons.picture_as_pdf_outlined),
                          label: const Text('A4 PDF / Share'),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }

  Future<void> _handlePrintThermalInvoice(Invoice invoice, WashingOrder order) async {
    final db = ref.read(databaseProvider);

    final customer = await (db.select(db.customers)..where((t) => t.id.equals(order.customerId))).getSingleOrNull();
    if (customer == null) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Could not load customer data'), backgroundColor: Colors.red),
        );
      }
      return;
    }

    final lots = await (db.select(db.orderLots)..where((t) => t.orderId.equals(order.id))).get();
    final billedDetails = await ref.read(billingNotifierProvider).getInvoiceBilledDetails(invoice);
    final upiId = AppSettingsService.getUpiId();

    final structured = ThermalPrinterService.generateStructuredInvoiceReceipt(
      invoice: invoice,
      customer: customer,
      order: order,
      lots: lots,
      lotItemsMap: billedDetails.lotItemsMap,
      billedPieces: billedDetails.totalBilledPieces,
      lotBilledPieces: billedDetails.lotBilledPieces,
      upiId: upiId,
      paidAmount: invoice.status == 'Paid' ? invoice.finalTotal : 0.0,
      customerBalance: customer.openingBalance,
    );

    if (!mounted) return;
    await ThermalPrinterService.pickAndPrint(
      context: context,
      bytes: structured.bodyBytes,
      qrData: structured.qrData,
      qrLabel: structured.qrLabel,
      footerBytes: structured.footerBytes,
      title: 'Print Invoice: ${invoice.invoiceNumber}',
    );
  }

  Future<void> _handlePrintPdfInvoice(Invoice invoice, WashingOrder order) async {
    final db = ref.read(databaseProvider);

    final customer = await (db.select(db.customers)..where((t) => t.id.equals(order.customerId))).getSingleOrNull();
    if (customer == null) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Could not load customer data'), backgroundColor: Colors.red),
        );
      }
      return;
    }

    final lots = await (db.select(db.orderLots)..where((t) => t.orderId.equals(order.id))).get();
    final billedDetails = await ref.read(billingNotifierProvider).getInvoiceBilledDetails(invoice);
    final upiId = AppSettingsService.getUpiId();

    if (!mounted) return;
    await PdfInvoiceGenerator.shareInvoicePdf(
      invoice: invoice,
      customer: customer,
      order: order,
      lots: lots,
      lotItemsMap: billedDetails.lotItemsMap,
      billedPieces: billedDetails.totalBilledPieces,
      lotBilledPieces: billedDetails.lotBilledPieces,
      upiId: upiId,
    );
  }

  Future<void> _handleThermalSlipPrint(WashingOrder order) async {
    final db = ref.read(databaseProvider);

    // Load customer
    final customer = await (db.select(db.customers)..where((t) => t.id.equals(order.customerId))).getSingleOrNull();
    if (customer == null) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Could not load customer data'), backgroundColor: Colors.red),
        );
      }
      return;
    }

    final lots = await (db.select(db.orderLots)..where((t) => t.orderId.equals(order.id))).get();

    final lotItemsMap = <String, List<WashingOrderItem>>{};
    for (final lot in lots) {
      final items = await (db.select(db.washingOrderItems)..where((t) => t.lotId.equals(lot.id))).get();
      lotItemsMap[lot.id] = items;
    }

    final structured = ThermalPrinterService.generateStructuredOrderSlip(
      order: order,
      customer: customer,
      lots: lots,
      lotItemsMap: lotItemsMap,
    );

    if (!mounted) return;
    await ThermalPrinterService.pickAndPrint(
      context: context,
      bytes: structured.bodyBytes,
      qrData: structured.qrData,
      qrLabel: structured.qrLabel,
      footerBytes: structured.footerBytes,
      title: 'Print Order Routing Slip: ${order.orderNumber}',
    );
  }

  Future<void> _handleThermalGatePassPrint(WashingOrder order, OrderDispatch dispatch) async {
    final db = ref.read(databaseProvider);

    // Load customer
    final customer = await (db.select(db.customers)..where((t) => t.id.equals(order.customerId))).getSingleOrNull();
    if (customer == null) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Could not load customer data'), backgroundColor: Colors.red),
        );
      }
      return;
    }

    // Load lot
    final lot = await (db.select(db.orderLots)..where((t) => t.id.equals(dispatch.lotId))).getSingleOrNull();
    final lotNumber = lot?.lotNumber ?? '1';

    final structured = ThermalPrinterService.generateStructuredGatePassSlip(
      order: order,
      customer: customer,
      challanNumber: dispatch.challanNumber,
      receivingFirm: dispatch.receivingFirm,
      quantity: dispatch.quantity,
      lotNumber: lotNumber,
      signatureBase64: dispatch.gatePassSignature,
    );

    if (!mounted) return;
    await ThermalPrinterService.pickAndPrint(
      context: context,
      bytes: structured.bodyBytes,
      qrData: structured.qrData,
      qrLabel: structured.qrLabel,
      footerBytes: structured.footerBytes,
      title: 'Print Gate Pass: ${dispatch.challanNumber}',
    );
  }

  Future<void> _showDispatchModal(BuildContext context, WashingOrder order) async {
    final db = ref.read(databaseProvider);
    List<OrderLot> lotList = await (db.select(db.orderLots)..where((t) => t.orderId.equals(order.id))).get();

    // If order has no lots created yet, generate a fallback lot so dispatch is never blocked
    if (lotList.isEmpty) {
      final fallbackLotId = const Uuid().v4();
      await db.into(db.orderLots).insert(
        OrderLotsCompanion.insert(
          id: fallbackLotId,
          orderId: order.id,
          lotNumber: '1',
          lotPieces: order.totalPieces,
          preWashStatus: 'Ready',
          remarks: const Value('Auto-created lot for dispatch'),
        ),
      );
      lotList = await (db.select(db.orderLots)..where((t) => t.orderId.equals(order.id))).get();
    }

    // Calculate remaining pieces to dispatch
    final dispatches = await (db.select(db.orderDispatches)..where((t) => t.orderId.equals(order.id))).get();
    final totalDispatched = dispatches.fold(0, (sum, d) => sum + d.quantity);
    final remainingPieces = (order.totalPieces - totalDispatched).clamp(0, order.totalPieces);

    final autoChallan = 'CH-${DateTime.now().millisecondsSinceEpoch.toString().substring(7)}';
    final firmCtrl = TextEditingController(text: 'Main Finishing Unit');
    final challanCtrl = TextEditingController(text: autoChallan);
    final qtyCtrl = TextEditingController(text: (remainingPieces > 0 ? remainingPieces : order.totalPieces).toString());
    final damagedCtrl = TextEditingController(text: '0');
    bool isFinalDispatch = false;
    String? selectedLotId = lotList.isNotEmpty ? lotList.first.id : null;
    String? signatureBase64;
    final formKey = GlobalKey<FormState>();
    bool isSubmitting = false;

    if (!context.mounted) return;

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (ctx) {
        return Consumer(
          builder: (dialogCtx, dialogRef, _) {
            return StatefulBuilder(
              builder: (modalCtx, setModalState) {
                return AlertDialog(
                  backgroundColor: AppColors.surface,
                  title: Row(
                    children: [
                      Icon(Icons.local_shipping_rounded, color: AppColors.secondary),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          'Dispatch & Gate Pass: ${order.orderNumber}',
                          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                  content: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 480),
                    child: SizedBox(
                      width: double.maxFinite,
                      child: Form(
                        key: formKey,
                        child: SingleChildScrollView(
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              DropdownButtonFormField<String>(
                                initialValue: selectedLotId,
                                decoration: const InputDecoration(
                                  labelText: 'Select Batch Lot *',
                                  prefixIcon: Icon(Icons.inventory_2_outlined),
                                ),
                                items: lotList.map((l) {
                                  return DropdownMenuItem(
                                    value: l.id,
                                    child: Text('Lot ${l.lotNumber} (${l.lotPieces} pcs) - ${l.preWashStatus}'),
                                  );
                                }).toList(),
                                validator: (val) => val == null ? 'Please select a lot' : null,
                                onChanged: (val) => setModalState(() => selectedLotId = val),
                              ),
                              const SizedBox(height: 12),
                              TextFormField(
                                controller: firmCtrl,
                                decoration: const InputDecoration(
                                  labelText: 'Receiving Firm / Finishing Unit *',
                                  hintText: 'e.g., Star Finishing Unit / Warehouse',
                                  prefixIcon: Icon(Icons.business_outlined),
                                ),
                                validator: (val) {
                                  if (val == null || val.trim().isEmpty) {
                                    return 'Please enter receiving firm name';
                                  }
                                  return null;
                                },
                              ),
                              const SizedBox(height: 12),
                              TextFormField(
                                controller: challanCtrl,
                                decoration: const InputDecoration(
                                  labelText: 'Gate Challan / Vehicle # *',
                                  hintText: 'e.g., CH-9082 / JH-01-AB-1234',
                                  prefixIcon: Icon(Icons.tag_outlined),
                                ),
                                validator: (val) {
                                  if (val == null || val.trim().isEmpty) {
                                    return 'Please enter challan or vehicle number';
                                  }
                                  return null;
                                },
                              ),
                              const SizedBox(height: 12),
                              TextFormField(
                                controller: qtyCtrl,
                                keyboardType: TextInputType.number,
                                inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                                decoration: InputDecoration(
                                  labelText: 'Dispatched Quantity (pcs) *',
                                  helperText: 'Available pending: $remainingPieces pcs (Total: ${order.totalPieces})',
                                  prefixIcon: const Icon(Icons.check_circle_outline),
                                ),
                                validator: (val) {
                                  if (val == null || val.trim().isEmpty) {
                                    return 'Please enter quantity';
                                  }
                                  final q = int.tryParse(val.trim());
                                  if (q == null || q <= 0) {
                                    return 'Enter a valid positive number';
                                  }
                                  return null;
                                },
                              ),
                              const SizedBox(height: 12),
                              TextFormField(
                                controller: damagedCtrl,
                                keyboardType: TextInputType.number,
                                inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                                decoration: InputDecoration(
                                  labelText: 'Damaged / Destroyed Pieces (pcs)',
                                  helperText: 'Recorded for factory tracking; NOT billed to client',
                                  prefixIcon: Icon(Icons.warning_amber_rounded, color: AppColors.warning),
                                ),
                              ),
                              const SizedBox(height: 12),
                              Container(
                                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                                decoration: BoxDecoration(
                                  color: isFinalDispatch ? AppColors.secondary.withValues(alpha: 0.1) : AppColors.surfaceLight,
                                  borderRadius: BorderRadius.circular(8),
                                  border: Border.all(
                                    color: isFinalDispatch ? AppColors.secondary : AppColors.border,
                                  ),
                                ),
                                child: CheckboxListTile(
                                  contentPadding: EdgeInsets.zero,
                                  value: isFinalDispatch,
                                  activeColor: AppColors.secondary,
                                  title: const Text('Final Delivery / Close Order', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
                                  subtitle: Text(
                                    'Mark order as fully Dispatched, even if piece count is less due to damages.',
                                    style: TextStyle(fontSize: 11, color: AppColors.textMuted),
                                  ),
                                  onChanged: (val) {
                                    setModalState(() {
                                      isFinalDispatch = val ?? false;
                                    });
                                  },
                                ),
                              ),
                              const SizedBox(height: 16),

                              // S Pen Signature row
                              Container(
                                padding: const EdgeInsets.all(12),
                                decoration: BoxDecoration(
                                  color: AppColors.surfaceLight,
                                  borderRadius: BorderRadius.circular(8),
                                  border: Border.all(
                                    color: signatureBase64 != null ? AppColors.success : AppColors.border,
                                  ),
                                ),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          const Text('S Pen / Driver Sign-off', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
                                          const SizedBox(height: 2),
                                          Text(
                                            signatureBase64 != null ? '✅ Driver signature attached' : 'Optional sign on device',
                                            style: TextStyle(
                                              fontSize: 11,
                                              color: signatureBase64 != null ? AppColors.success : AppColors.textMuted,
                                              fontWeight: signatureBase64 != null ? FontWeight.bold : FontWeight.normal,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    ElevatedButton.icon(
                                      onPressed: () async {
                                        final sig = await SignatureDialog.show(modalCtx);
                                        if (sig != null) {
                                          setModalState(() => signatureBase64 = sig);
                                        }
                                      },
                                      icon: const Icon(Icons.draw_rounded, size: 16),
                                      label: Text(signatureBase64 != null ? 'Retake' : 'S-Pen Sign'),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                  actions: [
                    TextButton(
                      onPressed: isSubmitting ? null : () => Navigator.of(ctx).pop(),
                      child: const Text('Cancel'),
                    ),
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.secondary,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                      ),
                      onPressed: isSubmitting
                          ? null
                          : () async {
                              if (!formKey.currentState!.validate()) return;
                              if (selectedLotId == null) {
                                ScaffoldMessenger.of(ctx).showSnackBar(
                                  const SnackBar(content: Text('Please select a batch lot')),
                                );
                                return;
                              }

                              setModalState(() => isSubmitting = true);

                              try {
                                final qty = int.parse(qtyCtrl.text.trim());
                                final damaged = int.tryParse(damagedCtrl.text.trim()) ?? 0;
                                final challan = challanCtrl.text.trim();
                                final firm = firmCtrl.text.trim();

                                await dialogRef.read(productionNotifierProvider).recordDispatch(
                                      orderId: order.id,
                                      lotId: selectedLotId!,
                                      receivingFirm: firm,
                                      challanNumber: challan,
                                      quantity: qty,
                                      gatePassSignature: signatureBase64,
                                      isFinalDispatch: isFinalDispatch,
                                      damagedPieces: damaged,
                                    );

                                if (ctx.mounted) {
                                  Navigator.of(ctx).pop();
                                }

                                // Load the freshly inserted dispatch
                                final latestDispatches = await (db.select(db.orderDispatches)
                                      ..where((t) => t.orderId.equals(order.id))
                                      ..orderBy([(t) => OrderingTerm(expression: t.dispatchDate, mode: OrderingMode.desc)]))
                                    .get();

                                if (context.mounted) {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                      content: Text('✅ Gate Pass $challan generated! ($qty pcs dispatched${damaged > 0 ? ', $damaged damaged/short' : ''})'),
                                      backgroundColor: AppColors.success,
                                      duration: const Duration(seconds: 2),
                                      action: SnackBarAction(
                                        label: 'PRINT SLIP',
                                        textColor: Colors.white,
                                        onPressed: () {
                                          if (latestDispatches.isNotEmpty && context.mounted) {
                                            _handleThermalGatePassPrint(order, latestDispatches.first);
                                          }
                                        },
                                      ),
                                    ),
                                  );
                                }
                              } catch (e) {
                                setModalState(() => isSubmitting = false);
                                if (context.mounted) {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                      content: Text('Failed to record dispatch: $e'),
                                      backgroundColor: AppColors.error,
                                    ),
                                  );
                                }
                              }
                            },
                      child: isSubmitting
                          ? const SizedBox(
                              width: 20,
                              height: 20,
                              child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white),
                            )
                          : const Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(Icons.local_shipping_rounded, size: 18),
                                SizedBox(width: 8),
                                Text('Confirm Dispatch & Generate Gate Pass'),
                              ],
                            ),
                    ),
                  ],
                );
              },
            );
          },
        );
      },
    );
  }
}
