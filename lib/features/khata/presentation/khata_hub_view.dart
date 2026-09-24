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
  final currencyFormat = NumberFormat.currency(locale: 'en_IN', symbol: '₹ ', decimalDigits: 2);
  final dateFormat = DateFormat('dd MMM yyyy, hh:mm a');

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(48),
        child: Container(
          color: AppColors.surface,
          child: TabBar(
            controller: _tabController,
            isScrollable: true,
            tabAlignment: TabAlignment.start,
            labelColor: AppColors.primaryLight,
            unselectedLabelColor: AppColors.textSecondary,
            indicatorColor: AppColors.primaryLight,
            tabs: const [
              Tab(icon: Icon(Icons.account_balance_wallet_rounded, size: 18), text: 'Customer Khata (Receivables)'),
              Tab(icon: Icon(Icons.store_rounded, size: 18), text: 'Vendor Khata (Supplier Payables)'),
            ],
          ),
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _buildCustomerKhataList(),
          _buildVendorKhataList(),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: AppColors.secondary,
        onPressed: () {
          if (_tabController.index == 0) {
            // Customer quick receipt
            _showQuickCustomerPaymentModal(context);
          } else {
            // Add vendor
            _showAddVendorModal(context);
          }
        },
        icon: const Icon(Icons.add, color: Colors.white),
        label: Text(
          _tabController.index == 0 ? 'Log Customer Receipt' : 'Add Chemical Vendor',
          style: const TextStyle(color: Colors.white),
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
          return const Center(child: Text('No customers registered yet', style: TextStyle(color: AppColors.textMuted)));
        }

        return ListView.separated(
          padding: const EdgeInsets.all(16),
          itemCount: customers.length,
          separatorBuilder: (_, __) => const SizedBox(height: 8),
          itemBuilder: (context, index) {
            final c = customers[index];
            final txsAsync = ref.watch(customerTransactionsProvider(c.id));

            return Card(
              child: ExpansionTile(
                leading: CircleAvatar(
                  backgroundColor: AppColors.primary,
                  child: Text(
                    c.customerName[0].toUpperCase(),
                    style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                  ),
                ),
                title: Text(c.customerName, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                subtitle: Text('${c.customerCode} • ${c.mobileNumber}'),
                trailing: txsAsync.when(
                  loading: () => const SizedBox(width: 20, height: 20, child: CircularProgressIndicator(strokeWidth: 2)),
                  error: (_, __) => const SizedBox.shrink(),
                  data: (txs) {
                    final balance = txs.isNotEmpty ? txs.first.balanceAfter : c.openingBalance;
                    return Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          currencyFormat.format(balance),
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 14,
                            color: balance > 0 ? AppColors.warning : AppColors.success,
                          ),
                        ),
                        Text(
                          balance > 0 ? 'Due' : 'Cleared',
                          style: const TextStyle(fontSize: 10, color: AppColors.textMuted),
                        ),
                      ],
                    );
                  },
                ),
                children: [
                  txsAsync.when(
                    loading: () => const LinearProgressIndicator(),
                    error: (e, _) => Text('Error: $e'),
                    data: (txs) {
                      if (txs.isEmpty) {
                        return const Padding(
                          padding: EdgeInsets.all(12),
                          child: Text('No ledger entries yet', style: TextStyle(color: AppColors.textMuted)),
                        );
                      }

                      return Column(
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
                      );
                    },
                  ),
                ],
              ),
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
          return const Center(child: Text('No raw material vendors added yet', style: TextStyle(color: AppColors.textMuted)));
        }

        return ListView.separated(
          padding: const EdgeInsets.all(16),
          itemCount: vendors.length,
          separatorBuilder: (_, __) => const SizedBox(height: 8),
          itemBuilder: (context, index) {
            final v = vendors[index];
            final txsAsync = ref.watch(vendorTransactionsProvider(v.id));

            return Card(
              child: ExpansionTile(
                leading: CircleAvatar(
                  backgroundColor: AppColors.pillarMaterials,
                  child: Text(
                    v.vendorName[0].toUpperCase(),
                    style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                  ),
                ),
                title: Text(v.vendorName, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                subtitle: Text('Mobile: ${v.mobileNumber} ${v.gstNumber != null ? "• GST: ${v.gstNumber}" : ""}'),
                trailing: txsAsync.when(
                  loading: () => const SizedBox(width: 20, height: 20, child: CircularProgressIndicator(strokeWidth: 2)),
                  error: (_, __) => const SizedBox.shrink(),
                  data: (txs) {
                    final balance = txs.isNotEmpty ? txs.first.balanceAfter : v.openingBalance;
                    return Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          currencyFormat.format(balance),
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 14,
                            color: balance > 0 ? AppColors.error : AppColors.success,
                          ),
                        ),
                        Text(
                          balance > 0 ? 'Payable to Vendor' : 'Cleared',
                          style: const TextStyle(fontSize: 10, color: AppColors.textMuted),
                        ),
                      ],
                    );
                  },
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
                  txsAsync.when(
                    loading: () => const LinearProgressIndicator(),
                    error: (e, _) => Text('Error: $e'),
                    data: (txs) {
                      if (txs.isEmpty) {
                        return const Padding(
                          padding: EdgeInsets.all(12),
                          child: Text('No transaction history', style: TextStyle(color: AppColors.textMuted)),
                        );
                      }

                      return Column(
                        children: txs.take(5).map((tx) {
                          final isPurchase = tx.creditAmount > 0;
                          return ListTile(
                            dense: true,
                            leading: Icon(
                              isPurchase ? Icons.add_shopping_cart_rounded : Icons.money_off_rounded,
                              color: isPurchase ? AppColors.error : AppColors.success,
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
                                color: isPurchase ? AppColors.error : AppColors.success,
                                fontSize: 12,
                              ),
                            ),
                          );
                        }).toList(),
                      );
                    },
                  ),
                ],
              ),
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
                  backgroundColor: AppColors.surface,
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
              backgroundColor: AppColors.surface,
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
                  backgroundColor: AppColors.surface,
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
