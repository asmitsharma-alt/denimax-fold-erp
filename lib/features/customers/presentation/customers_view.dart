import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/database/app_database.dart';
import '../../billing/providers/billing_providers.dart';
import '../../production/providers/production_providers.dart';
import '../providers/customer_providers.dart';

class CustomersView extends ConsumerStatefulWidget {
  final ValueChanged<Customer>? onCustomerSelected;

  const CustomersView({super.key, this.onCustomerSelected});

  @override
  ConsumerState<CustomersView> createState() => _CustomersViewState();
}

class _CustomersViewState extends ConsumerState<CustomersView> {
  String _searchQuery = '';
  Customer? _selectedCustomer;

  final currencyFormat = NumberFormat.currency(locale: 'en_IN', symbol: '₹ ', decimalDigits: 2);
  final dateFormat = DateFormat('dd MMM yyyy, hh:mm a');

  @override
  Widget build(BuildContext context) {
    final customersAsync = ref.watch(customersStreamProvider);

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: customersAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (err, st) => Center(child: Text('Error loading customers: $err')),
        data: (customers) {
          final filtered = customers.where((c) {
            final q = _searchQuery.toLowerCase();
            return c.customerName.toLowerCase().contains(q) ||
                (c.companyName?.toLowerCase().contains(q) ?? false) ||
                c.mobileNumber.contains(q) ||
                c.customerCode.toLowerCase().contains(q);
          }).toList();

          return LayoutBuilder(
            builder: (context, constraints) {
              final isWide = constraints.maxWidth >= 720;

              if (!isWide) {
                // Single column list view (Cover display or small window)
                return _buildCustomerList(filtered, false);
              }

              // Dual-pane view (Inner screen / Desktop)
              return Row(
                children: [
                  SizedBox(
                    width: 320,
                    child: _buildCustomerList(filtered, true),
                  ),
                  const VerticalDivider(width: 1, color: AppColors.border),
                  Expanded(
                    child: _selectedCustomer != null
                        ? _buildCustomer360Profile(_selectedCustomer!)
                        : const Center(
                            child: Text(
                              'Select a customer from the left to view 360° Profile & Khata',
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
        onPressed: () => _showAddCustomerDialog(context),
        icon: const Icon(Icons.person_add_rounded, color: Colors.white),
        label: const Text('Add Customer', style: TextStyle(color: Colors.white)),
      ),
    );
  }

  Widget _buildCustomerList(List<Customer> customers, bool isDualPane) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 10, 16, 8),
          child: TextField(
            decoration: InputDecoration(
              hintText: 'Search by client, firm, phone...',
              prefixIcon: const Icon(Icons.search, size: 20, color: AppColors.textSecondary),
              suffixIcon: _searchQuery.isNotEmpty
                  ? IconButton(
                      icon: const Icon(Icons.clear, size: 18),
                      onPressed: () => setState(() => _searchQuery = ''),
                    )
                  : null,
            ),
            onChanged: (val) => setState(() => _searchQuery = val),
          ),
        ),
        Expanded(
          child: customers.isEmpty
              ? const Center(
                  child: Text('No customers found', style: TextStyle(color: AppColors.textMuted)),
                )
              : ListView.builder(
                  padding: const EdgeInsets.symmetric(vertical: 4),
                  itemCount: customers.length,
                  itemBuilder: (context, index) {
                    final c = customers[index];
                    final isSelected = _selectedCustomer?.id == c.id && isDualPane;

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
                          setState(() => _selectedCustomer = c);
                          widget.onCustomerSelected?.call(c);
                          if (!isDualPane) {
                            _showCustomerDetailsModal(context, c);
                          }
                        },
                        child: Padding(
                          padding: const EdgeInsets.all(14),
                          child: Row(
                            children: [
                              Container(
                                width: 38,
                                height: 38,
                                decoration: BoxDecoration(
                                  color: AppColors.secondary,
                                  borderRadius: BorderRadius.circular(11),
                                ),
                                child: Center(
                                  child: Text(
                                    c.customerName.isNotEmpty ? c.customerName[0].toUpperCase() : 'C',
                                    style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16),
                                  ),
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      c.customerName,
                                      style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 15, letterSpacing: -0.3, color: AppColors.textPrimary),
                                    ),
                                    const SizedBox(height: 2),
                                    if (c.companyName != null && c.companyName!.isNotEmpty)
                                      Text(
                                        c.companyName!,
                                        style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w500, color: AppColors.textSecondary),
                                      ),
                                    Text(
                                      c.mobileNumber,
                                      style: const TextStyle(fontSize: 11, color: AppColors.textMuted),
                                    ),
                                  ],
                                ),
                              ),
                              const Icon(Icons.chevron_right_rounded, size: 18, color: AppColors.textMuted),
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

  Widget _buildCustomer360Profile(Customer customer, [WidgetRef? modalRef]) {
    final effectiveRef = modalRef ?? ref;

    return DefaultTabController(
      length: 4,
      child: Column(
        children: [
          // Customer Header
          LayoutBuilder(
            builder: (context, headerConstraints) {
              final isNarrow = headerConstraints.maxWidth < 600;
              final customerInfo = Row(
                children: [
                  CircleAvatar(
                    radius: 24,
                    backgroundColor: AppColors.primary,
                    child: Text(
                      customer.customerName.isNotEmpty ? customer.customerName[0].toUpperCase() : 'C',
                      style: const TextStyle(fontSize: 20, color: Colors.white, fontWeight: FontWeight.bold),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(customer.customerName, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold), overflow: TextOverflow.ellipsis),
                        Text(
                          '${customer.customerCode} ${customer.companyName != null ? "• ${customer.companyName}" : ""}',
                          style: const TextStyle(color: AppColors.textSecondary, fontSize: 12),
                          overflow: TextOverflow.ellipsis,
                        ),
                        Text('Mobile: ${customer.mobileNumber}', style: const TextStyle(color: AppColors.textMuted, fontSize: 11)),
                      ],
                    ),
                  ),
                ],
              );

              final actionBtn = ElevatedButton.icon(
                onPressed: () => _showRecordPaymentDialog(context, customer),
                icon: const Icon(Icons.payments_rounded, size: 16),
                label: const Text('Log Payment Receipt'),
              );

              return Container(
                padding: const EdgeInsets.all(16),
                color: AppColors.surface,
                child: isNarrow
                    ? Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          customerInfo,
                          const SizedBox(height: 12),
                          actionBtn,
                        ],
                      )
                    : Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          customerInfo,
                          actionBtn,
                        ],
                      ),
              );
            },
          ),

          // Tabs
          const Material(
            color: AppColors.surface,
            child: TabBar(
              isScrollable: true,
              tabAlignment: TabAlignment.start,
              indicatorColor: AppColors.primaryLight,
              tabs: [
                Tab(text: 'Khata Ledger'),
                Tab(text: 'Active Lots'),
                Tab(text: 'Invoices'),
                Tab(text: 'Client Info'),
              ],
            ),
          ),

          // Tab views
          Expanded(
            child: TabBarView(
              children: [
                _buildKhataTab(customer, effectiveRef),
                _buildActiveOrdersTab(customer, effectiveRef),
                _buildInvoicesTab(customer, effectiveRef),
                _buildProfileInfoTab(customer),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildKhataTab(Customer customer, [WidgetRef? modalRef]) {
    final effectiveRef = modalRef ?? ref;
    final transactionsAsync = effectiveRef.watch(customerTransactionsProvider(customer.id));

    return transactionsAsync.when(
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (err, st) => Center(child: Text('Error: $err')),
      data: (txs) {
        final currentBalance = txs.isNotEmpty ? txs.first.balanceAfter : customer.openingBalance;

        return Column(
          children: [
            // Ledger summary card
            Container(
              margin: const EdgeInsets.all(16),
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
                      const Text('NET KHATA BALANCE DUE', style: TextStyle(fontSize: 11, color: AppColors.textSecondary, fontWeight: FontWeight.bold)),
                      const SizedBox(height: 4),
                      Text(
                        currencyFormat.format(currentBalance),
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: currentBalance > 0 ? AppColors.warning : AppColors.success,
                        ),
                      ),
                      Text(
                        currentBalance > 0 ? 'Customer owes factory' : 'Balance cleared / In advance',
                        style: const TextStyle(fontSize: 12, color: AppColors.textMuted),
                      ),
                    ],
                  ),
                  OutlinedButton.icon(
                    onPressed: () => _showRecordPaymentDialog(context, customer),
                    icon: const Icon(Icons.add_card, size: 16),
                    label: const Text('Add Payment'),
                  ),
                ],
              ),
            ),

            // Transactions list
            Expanded(
              child: txs.isEmpty
                  ? const Center(child: Text('No transactions recorded yet', style: TextStyle(color: AppColors.textMuted)))
                  : ListView.builder(
                      itemCount: txs.length,
                      itemBuilder: (context, index) {
                        final tx = txs[index];
                        final isDebit = tx.debitAmount > 0;

                        return ListTile(
                          leading: CircleAvatar(
                            backgroundColor: isDebit ? AppColors.error.withOpacity(0.15) : AppColors.success.withOpacity(0.15),
                            child: Icon(
                              isDebit ? Icons.arrow_outward_rounded : Icons.arrow_downward_rounded,
                              color: isDebit ? AppColors.error : AppColors.success,
                              size: 18,
                            ),
                          ),
                          title: Text(
                            tx.transactionType,
                            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
                          ),
                          subtitle: Text(
                            '${dateFormat.format(DateTime.fromMillisecondsSinceEpoch(tx.transactionDate))}\n${tx.notes ?? ""}',
                            style: const TextStyle(fontSize: 11, color: AppColors.textMuted),
                          ),
                          trailing: Column(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                isDebit ? '+ ${currencyFormat.format(tx.debitAmount)}' : '- ${currencyFormat.format(tx.creditAmount)}',
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 14,
                                  color: isDebit ? AppColors.error : AppColors.success,
                                ),
                              ),
                              Text(
                                'Bal: ${currencyFormat.format(tx.balanceAfter)}',
                                style: const TextStyle(fontSize: 11, color: AppColors.textSecondary),
                              ),
                            ],
                          ),
                        );
                      },
                    ),
            ),
          ],
        );
      },
    );
  }

  Widget _buildActiveOrdersTab(Customer customer, [WidgetRef? modalRef]) {
    final effectiveRef = modalRef ?? ref;
    final ordersAsync = effectiveRef.watch(ordersStreamProvider(null));

    return ordersAsync.when(
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (err, st) => Center(child: Text('Error: $err')),
      data: (orders) {
        final clientOrders = orders.where((o) => o.customerId == customer.id).toList();

        if (clientOrders.isEmpty) {
          return const Center(child: Text('No active orders for this client', style: TextStyle(color: AppColors.textMuted)));
        }

        return ListView.builder(
          padding: const EdgeInsets.all(12),
          itemCount: clientOrders.length,
          itemBuilder: (context, index) {
            final o = clientOrders[index];
            return Card(
              margin: const EdgeInsets.only(bottom: 8),
              child: ListTile(
                title: Text('${o.orderNumber} • ${o.garmentType}', style: const TextStyle(fontWeight: FontWeight.bold)),
                subtitle: Text('${o.totalPieces} pieces • Status: ${o.status}'),
                trailing: Chip(
                  label: Text(o.status, style: const TextStyle(fontSize: 11)),
                  backgroundColor: o.status == 'Completed' ? AppColors.success.withOpacity(0.2) : AppColors.primaryLight.withOpacity(0.2),
                ),
              ),
            );
          },
        );
      },
    );
  }

  Widget _buildInvoicesTab(Customer customer, [WidgetRef? modalRef]) {
    final effectiveRef = modalRef ?? ref;
    final invoicesAsync = effectiveRef.watch(invoicesByCustomerIdProvider(customer.id));

    return invoicesAsync.when(
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (err, st) => Center(child: Text('Error: $err')),
      data: (invoices) {
        if (invoices.isEmpty) {
          return const Center(child: Text('No invoices generated yet', style: TextStyle(color: AppColors.textMuted)));
        }

        return ListView.builder(
          padding: const EdgeInsets.all(12),
          itemCount: invoices.length,
          itemBuilder: (context, index) {
            final inv = invoices[index];
            return Card(
              margin: const EdgeInsets.only(bottom: 8),
              child: ListTile(
                title: Text(inv.invoiceNumber, style: const TextStyle(fontWeight: FontWeight.bold)),
                subtitle: Text('Date: ${dateFormat.format(DateTime.fromMillisecondsSinceEpoch(inv.invoiceDate))}'),
                trailing: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(currencyFormat.format(inv.finalTotal), style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                    Text(inv.status, style: TextStyle(fontSize: 11, color: inv.status == 'Paid' ? AppColors.success : AppColors.warning)),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }

  Widget _buildProfileInfoTab(Customer customer) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _infoRow('Customer Code', customer.customerCode),
              _infoRow('Full Name', customer.customerName),
              _infoRow('Company / Brand', customer.companyName ?? 'N/A'),
              _infoRow('Mobile Number', customer.mobileNumber),
              _infoRow('GSTIN Number', customer.gstNumber ?? 'Unregistered'),
              _infoRow('Factory / Office Address', customer.address ?? 'Not specified'),
              _infoRow('Opening Balance', currencyFormat.format(customer.openingBalance)),
              _infoRow('Account Created', dateFormat.format(DateTime.fromMillisecondsSinceEpoch(customer.createdAt))),
            ],
          ),
        ),
      ),
    );
  }

  Widget _infoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 160,
            child: Text(label, style: const TextStyle(color: AppColors.textSecondary, fontSize: 13)),
          ),
          Expanded(
            child: Text(value, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 13)),
          ),
        ],
      ),
    );
  }

  void _showCustomerDetailsModal(BuildContext context, Customer customer) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppColors.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (ctx) {
        return Consumer(
          builder: (sheetCtx, modalRef, _) {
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
                  Expanded(child: _buildCustomer360Profile(customer, modalRef)),
                ],
              ),
            );
          },
        );
      },
    );
  }

  void _showAddCustomerDialog(BuildContext context) {
    final formKey = GlobalKey<FormState>();
    final nameCtrl = TextEditingController();
    final companyCtrl = TextEditingController();
    final phoneCtrl = TextEditingController();
    final addressCtrl = TextEditingController();
    final gstCtrl = TextEditingController();
    final balanceCtrl = TextEditingController(text: '0');

    showDialog(
      context: context,
      builder: (ctx) {
        return Consumer(
          builder: (dialogCtx, dialogRef, _) {
            return AlertDialog(
              backgroundColor: AppColors.surface,
              title: const Text('Add New Customer'),
              content: SingleChildScrollView(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 440),
                  child: SizedBox(
                    width: double.maxFinite,
                    child: Form(
                      key: formKey,
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          TextFormField(
                            controller: nameCtrl,
                            decoration: const InputDecoration(labelText: 'Customer Full Name *'),
                            validator: (v) => (v == null || v.trim().isEmpty) ? 'Please enter customer name' : null,
                          ),
                          const SizedBox(height: 10),
                          TextFormField(controller: companyCtrl, decoration: const InputDecoration(labelText: 'Trade / Brand Name (e.g. DC, Rishi)')),
                          const SizedBox(height: 10),
                          TextFormField(
                            controller: phoneCtrl,
                            keyboardType: TextInputType.phone,
                            decoration: const InputDecoration(labelText: 'Mobile Number *'),
                            validator: (v) => (v == null || v.trim().isEmpty) ? 'Please enter mobile number' : null,
                          ),
                          const SizedBox(height: 10),
                          TextFormField(controller: addressCtrl, decoration: const InputDecoration(labelText: 'Address')),
                          const SizedBox(height: 10),
                          TextFormField(controller: gstCtrl, decoration: const InputDecoration(labelText: 'GSTIN (Optional)')),
                          const SizedBox(height: 10),
                          TextFormField(controller: balanceCtrl, keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: 'Opening Balance (₹)')),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
              actions: [
                TextButton(onPressed: () => Navigator.of(ctx).pop(), child: const Text('Cancel')),
                ElevatedButton(
                  onPressed: () async {
                    if (!formKey.currentState!.validate()) return;
                    await dialogRef.read(customerNotifierProvider).createCustomer(
                          name: nameCtrl.text.trim(),
                          companyName: companyCtrl.text.trim().isEmpty ? null : companyCtrl.text.trim(),
                          mobileNumber: phoneCtrl.text.trim(),
                          address: addressCtrl.text.trim().isEmpty ? null : addressCtrl.text.trim(),
                          gstNumber: gstCtrl.text.trim().isEmpty ? null : gstCtrl.text.trim(),
                          openingBalance: double.tryParse(balanceCtrl.text) ?? 0.0,
                        );
                    if (ctx.mounted) Navigator.of(ctx).pop();
                    if (context.mounted) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Customer profile created successfully'),
                          backgroundColor: AppColors.success,
                          behavior: SnackBarBehavior.floating,
                        ),
                      );
                    }
                  },
                  child: const Text('Save Customer'),
                ),
              ],
            );
          },
        );
      },
    );
  }

  void _showRecordPaymentDialog(BuildContext context, Customer customer) {
    final amountCtrl = TextEditingController();
    final notesCtrl = TextEditingController();
    String paymentMode = 'Cash';

    showDialog(
      context: context,
      builder: (ctx) {
        return Consumer(
          builder: (dialogCtx, dialogRef, _) {
            return StatefulBuilder(
              builder: (context, setModalState) {
                return AlertDialog(
                  backgroundColor: AppColors.surface,
                  title: Text('Log Payment: ${customer.customerName}'),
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
                            autofocus: true,
                            decoration: const InputDecoration(
                              labelText: 'Received Amount (₹) *',
                              prefixText: '₹ ',
                            ),
                          ),
                          const SizedBox(height: 12),
                          DropdownButtonFormField<String>(
                            value: paymentMode,
                            decoration: const InputDecoration(labelText: 'Payment Mode'),
                            items: const [
                              DropdownMenuItem(value: 'Cash', child: Text('Cash')),
                              DropdownMenuItem(value: 'UPI', child: Text('UPI / QR')),
                              DropdownMenuItem(value: 'Cheque', child: Text('Cheque')),
                              DropdownMenuItem(value: 'BankTransfer', child: Text('Bank Transfer (NEFT/RTGS)')),
                            ],
                            onChanged: (val) {
                              if (val != null) setModalState(() => paymentMode = val);
                            },
                          ),
                          const SizedBox(height: 12),
                          TextField(
                            controller: notesCtrl,
                            decoration: const InputDecoration(labelText: 'Notes / UTR / Reference #'),
                          ),
                        ],
                      ),
                    ),
                  ),
                  actions: [
                    TextButton(onPressed: () => Navigator.of(ctx).pop(), child: const Text('Cancel')),
                    ElevatedButton(
                      onPressed: () async {
                        final amount = double.tryParse(amountCtrl.text);
                        if (amount == null || amount <= 0) return;
                        await dialogRef.read(customerNotifierProvider).recordPayment(
                              customerId: customer.id,
                              amount: amount,
                              paymentMode: paymentMode,
                              notes: notesCtrl.text.trim().isEmpty ? null : notesCtrl.text.trim(),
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
}
