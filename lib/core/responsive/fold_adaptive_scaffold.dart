import 'package:flutter/material.dart';
import '../constants/app_colors.dart';
import 'dex_shortcuts.dart';
import 'fold_responsive_builder.dart';

class NavigationDestinationItem {
  final IconData icon;
  final IconData selectedIcon;
  final String label;

  const NavigationDestinationItem({
    required this.icon,
    required this.selectedIcon,
    required this.label,
  });
}

class FoldAdaptiveScaffold extends StatefulWidget {
  final int selectedIndex;
  final ValueChanged<int> onDestinationSelected;
  final List<NavigationDestinationItem> destinations;
  final Widget body;
  final Widget? masterPane; // Used in dual-pane mode (Left 30%)
  final String title;
  final List<Widget>? actions;
  final FloatingActionButton? floatingActionButton;
  final VoidCallback? onNewOrderShortcut;
  final VoidCallback? onPrintShortcut;
  final VoidCallback? onSearchShortcut;

  const FoldAdaptiveScaffold({
    super.key,
    required this.selectedIndex,
    required this.onDestinationSelected,
    required this.destinations,
    required this.body,
    this.masterPane,
    required this.title,
    this.actions,
    this.floatingActionButton,
    this.onNewOrderShortcut,
    this.onPrintShortcut,
    this.onSearchShortcut,
  });

  @override
  State<FoldAdaptiveScaffold> createState() => _FoldAdaptiveScaffoldState();
}

class _FoldAdaptiveScaffoldState extends State<FoldAdaptiveScaffold> {
  final GlobalKey<ScaffoldState> _coverScaffoldKey = GlobalKey<ScaffoldState>();

  @override
  Widget build(BuildContext context) {
    return FoldResponsiveBuilder(
      builder: (context, metrics) {
        final content = DeXKeyboardShortcuts(
          onNewOrder: widget.onNewOrderShortcut,
          onPrint: widget.onPrintShortcut,
          onSearch: widget.onSearchShortcut,
          child: _buildLayout(context, metrics),
        );

        return content;
      },
    );
  }

  String _getCoverTitle(String fullTitle) {
    if (fullTitle.contains('Khata')) return 'Dual-Sided Khata';
    if (fullTitle.contains('Production')) return 'Production & Lots';
    if (fullTitle.contains('Customer')) return 'Customer 360';
    if (fullTitle.contains('Invoicing') || fullTitle.contains('Billing')) return 'Invoices & Print';
    if (fullTitle.contains('Chemical') || fullTitle.contains('Raw Materials')) return 'Chemicals & Stock';
    if (fullTitle.contains('Payroll') || fullTitle.contains('Attendance')) return 'Staff & Payroll';
    if (fullTitle.contains('Expense')) return '3-Pillar Expenses';
    if (fullTitle.contains('Financial') || fullTitle.contains('Profit')) return 'True Profit & P&L';
    if (fullTitle.contains('Floor') || fullTitle.contains('Drum')) return 'Drum Floor Control';
    if (fullTitle.contains('Settings')) return 'Settings & Knox';
    return fullTitle;
  }

  Widget _buildLayout(BuildContext context, FoldDeviceMetrics metrics) {
    if (metrics.isCover) {
      // 1. Cover Display Mode (~6.3" screen, thumb reachability)
      // Map the 10 full destinations into 4 primary bottom navigation items + 1 'Menu' drawer trigger
      final primaryIndexMap = [0, 2, 3, 7]; // Production (0), Invoices (2), Khata (3), P&L (7)
      final bottomBarSelectedIndex = primaryIndexMap.indexOf(widget.selectedIndex);
      final navBarCurrentIndex = bottomBarSelectedIndex != -1 ? bottomBarSelectedIndex : 4;

      return Scaffold(
        key: _coverScaffoldKey,
        backgroundColor: AppColors.background,
        appBar: AppBar(
          backgroundColor: AppColors.background,
          title: Text(
            _getCoverTitle(widget.title),
            overflow: TextOverflow.ellipsis,
            maxLines: 1,
            style: const TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.w600,
              letterSpacing: -0.4,
              color: AppColors.textPrimary,
            ),
          ),
          actions: widget.actions,
          bottom: const PreferredSize(
            preferredSize: Size.fromHeight(0.75),
            child: Divider(height: 0.75, color: AppColors.divider),
          ),
        ),
        drawer: _buildMobileDrawer(context),
        body: widget.body,
        floatingActionButton: widget.floatingActionButton,
        bottomNavigationBar: Container(
          decoration: const BoxDecoration(
            color: AppColors.surface,
            border: Border(top: BorderSide(color: AppColors.divider, width: 0.75)),
          ),
          child: NavigationBar(
            height: 60,
            backgroundColor: Colors.transparent,
            selectedIndex: navBarCurrentIndex,
            onDestinationSelected: (idx) {
              if (idx < 4) {
                widget.onDestinationSelected(primaryIndexMap[idx]);
              } else {
                _coverScaffoldKey.currentState?.openDrawer();
              }
            },
            destinations: const [
              NavigationDestination(
                icon: Icon(Icons.local_laundry_service_outlined),
                selectedIcon: Icon(Icons.local_laundry_service_rounded),
                label: 'Lots',
              ),
              NavigationDestination(
                icon: Icon(Icons.receipt_long_outlined),
                selectedIcon: Icon(Icons.receipt_long_rounded),
                label: 'Invoices',
              ),
              NavigationDestination(
                icon: Icon(Icons.account_balance_wallet_outlined),
                selectedIcon: Icon(Icons.account_balance_wallet_rounded),
                label: 'Khata',
              ),
              NavigationDestination(
                icon: Icon(Icons.analytics_outlined),
                selectedIcon: Icon(Icons.analytics_rounded),
                label: 'P&L',
              ),
              NavigationDestination(
                icon: Icon(Icons.menu_rounded),
                selectedIcon: Icon(Icons.menu_open_rounded),
                label: 'Menu',
              ),
            ],
          ),
        ),
      );
    }

