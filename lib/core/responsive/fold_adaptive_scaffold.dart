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
        appBar: AppBar(
          title: Text(_getCoverTitle(widget.title), overflow: TextOverflow.ellipsis, maxLines: 1),
          actions: widget.actions,
        ),
        drawer: _buildMobileDrawer(context),
        body: widget.body,
        floatingActionButton: widget.floatingActionButton,
        bottomNavigationBar: NavigationBar(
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
              selectedIcon: Icon(Icons.local_laundry_service_rounded, color: AppColors.primaryLight),
              label: 'Lots',
            ),
            NavigationDestination(
              icon: Icon(Icons.receipt_long_outlined),
              selectedIcon: Icon(Icons.receipt_long_rounded, color: AppColors.primaryLight),
              label: 'Invoices',
            ),
            NavigationDestination(
              icon: Icon(Icons.account_balance_wallet_outlined),
              selectedIcon: Icon(Icons.account_balance_wallet_rounded, color: AppColors.primaryLight),
              label: 'Khata',
            ),
            NavigationDestination(
              icon: Icon(Icons.analytics_outlined),
              selectedIcon: Icon(Icons.analytics_rounded, color: AppColors.primaryLight),
              label: 'P&L',
            ),
            NavigationDestination(
              icon: Icon(Icons.menu_rounded),
              selectedIcon: Icon(Icons.menu_open_rounded, color: AppColors.primaryLight),
              label: 'Menu',
            ),
          ],
        ),
      );
    }

    // 2. Inner Main Display (~7.6") or DeX Mode (Dual-Pane Master-Detail)
    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: AppColors.primary,
                borderRadius: BorderRadius.circular(6),
              ),
              child: const Text(
                'DENIMAX FOLD',
                style: TextStyle(fontSize: 13, fontWeight: FontWeight.bold, letterSpacing: 1),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                widget.title,
                overflow: TextOverflow.ellipsis,
                maxLines: 1,
              ),
            ),
            const SizedBox(width: 8),
            if (metrics.isDeX)
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                decoration: BoxDecoration(
                  color: AppColors.surfaceHighlight,
                  borderRadius: BorderRadius.circular(4),
                ),
                child: const Text('DeX Mode', style: TextStyle(fontSize: 10, color: AppColors.textSecondary)),
              )
            else if (metrics.isLandscapeFloor)
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                decoration: BoxDecoration(
                  color: AppColors.floorAccent.withValues(alpha: 0.2),
                  borderRadius: BorderRadius.circular(4),
                ),
                child: const Text('Floor Landscape', style: TextStyle(fontSize: 10, color: AppColors.floorAccent)),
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
                  _shortcutTag('Ctrl+N', 'New'),
                  const SizedBox(width: 6),
                  _shortcutTag('Ctrl+P', 'Print'),
                  const SizedBox(width: 6),
                  _shortcutTag('Ctrl+F', 'Find'),
                ],
              ),
            ),
        ],
      ),
      body: Row(
        children: [
          // Navigation Rail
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
                      destinations: widget.destinations.map((d) {
                        return NavigationRailDestination(
                          icon: Icon(d.icon),
                          selectedIcon: Icon(d.selectedIcon, color: AppColors.primaryLight),
                          label: Text(d.label, style: const TextStyle(fontSize: 11)),
                        );
                      }).toList(),
                    ),
                  ),
                ),
              );
            },
          ),
          const VerticalDivider(width: 1, thickness: 1, color: AppColors.border),

          // Master Pane (Left 30% / min 320 DP if provided)
          if (widget.masterPane != null) ...[
            SizedBox(
              width: 320,
              child: widget.masterPane!,
            ),
            const VerticalDivider(width: 1, thickness: 1, color: AppColors.border),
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
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 3),
      decoration: BoxDecoration(
        color: AppColors.surfaceLight,
        borderRadius: BorderRadius.circular(4),
        border: Border.all(color: AppColors.border),
      ),
      child: Text(
        '$shortcut: $action',
        style: const TextStyle(fontSize: 10, color: AppColors.textSecondary, fontFamily: 'monospace'),
      ),
    );
  }

  Widget _buildMobileDrawer(BuildContext context) {
    return Drawer(
      backgroundColor: AppColors.surface,
      child: SafeArea(
        child: Column(
          children: [
            // Drawer Header
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: const BoxDecoration(
                color: AppColors.surfaceLight,
                border: Border(bottom: BorderSide(color: AppColors.border)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(
                          color: AppColors.primary,
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: const Text(
                          'DENIMAX FOLD',
                          style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, letterSpacing: 1, color: Colors.white),
                        ),
                      ),
                      const Spacer(),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                        decoration: BoxDecoration(
                          color: AppColors.success.withValues(alpha: 0.2),
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: const Text('Offline Ready', style: TextStyle(fontSize: 10, color: AppColors.success, fontWeight: FontWeight.bold)),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    'Denim Washing & Garment ERP',
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14, color: AppColors.textPrimary),
                  ),
                  const Text(
                    'Samsung Z Fold • Knox Protected',
                    style: TextStyle(fontSize: 11, color: AppColors.textMuted),
                  ),
                ],
              ),
            ),

            // Modules List
            Expanded(
              child: ListView(
                padding: const EdgeInsets.symmetric(vertical: 8),
                children: [
                  _drawerSectionHeader('OPERATIONS'),
                  _drawerTile(context, 0, 'Production & Lots', Icons.local_laundry_service_outlined, Icons.local_laundry_service_rounded),
                  _drawerTile(context, 1, 'Customers 360', Icons.people_outline_rounded, Icons.people_rounded),
                  _drawerTile(context, 8, 'Floor Landscape (Drum)', Icons.precision_manufacturing_outlined, Icons.precision_manufacturing_rounded),

                  const Divider(height: 16, color: AppColors.border),
                  _drawerSectionHeader('FINANCE & KHATA'),
                  _drawerTile(context, 2, 'Invoices & Print', Icons.receipt_long_outlined, Icons.receipt_long_rounded),
                  _drawerTile(context, 3, 'Khata Hub (Dual Ledgers)', Icons.account_balance_wallet_outlined, Icons.account_balance_wallet_rounded),
                  _drawerTile(context, 6, '3-Pillar Expenses', Icons.pie_chart_outline_rounded, Icons.pie_chart_rounded),
                  _drawerTile(context, 7, 'True Profit & P&L', Icons.analytics_outlined, Icons.analytics_rounded),

                  const Divider(height: 16, color: AppColors.border),
                  _drawerSectionHeader('FACTORY RESOURCES'),
                  _drawerTile(context, 4, 'Chemicals & Stock', Icons.science_outlined, Icons.science_rounded),
                  _drawerTile(context, 5, 'Staff & Payroll', Icons.how_to_reg_outlined, Icons.how_to_reg_rounded),

                  const Divider(height: 16, color: AppColors.border),
                  _drawerSectionHeader('SYSTEM'),
                  _drawerTile(context, 9, 'Settings & Backup', Icons.settings_outlined, Icons.settings_rounded),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _drawerSectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      child: Text(
        title,
        style: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: AppColors.textMuted, letterSpacing: 1),
      ),
    );
  }

  Widget _drawerTile(BuildContext context, int index, String label, IconData icon, IconData selectedIcon) {
    final isSelected = widget.selectedIndex == index;
    return ListTile(
      dense: true,
      visualDensity: const VisualDensity(vertical: -1),
      leading: Icon(
        isSelected ? selectedIcon : icon,
        color: isSelected ? AppColors.primaryLight : AppColors.textSecondary,
        size: 20,
      ),
      title: Text(
        label,
        style: TextStyle(
          fontSize: 13,
          fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
          color: isSelected ? AppColors.primaryLight : AppColors.textPrimary,
        ),
      ),
      selected: isSelected,
      selectedTileColor: AppColors.primary.withValues(alpha: 0.15),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      contentPadding: const EdgeInsets.symmetric(horizontal: 16),
      onTap: () {
        Navigator.of(context).pop();
        widget.onDestinationSelected(index);
      },
    );
  }
}
