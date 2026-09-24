import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_constants.dart';
import '../providers/expense_providers.dart';

class ExpensesView extends ConsumerStatefulWidget {
  const ExpensesView({super.key});

  @override
  ConsumerState<ExpensesView> createState() => _ExpensesViewState();
}

class _ExpensesViewState extends ConsumerState<ExpensesView> {
  final currencyFormat = NumberFormat.currency(locale: 'en_IN', symbol: '₹ ', decimalDigits: 2);
  final dateFormat = DateFormat('dd MMM yyyy');

  @override
  Widget build(BuildContext context) {
    final expensesAsync = ref.watch(miscellaneousExpensesStreamProvider);

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Three Pillars Visual Banner
            const Text(
              'DENIMAX THREE-PILLAR EXPENSE ARCHITECTURE (MODULE 8)',
              style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: AppColors.textSecondary, letterSpacing: 0.5),
            ),
            const SizedBox(height: 10),

            LayoutBuilder(
              builder: (context, constraints) {
                final isNarrow = constraints.maxWidth < 650;
                final pillar1 = _buildPillarCard('PILLAR 1: STAFF COSTS', 'Salaries, Daily Wages, Overtime & Fooding', AppColors.pillarStaff, Icons.groups_rounded);
                final pillar2 = _buildPillarCard('PILLAR 2: RAW MATERIALS', 'Chemicals Consumed in Batches vs Bulk Stock', AppColors.pillarMaterials, Icons.science_rounded);
                final pillar3 = _buildPillarCard('PILLAR 3: OVERHEAD', 'Electricity/EB, Boiler Wood, Rent & Maintenance', AppColors.pillarOverhead, Icons.bolt_rounded);

                if (isNarrow) {
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      pillar1,
                      const SizedBox(height: 8),
                      pillar2,
                      const SizedBox(height: 8),
                      pillar3,
                    ],
                  );
                }