    // 2. Inner Main Display (~7.6") or DeX Mode (Dual-Pane Master-Detail)
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        bottom: const PreferredSize(
          preferredSize: Size.fromHeight(0.75),
          child: Divider(height: 0.75, color: AppColors.divider),
        ),
        title: Row(
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(
                color: AppColors.primary,
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Text(
                'DENIMAX',
                style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, letterSpacing: 1, color: Colors.white),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                widget.title,
                overflow: TextOverflow.ellipsis,
                maxLines: 1,
                style: const TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.w600,
                  letterSpacing: -0.4,
                  color: AppColors.textPrimary,
                ),
              ),
            ),
            const SizedBox(width: 8),
            if (metrics.isDeX)
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(
                  color: AppColors.surfaceLight,
                  borderRadius: BorderRadius.circular(6),
                  border: Border.all(color: AppColors.border, width: 0.5),
                ),
                child: const Text('DeX Mode', style: TextStyle(fontSize: 10, fontWeight: FontWeight.w600, color: AppColors.textSecondary)),
              )
            else if (metrics.isLandscapeFloor)
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(
                  color: AppColors.accent.withValues(alpha: 0.15),
                  borderRadius: BorderRadius.circular(6),
                  border: Border.all(color: AppColors.accent.withValues(alpha: 0.3), width: 0.5),
                ),
                child: const Text('Floor Landscape', style: TextStyle(fontSize: 10, fontWeight: FontWeight.w600, color: AppColors.accent)),
              ),
          ],
        ),
        actions: [
          if (widget.actions != null) ...widget.actions!,
          if (metrics.isDeX)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: Row(
                children: [
                  _shortcutTag('⌘N', 'New'),
                  const SizedBox(width: 6),
                  _shortcutTag('⌘P', 'Print'),
                  const SizedBox(width: 6),
                  _shortcutTag('⌘F', 'Find'),
                ],
              ),
            ),
        ],
      ),
      body: Row(
        children: [
          // iPadOS / macOS style Navigation Rail
          LayoutBuilder(
            builder: (context, constraints) {
              return SingleChildScrollView(
                child: ConstrainedBox(
                  constraints: BoxConstraints(minHeight: constraints.maxHeight),
                  child: IntrinsicHeight(
                    child: NavigationRail(
                      selectedIndex: widget.selectedIndex,
                      onDestinationSelected: widget.onDestinationSelected,
                      labelType: NavigationRailLabelType.all,
                      backgroundColor: AppColors.surface,
                      indicatorColor: AppColors.primary.withValues(alpha: 0.18),
                      destinations: widget.destinations.map((d) {
                        return NavigationRailDestination(
                          icon: Icon(d.icon, size: 20),
                          selectedIcon: Icon(d.selectedIcon, size: 20, color: AppColors.primary),
                          label: Text(d.label, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w500)),
                        );
                      }).toList(),
                    ),
                  ),
                ),
              );
            },
          ),
          const VerticalDivider(width: 0.75, thickness: 0.75, color: AppColors.divider),

          // Master Pane (Left 30% / min 320 DP if provided)
          if (widget.masterPane != null) ...[
            SizedBox(
              width: 320,
              child: widget.masterPane!,
            ),
            const VerticalDivider(width: 0.75, thickness: 0.75, color: AppColors.divider),
          ],

          // Workspace (Right 70%)
          Expanded(child: widget.body),
        ],
      ),
      floatingActionButton: widget.floatingActionButton,
    );
  }

  Widget _shortcutTag(String shortcut, String action) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 3),
      decoration: BoxDecoration(
        color: AppColors.surfaceLight,
        borderRadius: BorderRadius.circular(6),
        border: Border.all(color: AppColors.border, width: 0.5),
      ),
      child: Text(
        '$shortcut: $action',
        style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w500, color: AppColors.textSecondary),
      ),
    );
  }

  Widget _buildMobileDrawer(BuildContext context) {
    return Drawer(
      backgroundColor: AppColors.background,
      child: SafeArea(
        child: ListView(
          padding: const EdgeInsets.only(bottom: 24),
          children: [
            // Drawer Header Card (iOS Double-Bezel Inset)
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(18),
              margin: const EdgeInsets.fromLTRB(16, 12, 16, 10),
              decoration: BoxDecoration(
                color: AppColors.surface,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: AppColors.border, width: 0.75),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
                        decoration: BoxDecoration(
                          color: AppColors.primary,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: const Text(
                          'DENIMAX FOLD',
                          style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, letterSpacing: 0.8, color: Colors.white),
                        ),
                      ),
                      const Spacer(),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                        decoration: BoxDecoration(
                          color: AppColors.success.withValues(alpha: 0.15),
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: AppColors.success.withValues(alpha: 0.4), width: 0.5),
                        ),
                        child: const Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(Icons.check_circle_rounded, size: 11, color: AppColors.success),
                            SizedBox(width: 4),
                            Text('Offline Ready', style: TextStyle(fontSize: 10, color: AppColors.success, fontWeight: FontWeight.w600)),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    'Denim Washing & Garment ERP',
                    style: TextStyle(fontWeight: FontWeight.w600, fontSize: 14, color: AppColors.textPrimary, letterSpacing: -0.2),
                  ),
                  const SizedBox(height: 2),
                  const Text(
                    'Samsung Z Fold • Knox Protected',
                    style: TextStyle(fontSize: 11, color: AppColors.textSecondary),
                  ),
                ],
              ),
            ),

            // Inset Grouped Sections (iOS Settings Architecture)
            _buildGroupedSection(
              title: 'OPERATIONS',
              items: [
                _buildDrawerRow(context, index: 0, label: 'Production & Lots', icon: Icons.local_laundry_service_rounded, iconBgColor: AppColors.primary),
                _buildDrawerRow(context, index: 1, label: 'Customers 360', icon: Icons.people_rounded, iconBgColor: AppColors.secondary),
                _buildDrawerRow(context, index: 8, label: 'Floor Landscape (Drum)', icon: Icons.precision_manufacturing_rounded, iconBgColor: AppColors.accent, isLast: true),
              ],
            ),

            _buildGroupedSection(
              title: 'FINANCE & KHATA',
              items: [
                _buildDrawerRow(context, index: 2, label: 'Invoices & Print', icon: Icons.receipt_long_rounded, iconBgColor: AppColors.success),
                _buildDrawerRow(context, index: 3, label: 'Khata Hub (Dual Ledgers)', icon: Icons.account_balance_wallet_rounded, iconBgColor: AppColors.warning),
                _buildDrawerRow(context, index: 6, label: '3-Pillar Expenses', icon: Icons.pie_chart_rounded, iconBgColor: AppColors.pillarStaff),
                _buildDrawerRow(context, index: 7, label: 'True Profit & P&L', icon: Icons.analytics_rounded, iconBgColor: AppColors.success, isLast: true),
              ],
            ),

            _buildGroupedSection(
              title: 'FACTORY RESOURCES',
              items: [
                _buildDrawerRow(context, index: 4, label: 'Chemicals & Stock', icon: Icons.science_rounded, iconBgColor: AppColors.accent),
                _buildDrawerRow(context, index: 5, label: 'Staff & Payroll', icon: Icons.badge_rounded, iconBgColor: AppColors.pillarStaff, isLast: true),
              ],
            ),

            _buildGroupedSection(
              title: 'SYSTEM',
              items: [
                _buildDrawerRow(context, index: 9, label: 'Settings & Knox Backup', icon: Icons.settings_rounded, iconBgColor: AppColors.surfaceHighlight, isLast: true),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildGroupedSection({
    required String title,
    required List<Widget> items,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(28, 14, 16, 6),
          child: Text(
            title,
            style: const TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w600,
              color: AppColors.textMuted,
              letterSpacing: 0.5,
            ),
          ),
        ),
        Container(
          margin: const EdgeInsets.symmetric(horizontal: 16),
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: AppColors.border, width: 0.75),
          ),
          clipBehavior: Clip.antiAlias,
          child: Column(
            children: items,
          ),
        ),
      ],
    );
  }

  Widget _buildDrawerRow(
    BuildContext context, {
    required int index,
    required String label,
    required IconData icon,
    required Color iconBgColor,
    bool isLast = false,
  }) {
    final isSelected = widget.selectedIndex == index;
    return InkWell(
      onTap: () {
        Navigator.of(context).pop();
        widget.onDestinationSelected(index);
      },
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
            child: Row(
              children: [
                Container(
                  width: 30,
                  height: 30,
                  decoration: BoxDecoration(
                    color: iconBgColor,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Icon(icon, color: Colors.white, size: 17),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Text(
                    label,
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
                      letterSpacing: -0.2,
                      color: isSelected ? AppColors.primary : AppColors.textPrimary,
                    ),
                  ),
                ),
                if (isSelected)
                  const Icon(Icons.check_rounded, color: AppColors.primary, size: 18)
                else
                  const Icon(Icons.chevron_right_rounded, color: AppColors.textMuted, size: 18),
              ],
            ),
          ),
          if (!isLast)
            const Padding(
              padding: EdgeInsets.only(left: 58),
              child: Divider(height: 0.75, color: AppColors.divider),
            ),
        ],
      ),
    );
  }
}
