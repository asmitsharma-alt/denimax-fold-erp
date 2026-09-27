import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import '../../../core/constants/app_colors.dart';
import '../../khata/providers/vendor_providers.dart';
import '../providers/inventory_providers.dart';

class InventoryView extends ConsumerStatefulWidget {
  const InventoryView({super.key});

  @override
  ConsumerState<InventoryView> createState() => _InventoryViewState();
}

class _InventoryViewState extends ConsumerState<InventoryView> with SingleTickerProviderStateMixin {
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

  int _tabIndex = 0;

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
                color: isSelected ? AppColors.pillarMaterials : AppColors.textSecondary,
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
                _buildSegmentButton(0, 'Chemical Stock', Icons.science_rounded),
                _buildSegmentButton(1, 'Consumption Log', Icons.history_rounded),
              ],
            ),
          ),
          Expanded(
            child: _tabIndex == 0
                ? _buildMaterialsStockTab()
                : _buildConsumptionLogTab(),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: AppColors.pillarMaterials,
        onPressed: () {
          if (_tabIndex == 0) {
            _showPurchaseModal(context);
          } else {
            _showConsumptionModal(context);
          }
        },
        icon: const Icon(Icons.add_shopping_cart_rounded, color: Colors.white),
        label: Text(
          _tabController.index == 0 ? 'Record Purchase Order' : 'Log Chemical Consumption',
          style: const TextStyle(color: Colors.white),
        ),
      ),
    );
  }

  Widget _buildMaterialsStockTab() {
    final materialsAsync = ref.watch(rawMaterialsStreamProvider);

    return materialsAsync.when(
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (e, _) => Center(child: Text('Error: $e')),
      data: (materials) {
        return ListView.separated(
          padding: const EdgeInsets.all(16),
          itemCount: materials.length,
          separatorBuilder: (_, __) => const SizedBox(height: 8),
          itemBuilder: (context, index) {
            final mat = materials[index];
            final isLowStock = mat.currentStock <= mat.reorderLevel;

            return Card(
              child: ListTile(
                leading: CircleAvatar(
                  backgroundColor: isLowStock ? AppColors.error.withOpacity(0.2) : AppColors.pillarMaterials.withOpacity(0.2),
                  child: Icon(
                    Icons.opacity_rounded,
                    color: isLowStock ? AppColors.error : AppColors.pillarMaterials,
                  ),
                ),
                title: Row(
                  children: [
                    Text(mat.materialName, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                    const SizedBox(width: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                      decoration: BoxDecoration(color: AppColors.surfaceLight, borderRadius: BorderRadius.circular(4)),
                      child: Text(mat.materialCode, style: const TextStyle(fontSize: 10, fontFamily: 'monospace')),
                    ),
                  ],
                ),
                subtitle: Text('Unit: ${mat.unitOfMeasure} • Reorder Threshold: ${mat.reorderLevel.toInt()} ${mat.unitOfMeasure}'),
                trailing: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      '${mat.currentStock.toStringAsFixed(1)} ${mat.unitOfMeasure}',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: isLowStock ? AppColors.error : AppColors.textPrimary,
                      ),
                    ),
                    if (isLowStock)
                      Text(
                        'LOW STOCK ALERT',
                        style: TextStyle(color: AppColors.error, fontSize: 10, fontWeight: FontWeight.bold),
                      )
                    else
                      Text('In Stock', style: TextStyle(color: AppColors.success, fontSize: 10)),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }

  Widget _buildConsumptionLogTab() {
    final consumptionAsync = ref.watch(consumptionLogStreamProvider);
    final materialsAsync = ref.watch(rawMaterialsStreamProvider);

    return consumptionAsync.when(
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (e, _) => Center(child: Text('Error: $e')),
      data: (logs) {
        if (logs.isEmpty) {
          return Center(
            child: Text(
              'No chemical consumption logged yet.\nLog consumed chemicals to match expense directly to washed lots!',
              textAlign: TextAlign.center,
              style: TextStyle(color: AppColors.textMuted),
            ),
          );
        }

        final materialMap = {for (var m in (materialsAsync.value ?? [])) m.id: m};

        return ListView.separated(
          padding: const EdgeInsets.all(16),
          itemCount: logs.length,
          separatorBuilder: (_, __) => const SizedBox(height: 8),
          itemBuilder: (context, index) {
            final log = logs[index];
            final mat = materialMap[log.materialId];

            return Card(
              child: ListTile(
                leading: CircleAvatar(
                  backgroundColor: AppColors.surfaceLight,
                  child: Icon(Icons.water_drop_rounded, color: AppColors.pillarMaterials),
                ),
                title: Text(mat?.materialName ?? 'Raw Material', style: const TextStyle(fontWeight: FontWeight.bold)),
                subtitle: Text(
                  '${dateFormat.format(DateTime.fromMillisecondsSinceEpoch(log.consumptionDate))}\n${log.lotId != null ? "Matched to Lot #${log.lotId}" : "General Wash Batch"}',
                  style: TextStyle(fontSize: 11, color: AppColors.textMuted),
                ),
                trailing: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      '${log.quantityUsed} ${mat?.unitOfMeasure ?? "units"}',
                      style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                    ),
                    Text(
                      'Cost: ${currencyFormat.format(log.calculatedCost)}',
                      style: TextStyle(fontSize: 11, color: AppColors.pillarMaterials, fontWeight: FontWeight.w600),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }

  void _showPurchaseModal(BuildContext context) {
    final vendorsAsync = ref.read(vendorsStreamProvider);
    final materialsAsync = ref.read(rawMaterialsStreamProvider);
    final vendors = vendorsAsync.value ?? [];
    final materials = materialsAsync.value ?? [];

    if (vendors.isEmpty || materials.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Please create at least 1 vendor and 1 raw material first!'), backgroundColor: AppColors.warning),
      );
      return;
    }

    String selectedVendorId = vendors.first.id;
    String selectedMaterialId = materials.first.id;
    final qtyCtrl = TextEditingController();
    final rateCtrl = TextEditingController();
    final paidCtrl = TextEditingController(text: '0');

    showDialog(
      context: context,
      builder: (ctx) {
        return Consumer(
          builder: (dialogCtx, dialogRef, _) {
            return StatefulBuilder(
              builder: (context, setModalState) {
                final q = double.tryParse(qtyCtrl.text) ?? 0.0;
                final r = double.tryParse(rateCtrl.text) ?? 0.0;
                final total = q * r;

                return AlertDialog(
                  backgroundColor: AppColors.surface,
                  title: const Text('Record Raw Material Purchase'),
                  content: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 440),
                    child: SizedBox(
                      width: double.maxFinite,
                      child: SingleChildScrollView(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                          DropdownButtonFormField<String>(
                            value: selectedVendorId,
                            decoration: const InputDecoration(labelText: 'Chemical Vendor *'),
                            items: vendors.map((v) => DropdownMenuItem(value: v.id, child: Text(v.vendorName))).toList(),
                            onChanged: (val) {
                              if (val != null) setModalState(() => selectedVendorId = val);
                            },
                          ),
                          const SizedBox(height: 10),
                          DropdownButtonFormField<String>(
                            value: selectedMaterialId,
                            decoration: const InputDecoration(labelText: 'Material / Chemical *'),
                            items: materials.map((m) => DropdownMenuItem(value: m.id, child: Text('${m.materialName} (${m.unitOfMeasure})'))).toList(),
                            onChanged: (val) {
                              if (val != null) setModalState(() => selectedMaterialId = val);
                            },
                          ),
                          const SizedBox(height: 10),
                          Row(
                            children: [
                              Expanded(
                                child: TextField(
                                  controller: qtyCtrl,
                                  keyboardType: TextInputType.number,
                                  decoration: const InputDecoration(labelText: 'Quantity *'),
                                  onChanged: (_) => setModalState(() {}),
                                ),
                              ),
                              const SizedBox(width: 10),
                              Expanded(
                                child: TextField(
                                  controller: rateCtrl,
                                  keyboardType: TextInputType.number,
                                  decoration: const InputDecoration(labelText: 'Rate / Unit (₹) *'),
                                  onChanged: (_) => setModalState(() {}),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 10),
                          Container(
                            padding: const EdgeInsets.all(10),
                            decoration: BoxDecoration(color: AppColors.surfaceLight, borderRadius: BorderRadius.circular(6)),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                const Text('Total Bill Amount:'),
                                Text(currencyFormat.format(total), style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15, color: AppColors.primaryLight)),
                              ],
                            ),
                          ),
                          const SizedBox(height: 10),
                          TextField(
                            controller: paidCtrl,
                            keyboardType: TextInputType.number,
                            decoration: const InputDecoration(labelText: 'Amount Paid Immediately (₹)'),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                actions: [
                    TextButton(onPressed: () => Navigator.of(ctx).pop(), child: const Text('Cancel')),
                    ElevatedButton(
                      onPressed: () async {
                        if (total <= 0) return;
                        final paid = double.tryParse(paidCtrl.text) ?? 0.0;

                        await dialogRef.read(inventoryNotifierProvider).recordPurchase(
                              vendorId: selectedVendorId,
                              totalAmount: total,
                              paidAmount: paid,
                              items: [
                                {
                                  'materialId': selectedMaterialId,
                                  'quantity': q,
                                  'rate': r,
                                  'totalCost': total,
                                }
                              ],
                            );

                        if (ctx.mounted) Navigator.of(ctx).pop();
                      },
                      child: const Text('Confirm Purchase & Increment Stock'),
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

  void _showConsumptionModal(BuildContext context) {
    final materialsAsync = ref.read(rawMaterialsStreamProvider);
    final materials = materialsAsync.value ?? [];

    if (materials.isEmpty) return;

    String selectedMaterialId = materials.first.id;
    final qtyCtrl = TextEditingController();
    final costCtrl = TextEditingController();

    showDialog(
      context: context,
      builder: (ctx) {
        return Consumer(
          builder: (dialogCtx, dialogRef, _) {
            return StatefulBuilder(
              builder: (context, setModalState) {
                return AlertDialog(
                  backgroundColor: AppColors.surface,
                  title: const Text('Log Chemical Consumption'),
                  content: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 400),
                    child: SizedBox(
                      width: double.maxFinite,
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          DropdownButtonFormField<String>(
                            value: selectedMaterialId,
                            decoration: const InputDecoration(labelText: 'Chemical / Material *'),
                            items: materials.map((m) => DropdownMenuItem(value: m.id, child: Text('${m.materialName} (Stock: ${m.currentStock} ${m.unitOfMeasure})'))).toList(),
                            onChanged: (val) {
                              if (val != null) setModalState(() => selectedMaterialId = val);
                            },
                          ),
                          const SizedBox(height: 10),
                          TextField(
                            controller: qtyCtrl,
                            keyboardType: TextInputType.number,
                            decoration: const InputDecoration(labelText: 'Quantity Consumed *'),
                          ),
                          const SizedBox(height: 10),
                          TextField(
                            controller: costCtrl,
                            keyboardType: TextInputType.number,
                            decoration: const InputDecoration(labelText: 'Calculated Consumed Cost (₹) *', hintText: 'Directly expensed to washed lot'),
                          ),
                        ],
                      ),
                    ),
                  ),
                  actions: [
                    TextButton(onPressed: () => Navigator.of(ctx).pop(), child: const Text('Cancel')),
                    ElevatedButton(
                      onPressed: () async {
                        final qty = double.tryParse(qtyCtrl.text);
                        final cost = double.tryParse(costCtrl.text);
                        if (qty == null || qty <= 0 || cost == null || cost < 0) return;

                        await dialogRef.read(inventoryNotifierProvider).logConsumption(
                              materialId: selectedMaterialId,
                              quantityUsed: qty,
                              calculatedCost: cost,
                            );

                        if (ctx.mounted) Navigator.of(ctx).pop();
                      },
                      child: const Text('Log Consumption & Decrement Stock'),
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