                return Row(
                  children: [
                    Expanded(child: pillar1),
                    const SizedBox(width: 12),
                    Expanded(child: pillar2),
                    const SizedBox(width: 12),
                    Expanded(child: pillar3),
                  ],
                );
              },
            ),
            const SizedBox(height: 24),

            // Overhead Expenses List Header
            LayoutBuilder(
              builder: (context, constraints) {
                final isNarrow = constraints.maxWidth < 600;
                final title = const Text(
                  'PILLAR 3: MISCELLANEOUS & OVERHEAD EXPENSES',
                  style: TextStyle(fontSize: 13, fontWeight: FontWeight.bold, color: AppColors.pillarOverhead),
                );
                final btn = ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(backgroundColor: AppColors.pillarOverhead),
                  onPressed: () => _showAddExpenseModal(context),
                  icon: const Icon(Icons.add, size: 16, color: Colors.white),
                  label: const Text('Log Overhead Expense', style: TextStyle(color: Colors.white)),
                );

                if (isNarrow) {
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      title,
                      const SizedBox(height: 10),
                      btn,
                    ],
                  );
                }

                return Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    title,
                    btn,
                  ],
                );
              },
            ),
            const SizedBox(height: 12),

            expensesAsync.when(
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (e, _) => Center(child: Text('Error: $e')),
              data: (expenses) {
                if (expenses.isEmpty) {
                  return const Center(
                    child: Padding(
                      padding: EdgeInsets.all(32),
                      child: Text('No miscellaneous expenses logged yet', style: TextStyle(color: AppColors.textMuted)),
                    ),
                  );
                }

                return ListView.separated(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: expenses.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 8),
                  itemBuilder: (context, index) {
                    final exp = expenses[index];

                    return Card(
                      child: ListTile(
                        leading: CircleAvatar(
                          backgroundColor: AppColors.pillarOverhead.withOpacity(0.15),
                          child: Icon(Icons.receipt_long_rounded, color: AppColors.pillarOverhead),
                        ),
                        title: Text('${exp.category} ${exp.payeeName != null ? "• ${exp.payeeName}" : ""}', style: const TextStyle(fontWeight: FontWeight.bold)),
                        subtitle: Text(
                          '${dateFormat.format(DateTime.fromMillisecondsSinceEpoch(exp.expenseDate))} • Paid via ${exp.paymentMode}\n${exp.notes ?? ""}',
                          style: const TextStyle(fontSize: 11, color: AppColors.textMuted),
                        ),
                        trailing: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Text(currencyFormat.format(exp.amount), style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
                            Text('Paid: ${currencyFormat.format(exp.paidAmount)}', style: const TextStyle(fontSize: 10, color: AppColors.textSecondary)),
                          ],
                        ),
                      ),
                    );
                  },
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPillarCard(String title, String subtitle, Color color, IconData icon) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: color.withOpacity(0.08),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: color.withOpacity(0.3)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, color: color, size: 20),
              const SizedBox(width: 8),
              Expanded(
                child: Text(title, style: TextStyle(color: color, fontWeight: FontWeight.bold, fontSize: 11)),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Text(subtitle, style: const TextStyle(fontSize: 11, color: AppColors.textSecondary)),
        ],
      ),
    );
  }

  void _showAddExpenseModal(BuildContext context) {
    String category = AppConstants.expenseCategories.first;
    final amountCtrl = TextEditingController();
    final paidCtrl = TextEditingController();
    final payeeCtrl = TextEditingController();
    final notesCtrl = TextEditingController();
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
                  title: const Text('Log Pillar 3 Factory Overhead'),
                  content: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 440),
                    child: SizedBox(
                      width: double.maxFinite,
                      child: SingleChildScrollView(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            DropdownButtonFormField<String>(
                              value: category,
                              decoration: const InputDecoration(labelText: 'Expense Category *'),
                              items: AppConstants.expenseCategories.map((c) => DropdownMenuItem(value: c, child: Text(c))).toList(),
                              onChanged: (val) {
                                if (val != null) setModalState(() => category = val);
                              },
                            ),
                            const SizedBox(height: 10),
                            TextField(
                              controller: amountCtrl,
                              keyboardType: TextInputType.number,
                              decoration: const InputDecoration(labelText: 'Incurred Amount (₹) *', prefixText: '₹ '),
                              onChanged: (v) {
                                if (paidCtrl.text.isEmpty) {
                                  paidCtrl.text = v;
                                }
                              },
                            ),
                            const SizedBox(height: 10),
                            TextField(
                              controller: paidCtrl,
                              keyboardType: TextInputType.number,
                              decoration: const InputDecoration(labelText: 'Actual Paid Amount (₹) *', prefixText: '₹ '),
                            ),
                            const SizedBox(height: 10),
                            DropdownButtonFormField<String>(
                              value: mode,
                              decoration: const InputDecoration(labelText: 'Payment Mode'),
                              items: const [
                                DropdownMenuItem(value: 'Cash', child: Text('Cash')),
                                DropdownMenuItem(value: 'UPI', child: Text('UPI / QR')),
                                DropdownMenuItem(value: 'BankTransfer', child: Text('Bank Transfer (EB portal/NEFT)')),
                                DropdownMenuItem(value: 'Cheque', child: Text('Cheque')),
                              ],
                              onChanged: (val) {
                                if (val != null) setModalState(() => mode = val);
                              },
                            ),
                            const SizedBox(height: 10),
                            TextField(controller: payeeCtrl, decoration: const InputDecoration(labelText: 'Payee / Vendor Name (Optional)')),
                            const SizedBox(height: 10),
                            TextField(controller: notesCtrl, decoration: const InputDecoration(labelText: 'Notes / Voucher Reference')),
                          ],
                        ),
                      ),
                    ),
                  ),
                  actions: [
                    TextButton(onPressed: () => Navigator.of(ctx).pop(), child: const Text('Cancel')),
                    ElevatedButton(
                      onPressed: () async {
                        final amt = double.tryParse(amountCtrl.text);
                        final paid = double.tryParse(paidCtrl.text) ?? amt ?? 0.0;
                        if (amt == null || amt <= 0) return;

                        await dialogRef.read(expenseNotifierProvider).recordExpense(
                              date: DateTime.now(),
                              category: category,
                              amount: amt,
                              paidAmount: paid,
                              paymentMode: mode,
                              payeeName: payeeCtrl.text.trim().isEmpty ? null : payeeCtrl.text.trim(),
                              notes: notesCtrl.text.trim().isEmpty ? null : notesCtrl.text.trim(),
                            );

                        if (ctx.mounted) Navigator.of(ctx).pop();
                      },
                      child: const Text('Save Overhead Expense'),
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
