import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'core/constants/app_constants.dart';
import 'core/responsive/fold_adaptive_scaffold.dart';
import 'core/theme/app_theme.dart';
import 'features/billing/presentation/invoices_view.dart';
import 'features/customers/presentation/customers_view.dart';
import 'features/expenses/presentation/expenses_view.dart';
import 'features/inventory/presentation/inventory_view.dart';
import 'features/khata/presentation/khata_hub_view.dart';
import 'features/payroll/presentation/payroll_view.dart';
import 'features/production/presentation/floor_landscape_view.dart';
import 'features/production/presentation/lot_intake_modal.dart';
import 'features/production/presentation/orders_view.dart';
import 'features/reports/presentation/financial_report_view.dart';
import 'features/settings/presentation/settings_view.dart';

import 'core/services/app_settings_service.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await AppSettingsService.init();
  runApp(
    const ProviderScope(
      child: DenimaxFoldErpApp(),
    ),
  );
}

class DenimaxFoldErpApp extends StatelessWidget {
  const DenimaxFoldErpApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: AppConstants.appName,
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: ThemeMode.system,
      home: const MainShell(),
    );
  }
}

class MainShell extends StatefulWidget {
  const MainShell({super.key});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int _selectedIndex = 0;

  final List<NavigationDestinationItem> _destinations = const [
    NavigationDestinationItem(
      icon: Icons.local_laundry_service_outlined,
      selectedIcon: Icons.local_laundry_service_rounded,
      label: 'Production & Lots',
    ),
    NavigationDestinationItem(
      icon: Icons.people_outline,
      selectedIcon: Icons.people_rounded,
      label: 'Customers 360',
    ),
    NavigationDestinationItem(
      icon: Icons.receipt_long_outlined,
      selectedIcon: Icons.receipt_long_rounded,
      label: 'Invoices & Print',
    ),
    NavigationDestinationItem(
      icon: Icons.account_balance_wallet_outlined,
      selectedIcon: Icons.account_balance_wallet_rounded,
      label: 'Khata Hub',
    ),
    NavigationDestinationItem(
      icon: Icons.science_outlined,
      selectedIcon: Icons.science_rounded,
      label: 'Chemicals & Stock',
    ),
    NavigationDestinationItem(
      icon: Icons.how_to_reg_outlined,
      selectedIcon: Icons.how_to_reg_rounded,
      label: 'Staff & Payroll',
    ),
    NavigationDestinationItem(
      icon: Icons.pie_chart_outline_rounded,
      selectedIcon: Icons.pie_chart_rounded,
      label: '3-Pillar Expenses',
    ),
    NavigationDestinationItem(
      icon: Icons.analytics_outlined,
      selectedIcon: Icons.analytics_rounded,
      label: 'True Profit & P&L',
    ),
    NavigationDestinationItem(
      icon: Icons.precision_manufacturing_outlined,
      selectedIcon: Icons.precision_manufacturing_rounded,
      label: 'Floor Landscape',
    ),
    NavigationDestinationItem(
      icon: Icons.settings_outlined,
      selectedIcon: Icons.settings_rounded,
      label: 'Settings & Backup',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return FoldAdaptiveScaffold(
      selectedIndex: _selectedIndex,
      onDestinationSelected: (index) => setState(() => _selectedIndex = index),
      destinations: _destinations,
      title: _getTitleForIndex(_selectedIndex),
      onNewOrderShortcut: () => LotIntakeModal.show(context),
      body: _buildCurrentView(_selectedIndex),
    );
  }

  String _getTitleForIndex(int index) {
    switch (index) {
      case 0:
        return 'Production & Lot Allocation Engine';
      case 1:
        return 'Customer 360 & Client Profiles';
      case 2:
        return 'Billing, Invoicing & Thermal Printing';
      case 3:
        return 'Dual-Sided Khata (Customer & Vendor)';
      case 4:
        return 'Raw Materials & Lot Chemical Consumption';
      case 5:
        return 'Daily Attendance & Multi-Modal Payroll';
      case 6:
        return 'Three-Pillar Expense System';
      case 7:
        return 'Monthly Financial Reporting & True Profit Engine';
      case 8:
        return 'Factory Floor Landscape Drum Monitor';
      case 9:
        return 'Settings, Knox Biometrics & Backups';
      default:
        return AppConstants.appName;
    }
  }

  Widget _buildCurrentView(int index) {
    switch (index) {
      case 0:
        return const OrdersView();
      case 1:
        return const CustomersView();
      case 2:
        return const InvoicesView();
      case 3:
        return const KhataHubView();
      case 4:
        return const InventoryView();
      case 5:
        return const PayrollView();
      case 6:
        return const ExpensesView();
      case 7:
        return const FinancialReportView();
      case 8:
        return const FloorLandscapeView();
      case 9:
        return const SettingsView();
      default:
        return const OrdersView();
    }
  }
}
