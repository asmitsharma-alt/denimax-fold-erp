import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/database/app_database.dart';
import '../../customers/providers/customer_providers.dart';
import '../providers/vendor_providers.dart';

class KhataHubView extends ConsumerStatefulWidget {
  const KhataHubView({super.key});

  @override
  ConsumerState<KhataHubView> createState() => _KhataHubViewState();
}

class _KhataHubViewState extends ConsumerState<KhataHubView> with SingleTickerProviderStateMixin {
  late TabController _tabController;
  int _tabIndex = 0;
  final currencyFormat = NumberFormat.currency(locale: 'en_IN', symbol: '₹ ', decimalDigits: 2);
  final dateFormat = DateFormat('dd MMM yyyy, hh:mm a');

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
    _tabController.addListener(() {
      if (_tabController.indexIsChanging || _tabController.index != _tabIndex) {
        setState(() => _tabIndex = _tabController.index);
      }
    });
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  Widget _buildSegmentButton(int index, String label, IconData icon) {
    final isSelected = _tabIndex == index;
    return Expanded(
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () => setState(() => _tabIndex = index),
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
          alignment: Alignment.center,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                icon,
                size: 15,
                color: isSelected ? Colors.white : AppColors.textSecondary,
              ),
              const SizedBox(width: 6),
              Flexible(
                child: Text(
                  label,
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
                    color: isSelected ? Colors.white : AppColors.textSecondary,
                    letterSpacing: -0.2,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Column(
        children: [
          Container(
            margin: const EdgeInsets.fromLTRB(16, 10, 16, 8),
            padding: const EdgeInsets.all(3),
            decoration: BoxDecoration(
              color: AppColors.surface,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: AppColors.border, width: 0.5),
            ),
            child: Row(
              children: [
                _buildSegmentButton(0, 'Receivables', Icons.account_balance_wallet_rounded),
                _buildSegmentButton(1, 'Payables', Icons.store_rounded),
              ],
            ),
          ),
          Expanded(
            child: _tabIndex == 0
                ? _buildCustomerKhataList()
                : _buildVendorKhataList(),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: AppColors.secondary,
        onPressed: () {
          if (_tabIndex == 0) {
            _showQuickCustomerPaymentModal(context);
          } else {
            _showAddVendorModal(context);
          }
        },
        icon: const Icon(Icons.add, color: Colors.white),
        label: Text(
          _tabIndex == 0 ? 'Log Customer Receipt' : 'Add Chemical Vendor',
          style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w600),
        ),
      ),
    );
  }

  Widget _buildCustomerKhataList() {
    final customersAsync = ref.watch(customersStreamProvider);

    return customersAsync.when(
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (e, _) => Center(child: Text('Error: $e')),
      data: (customers) {
        if (customers.isEmpty) {
          return Center(child: Text('No customers registered yet', style: TextStyle(color: AppColors.textMuted)));
        }

        return ListView.builder(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 80),
          itemCount: customers.length,
          itemBuilder: (context, index) {
            final c = customers[index];
            final txsAsync = ref.watch(customerTransactionsProvider(c.id));

            return txsAsync.when(
              loading: () => Container(
                margin: const EdgeInsets.only(bottom: 8),
                height: 68,
                decoration: BoxDecoration(
                  color: AppColors.surfaceGrouped,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: AppColors.border, width: 0.75),
                ),
                child: const Center(child: SizedBox(width: 20, height: 20, child: CircularProgressIndicator(strokeWidth: 2))),
              ),
              error: (_, __) => const SizedBox.shrink(),
              data: (txs) {
                final balance = txs.isNotEmpty ? txs.first.balanceAfter : c.openingBalance;
                final isDue = balance > 0;
                final badgeColor = isDue ? AppColors.warning : AppColors.success;

                return Container(
                  margin: const EdgeInsets.only(bottom: 8),
                  decoration: BoxDecoration(
                    color: AppColors.surfaceGrouped,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: AppColors.border, width: 0.75),
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(16),
                    child: Theme(
                      data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
                      child: ExpansionTile(
                        shape: const Border(),
                        collapsedShape: const Border(),
                        tilePadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 4),
                        leading: Container(
                          width: 38,
                          height: 38,
                          decoration: BoxDecoration(
                            color: AppColors.primary.withValues(alpha: 0.15),
                            borderRadius: BorderRadius.circular(11),
                            border: Border.all(color: AppColors.primary.withValues(alpha: 0.3), width: 0.5),
                          ),
                          child: Center(
                            child: Text(
                              c.customerName.isNotEmpty ? c.customerName[0].toUpperCase() : 'C',
                              style: TextStyle(color: AppColors.primary, fontWeight: FontWeight.bold, fontSize: 16),
                            ),
                          ),
                        ),
                        title: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Expanded(
                              child: Text(
                                c.customerName,
                                style: TextStyle(fontWeight: FontWeight.w600, fontSize: 15, letterSpacing: -0.2, color: AppColors.textPrimary),
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                            const SizedBox(width: 8),
                            Text(
                              currencyFormat.format(balance),
                              style: TextStyle(
                                fontWeight: FontWeight.w600,
                                fontSize: 15,
                                letterSpacing: -0.2,
                                color: badgeColor,
                              ),
                            ),
                          ],
                        ),
                        subtitle: Padding(
                          padding: const EdgeInsets.only(top: 3),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Expanded(
                                child: Text(
                                  '${c.customerCode} • ${c.mobileNumber}',
                                  style: TextStyle(fontSize: 12, color: AppColors.textMuted),
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                              Container(
                                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 1.5),
                                decoration: BoxDecoration(
                                  color: badgeColor.withValues(alpha: 0.15),
                                  borderRadius: BorderRadius.circular(5),
                                  border: Border.all(color: badgeColor.withValues(alpha: 0.3), width: 0.5),
                                ),
                                child: Text(
                                  isDue ? 'Due' : 'Cleared',
                                  style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: badgeColor),
                                ),
                              ),
                            ],
                          ),
                        ),
                        children: [
                          if (txs.isEmpty)
                            Padding(
                              padding: EdgeInsets.all(12),
                              child: Text('No ledger entries yet', style: TextStyle(color: AppColors.textMuted)),
                            )
                          else
                            Column(
                              children: txs.take(5).map((tx) {
                                final isDebit = tx.debitAmount > 0;
                                return ListTile(
                                  dense: true,
                                  leading: Icon(
                                    isDebit ? Icons.arrow_outward_rounded : Icons.arrow_downward_rounded,
                                    color: isDebit ? AppColors.error : AppColors.success,
                                    size: 16,
                                  ),
                                  title: Text(tx.transactionType, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 12)),
                                  subtitle: Text(
                                    '${dateFormat.format(DateTime.fromMillisecondsSinceEpoch(tx.transactionDate))} ${tx.notes != null ? "• ${tx.notes}" : ""}',
                                    style: const TextStyle(fontSize: 10),
                                  ),
                                  trailing: Text(
                                    isDebit ? '+ ${currencyFormat.format(tx.debitAmount)}' : '- ${currencyFormat.format(tx.creditAmount)}',
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      color: isDebit ? AppColors.error : AppColors.success,
                                      fontSize: 12,
                                    ),
                                  ),
                                );
                              }).toList(),
                            ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            );
          },
        );
      },
    );
  }

