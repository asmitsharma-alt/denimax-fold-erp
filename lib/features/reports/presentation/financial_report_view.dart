import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:fl_chart/fl_chart.dart';
import '../../../core/constants/app_colors.dart';
import '../providers/reporting_providers.dart';

class FinancialReportView extends ConsumerStatefulWidget {
  const FinancialReportView({super.key});

  @override
  ConsumerState<FinancialReportView> createState() => _FinancialReportViewState();
}

class _FinancialReportViewState extends ConsumerState<FinancialReportView> {
  String _monthYear = DateFormat('MM-yyyy').format(DateTime.now());
  final currencyFormat = NumberFormat.currency(locale: 'en_IN', symbol: '₹ ', decimalDigits: 2);

  @override
  Widget build(BuildContext context) {
    final reportAsync = ref.watch(monthlyFinancialReportProvider(_monthYear));

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            LayoutBuilder(
              builder: (context, constraints) {
                final isMobile = constraints.maxWidth < 600;
                return Row(
                  children: [
                    const Icon(Icons.analytics_rounded, color: AppColors.primaryLight, size: 20),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        'Period: $_monthYear',
                        style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    ElevatedButton.icon(
                      onPressed: () => _pickMonth(context),
                      icon: const Icon(Icons.calendar_month, size: 16),
                      label: Text(isMobile ? 'Change' : 'Change Month'),
                      style: ElevatedButton.styleFrom(
                        padding: EdgeInsets.symmetric(horizontal: isMobile ? 12 : 16, vertical: 8),
                        minimumSize: const Size(36, 36),
                      ),
                    ),
                  ],
                );
              },
            ),
            const SizedBox(height: 16),

            reportAsync.when(
              loading: () => const Center(child: Padding(padding: EdgeInsets.all(48), child: CircularProgressIndicator())),
              error: (err, _) => Center(child: Text('Error computing report: $err')),
              data: (report) {
                return LayoutBuilder(
                  builder: (context, constraints) {
                    final isMobile = constraints.maxWidth < 680;

                    final revenueVsExpensesCard = Card(
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text('Monthly Accrual Performance (₹)', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                            const SizedBox(height: 4),
                            const Text('Billed Services vs Operating Cost (Staff + Consumed Chemicals + Overhead)', style: TextStyle(fontSize: 11, color: AppColors.textMuted)),
                            const SizedBox(height: 24),
                            SizedBox(
                              height: 220,
                              child: BarChart(
                                BarChartData(
                                  alignment: BarChartAlignment.spaceAround,
                                  maxY: (report.recognizedRevenue > report.totalOperatingExpenses ? report.recognizedRevenue : report.totalOperatingExpenses) * 1.25 + 1000,
                                  barTouchData: BarTouchData(enabled: true),
                                  titlesData: FlTitlesData(
                                    show: true,
                                    bottomTitles: AxisTitles(
                                      sideTitles: SideTitles(
                                        showTitles: true,
                                        getTitlesWidget: (val, meta) {
                                          switch (val.toInt()) {
                                            case 0:
                                              return const Padding(padding: EdgeInsets.only(top: 8), child: Text('Revenue', style: TextStyle(fontSize: 12)));
                                            case 1:
                                              return const Padding(padding: EdgeInsets.only(top: 8), child: Text('Expenses', style: TextStyle(fontSize: 12)));
                                            case 2:
                                              return const Padding(padding: EdgeInsets.only(top: 8), child: Text('Net Profit', style: TextStyle(fontSize: 12)));
                                            default:
                                              return const SizedBox.shrink();
                                          }
                                        },
                                      ),
                                    ),
                                    leftTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                                    topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                                    rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                                  ),
                                  gridData: const FlGridData(show: false),
                                  borderData: FlBorderData(show: false),
                                  barGroups: [
                                    BarChartGroupData(
                                      x: 0,
                                      barRods: [
                                        BarChartRodData(
                                          toY: report.recognizedRevenue,
                                          color: AppColors.primaryLight,
                                          width: isMobile ? 24 : 32,
                                          borderRadius: const BorderRadius.vertical(top: Radius.circular(6)),
                                        ),
                                      ],
                                    ),
                                    BarChartGroupData(
                                      x: 1,
                                      barRods: [
                                        BarChartRodData(
                                          toY: report.totalOperatingExpenses,
                                          color: AppColors.error,
                                          width: isMobile ? 24 : 32,
                                          borderRadius: const BorderRadius.vertical(top: Radius.circular(6)),
                                        ),
                                      ],
                                    ),
                                    BarChartGroupData(
                                      x: 2,
                                      barRods: [
                                        BarChartRodData(
                                          toY: report.netOperatingProfit.clamp(0.0, double.infinity),
                                          color: report.netOperatingProfit >= 0 ? AppColors.success : AppColors.error,
                                          width: isMobile ? 24 : 32,
                                          borderRadius: const BorderRadius.vertical(top: Radius.circular(6)),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    );

                    final pillarShareCard = Card(
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text('Three-Pillar Expense Share', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                            const SizedBox(height: 16),
                            _buildPillarBreakdownRow('Pillar 1: Accrued Staff Wages', report.staffCostsAccrued, AppColors.pillarStaff, report.totalOperatingExpenses),
                            const SizedBox(height: 12),
                            _buildPillarBreakdownRow('Pillar 2: Chemicals Consumed', report.rawMaterialsConsumedCost, AppColors.pillarMaterials, report.totalOperatingExpenses),
                            const SizedBox(height: 12),
                            _buildPillarBreakdownRow('Pillar 3: Miscellaneous Overhead', report.miscellaneousOverheadCost, AppColors.pillarOverhead, report.totalOperatingExpenses),
                            const Divider(height: 24),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                const Text('Total Operating Cost:', style: TextStyle(fontWeight: FontWeight.bold)),
                                Text(currencyFormat.format(report.totalOperatingExpenses), style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
                              ],
                            ),
                          ],
                        ),
                      ),
                    );

                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Top 4 High-Level Metric Cards
                        _buildMetricCards(report, isMobile),
                        const SizedBox(height: 20),

                        // Analytical Charts
                        if (isMobile) ...[
                          revenueVsExpensesCard,
                          const SizedBox(height: 16),
                          pillarShareCard,
                        ] else ...[
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Expanded(flex: 3, child: revenueVsExpensesCard),
                              const SizedBox(width: 16),
                              Expanded(flex: 2, child: pillarShareCard),
                            ],
                          ),
                        ],
                      ],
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

  Widget _buildMetricCards(MonthlyFinancialReport report, bool isMobile) {
    final card1 = _buildMetricCard(
      'RECOGNIZED REVENUE',
      currencyFormat.format(report.recognizedRevenue),
      '${report.invoiceCount} invoices billed',
      AppColors.primaryLight,
      Icons.trending_up_rounded,
    );
    final card2 = _buildMetricCard(
      'OPERATING EXPENSES',
      currencyFormat.format(report.totalOperatingExpenses),
      '3 segregated pillars',
      AppColors.error,
      Icons.trending_down_rounded,
    );
    final card3 = _buildMetricCard(
      'OPERATING PROFIT',
      currencyFormat.format(report.netOperatingProfit),
      'Accrual True Profit',
      report.netOperatingProfit >= 0 ? AppColors.success : AppColors.error,
      Icons.account_balance_wallet_rounded,
      isHighlighted: true,
    );
    final card4 = _buildMetricCard(
      'NET CASH FLOW',
      currencyFormat.format(report.netCashFlow),
      'In: ${currencyFormat.format(report.cashCollected)} | Out: ${currencyFormat.format(report.cashDisbursed)}',
      report.netCashFlow >= 0 ? AppColors.secondary : AppColors.warning,
      Icons.swap_horiz_rounded,
    );

    if (isMobile) {
      return Column(
        children: [
          Row(
            children: [
              Expanded(child: card1),
              const SizedBox(width: 10),
              Expanded(child: card2),
            ],
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              Expanded(child: card3),
              const SizedBox(width: 10),
              Expanded(child: card4),
            ],
          ),
        ],
      );
    }

    return Row(
      children: [
        Expanded(child: card1),
        const SizedBox(width: 12),
        Expanded(child: card2),
        const SizedBox(width: 12),
        Expanded(child: card3),
        const SizedBox(width: 12),
        Expanded(child: card4),
      ],
    );
  }

  Widget _buildMetricCard(String title, String value, String subtitle, Color color, IconData icon, {bool isHighlighted = false}) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
      decoration: BoxDecoration(
        color: isHighlighted ? color.withValues(alpha: 0.12) : AppColors.surface,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: isHighlighted ? color : AppColors.border, width: isHighlighted ? 1.5 : 1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  title,
                  style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: color, letterSpacing: 0.3),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              const SizedBox(width: 4),
              Icon(icon, color: color, size: 16),
            ],
          ),
          const SizedBox(height: 8),
          FittedBox(
            fit: BoxFit.scaleDown,
            alignment: Alignment.centerLeft,
            child: Text(
              value,
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: isHighlighted ? color : AppColors.textPrimary),
            ),
          ),
          const SizedBox(height: 4),
          Text(
            subtitle,
            style: const TextStyle(fontSize: 10, color: AppColors.textMuted),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }

  Widget _buildPillarBreakdownRow(String label, double amount, Color color, double total) {
    final pct = total > 0 ? (amount / total) * 100 : 0.0;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                Container(width: 10, height: 10, decoration: BoxDecoration(color: color, shape: BoxShape.circle)),
                const SizedBox(width: 8),
                Text(label, style: const TextStyle(fontSize: 12)),
              ],
            ),
            Text(currencyFormat.format(amount), style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12)),
          ],
        ),
        const SizedBox(height: 4),
        LinearProgressIndicator(
          value: total > 0 ? (amount / total).clamp(0.0, 1.0) : 0.0,
          color: color,
          backgroundColor: AppColors.surfaceLight,
          minHeight: 6,
          borderRadius: BorderRadius.circular(3),
        ),
        const SizedBox(height: 2),
        Align(
          alignment: Alignment.centerRight,
          child: Text('${pct.toStringAsFixed(1)}%', style: const TextStyle(fontSize: 10, color: AppColors.textMuted)),
        ),
      ],
    );
  }

  Future<void> _pickMonth(BuildContext context) async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: now,
      firstDate: DateTime(2025),
      lastDate: DateTime(2030),
      helpText: 'Select Any Day in Target Month',
    );
    if (picked != null) {
      setState(() => _monthYear = DateFormat('MM-yyyy').format(picked));
    }
  }
}