  Widget _buildVendorKhataList() {
    final vendorsAsync = ref.watch(vendorsStreamProvider);

    return vendorsAsync.when(
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (e, _) => Center(child: Text('Error: $e')),
      data: (vendors) {
        if (vendors.isEmpty) {
          return Center(child: Text('No raw material vendors added yet', style: TextStyle(color: AppColors.textMuted)));
        }

        return ListView.builder(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 80),
          itemCount: vendors.length,
          itemBuilder: (context, index) {
            final v = vendors[index];
            final txsAsync = ref.watch(vendorTransactionsProvider(v.id));

            return txsAsync.when(
              loading: () => Container(
                margin: const EdgeInsets.only(bottom: 8),
                height: 68,
                decoration: BoxDecoration(
                  color: AppColors.surfaceGrouped,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: AppColors.border, width: 0.75),
                ),
                child: const Center(child: SizedBox(width: 20, height: 20, child: CircularProgressIndicator(strokeWidth: 2))),
              ),
              error: (_, __) => const SizedBox.shrink(),
              data: (txs) {
                final balance = txs.isNotEmpty ? txs.first.balanceAfter : v.openingBalance;
                final isPayable = balance > 0;
                final badgeColor = isPayable ? AppColors.error : AppColors.success;

                return Container(
                  margin: const EdgeInsets.only(bottom: 8),
                  decoration: BoxDecoration(
                    color: AppColors.surfaceGrouped,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: AppColors.border, width: 0.75),
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(16),
                    child: Theme(
                      data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
                      child: ExpansionTile(
                        shape: const Border(),
                        collapsedShape: const Border(),
                        tilePadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 4),
                        leading: Container(
                          width: 38,
                          height: 38,
                          decoration: BoxDecoration(
                            color: AppColors.pillarMaterials.withValues(alpha: 0.15),
                            borderRadius: BorderRadius.circular(11),
                            border: Border.all(color: AppColors.pillarMaterials.withValues(alpha: 0.3), width: 0.5),
                          ),
                          child: Center(
                            child: Text(
                              v.vendorName.isNotEmpty ? v.vendorName[0].toUpperCase() : 'V',
                              style: TextStyle(color: AppColors.pillarMaterials, fontWeight: FontWeight.bold, fontSize: 16),
                            ),
                          ),
                        ),
                        title: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Expanded(
                              child: Text(
                                v.vendorName,
                                style: TextStyle(fontWeight: FontWeight.w600, fontSize: 15, letterSpacing: -0.2, color: AppColors.textPrimary),
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                            const SizedBox(width: 8),
                            Text(
                              currencyFormat.format(balance),
                              style: TextStyle(
                                fontWeight: FontWeight.w600,
                                fontSize: 15,
                                letterSpacing: -0.2,
                                color: badgeColor,
                              ),
                            ),
                          ],
                        ),
                        subtitle: Padding(
                          padding: const EdgeInsets.only(top: 3),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Expanded(
                                child: Text(
                                  'Mobile: ${v.mobileNumber} ${v.gstNumber != null ? "• GST: ${v.gstNumber}" : ""}',
                                  style: TextStyle(fontSize: 12, color: AppColors.textMuted),
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                              Container(
                                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 1.5),
                                decoration: BoxDecoration(
                                  color: badgeColor.withValues(alpha: 0.15),
                                  borderRadius: BorderRadius.circular(5),
                                  border: Border.all(color: badgeColor.withValues(alpha: 0.3), width: 0.5),
                                ),
                                child: Text(
                                  isPayable ? 'Payable' : 'Cleared',
                                  style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: badgeColor),
                                ),
                              ),
                            ],
                          ),
                        ),
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                              Padding(
                                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                                child: ElevatedButton.icon(
                                  onPressed: () => _showVendorPaymentModal(context, v),
                                  icon: const Icon(Icons.payment, size: 16),
                                  label: const Text('Log Disbursed Payment'),
                                ),
                              ),
                            ],
                          ),
                          if (txs.isEmpty)
                            Padding(
                              padding: EdgeInsets.all(12),
                              child: Text('No transaction history', style: TextStyle(color: AppColors.textMuted)),
                            )
                          else
                            Column(
                              children: txs.take(5).map((tx) {
                                final isPurchase = tx.creditAmount > 0;
                                return ListTile(
                                  dense: true,
                                  leading: Icon(
                                    isPurchase ? Icons.shopping_cart_outlined : Icons.check_circle_outline,
                                    color: isPurchase ? AppColors.warning : AppColors.success,
                                    size: 16,
                                  ),
                                  title: Text(tx.transactionType, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 12)),
                                  subtitle: Text(
                                    '${dateFormat.format(DateTime.fromMillisecondsSinceEpoch(tx.transactionDate))} ${tx.notes != null ? "• ${tx.notes}" : ""}',
                                    style: const TextStyle(fontSize: 10),
                                  ),
                                  trailing: Text(
                                    isPurchase ? '+ ${currencyFormat.format(tx.creditAmount)}' : '- ${currencyFormat.format(tx.debitAmount)}',
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      color: isPurchase ? AppColors.warning : AppColors.success,
                                      fontSize: 12,
                                    ),
                                  ),
                                );
                              }).toList(),
                            ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            );
          },
        );
      },
    );
  }

  void _showQuickCustomerPaymentModal(BuildContext context) {
    final customersAsync = ref.read(customersStreamProvider);
    final customers = customersAsync.value ?? [];
    if (customers.isEmpty) return;

    String selectedCustId = customers.first.id;
    final amountCtrl = TextEditingController();
    String mode = 'Cash';

    showDialog(
      context: context,
      builder: (ctx) {
        return Consumer(
          builder: (dialogCtx, dialogRef, _) {
            return StatefulBuilder(
              builder: (context, setModalState) {
                return AlertDialog(
                  backgroundColor: AppColors.surfaceGrouped,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                    side: BorderSide(color: AppColors.border, width: 0.75),
                  ),
                  title: const Text('Quick Customer Payment Receipt'),
                  content: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 400),
                    child: SizedBox(
                      width: double.maxFinite,
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          DropdownButtonFormField<String>(
                            value: selectedCustId,
                            decoration: const InputDecoration(labelText: 'Select Customer *'),
                            items: customers.map((c) {
                              return DropdownMenuItem(value: c.id, child: Text(c.customerName));
                            }).toList(),
                            onChanged: (val) {
                              if (val != null) setModalState(() => selectedCustId = val);
                            },
                          ),
                          const SizedBox(height: 10),
                          TextField(
                            controller: amountCtrl,
                            keyboardType: TextInputType.number,
                            decoration: const InputDecoration(labelText: 'Amount (₹) *', prefixText: '₹ '),
                          ),
                          const SizedBox(height: 10),
                          DropdownButtonFormField<String>(
                            value: mode,
                            decoration: const InputDecoration(labelText: 'Payment Mode'),
                            items: const [
                              DropdownMenuItem(value: 'Cash', child: Text('Cash')),
                              DropdownMenuItem(value: 'UPI', child: Text('UPI / QR')),
                              DropdownMenuItem(value: 'Cheque', child: Text('Cheque')),
                              DropdownMenuItem(value: 'BankTransfer', child: Text('Bank Transfer')),
                            ],
                            onChanged: (val) {
                              if (val != null) setModalState(() => mode = val);
                            },
                          ),
                        ],
                      ),
                    ),
                  ),
                  actions: [
                    TextButton(onPressed: () => Navigator.of(ctx).pop(), child: const Text('Cancel')),
                    ElevatedButton(
                      onPressed: () async {
                        final amt = double.tryParse(amountCtrl.text);
                        if (amt == null || amt <= 0) return;
                        await dialogRef.read(customerNotifierProvider).recordPayment(
                              customerId: selectedCustId,
                              amount: amt,
                              paymentMode: mode,
                            );
                        if (ctx.mounted) Navigator.of(ctx).pop();
                      },
                      child: const Text('Record Credit Entry'),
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

  void _showAddVendorModal(BuildContext context) {
    final nameCtrl = TextEditingController();
    final phoneCtrl = TextEditingController();
    final gstCtrl = TextEditingController();
    final balanceCtrl = TextEditingController(text: '0');

    showDialog(
      context: context,
      builder: (ctx) {
        return Consumer(
          builder: (dialogCtx, dialogRef, _) {
            return AlertDialog(
              backgroundColor: AppColors.surfaceGrouped,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
                side: BorderSide(color: AppColors.border, width: 0.75),
              ),
              title: const Text('Add Raw Material / Chemical Vendor'),
              content: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 400),
                child: SizedBox(
                  width: double.maxFinite,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      TextField(controller: nameCtrl, decoration: const InputDecoration(labelText: 'Vendor / Firm Name *')),
                      const SizedBox(height: 10),
                      TextField(controller: phoneCtrl, keyboardType: TextInputType.phone, decoration: const InputDecoration(labelText: 'Mobile Number *')),
                      const SizedBox(height: 10),
                      TextField(controller: gstCtrl, decoration: const InputDecoration(labelText: 'GSTIN (Optional)')),
                      const SizedBox(height: 10),
                      TextField(controller: balanceCtrl, keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: 'Opening Payable Balance (₹)')),
                    ],
                  ),
                ),
              ),
              actions: [
                TextButton(onPressed: () => Navigator.of(ctx).pop(), child: const Text('Cancel')),
                ElevatedButton(
                  onPressed: () async {
                    if (nameCtrl.text.trim().isEmpty || phoneCtrl.text.trim().isEmpty) return;
                    await dialogRef.read(vendorNotifierProvider).createVendor(
                          name: nameCtrl.text.trim(),
                          mobileNumber: phoneCtrl.text.trim(),
                          gstNumber: gstCtrl.text.trim().isEmpty ? null : gstCtrl.text.trim(),
                          openingBalance: double.tryParse(balanceCtrl.text) ?? 0.0,
                        );
                    if (ctx.mounted) Navigator.of(ctx).pop();
                  },
                  child: const Text('Save Vendor'),
                ),
              ],
            );
          },
        );
      },
    );
  }

  void _showVendorPaymentModal(BuildContext context, Vendor vendor) {
    final amountCtrl = TextEditingController();
    final notesCtrl = TextEditingController();
    String mode = 'BankTransfer';

    showDialog(
      context: context,
      builder: (ctx) {
        return Consumer(
          builder: (dialogCtx, dialogRef, _) {
            return StatefulBuilder(
              builder: (context, setModalState) {
                return AlertDialog(
                  backgroundColor: AppColors.surfaceGrouped,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                    side: BorderSide(color: AppColors.border, width: 0.75),
                  ),
                  title: Text('Disburse Payment to ${vendor.vendorName}'),
                  content: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 400),
                    child: SizedBox(
                      width: double.maxFinite,
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          TextField(
                            controller: amountCtrl,
                            keyboardType: TextInputType.number,
                            decoration: const InputDecoration(labelText: 'Paid Amount (₹) *', prefixText: '₹ '),
                          ),
                          const SizedBox(height: 10),
                          DropdownButtonFormField<String>(
                            value: mode,
                            decoration: const InputDecoration(labelText: 'Payment Mode'),
                            items: const [
                              DropdownMenuItem(value: 'BankTransfer', child: Text('Bank Transfer (NEFT/RTGS)')),
                              DropdownMenuItem(value: 'Cash', child: Text('Cash')),
                              DropdownMenuItem(value: 'UPI', child: Text('UPI / QR')),
                              DropdownMenuItem(value: 'Cheque', child: Text('Cheque')),
                            ],
                            onChanged: (val) {
                              if (val != null) setModalState(() => mode = val);
                            },
                          ),
                          const SizedBox(height: 10),
                          TextField(controller: notesCtrl, decoration: const InputDecoration(labelText: 'Reference # / Bank UTR')),
                        ],
                      ),
                    ),
                  ),
                  actions: [
                    TextButton(onPressed: () => Navigator.of(ctx).pop(), child: const Text('Cancel')),
                    ElevatedButton(
                      onPressed: () async {
                        final amt = double.tryParse(amountCtrl.text);
                        if (amt == null || amt <= 0) return;
                        await dialogRef.read(vendorNotifierProvider).recordVendorPayment(
                              vendorId: vendor.id,
                              amount: amt,
                              paymentMode: mode,
                              notes: notesCtrl.text.trim().isEmpty ? null : notesCtrl.text.trim(),
                            );
                        if (ctx.mounted) Navigator.of(ctx).pop();
                      },
                      child: const Text('Confirm Disbursement'),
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
