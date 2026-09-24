import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/database/app_database.dart';
import '../../../core/widgets/signature_dialog.dart';
import '../providers/production_providers.dart';

class FloorLandscapeView extends ConsumerStatefulWidget {
  const FloorLandscapeView({super.key});

  @override
  ConsumerState<FloorLandscapeView> createState() => _FloorLandscapeViewState();
}

class _FloorLandscapeViewState extends ConsumerState<FloorLandscapeView> {
  @override
  Widget build(BuildContext context) {
    final ordersAsync = ref.watch(ordersStreamProvider('InProcess'));

    return Scaffold(
      backgroundColor: AppColors.floorDark,
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header Bar
            LayoutBuilder(
              builder: (context, constraints) {
                final isNarrow = constraints.maxWidth < 650;
                final headerInfo = Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(color: AppColors.floorAccent.withOpacity(0.2), shape: BoxShape.circle),
                      child: const Icon(Icons.precision_manufacturing_rounded, color: AppColors.floorAccent, size: 24),
                    ),
                    const SizedBox(width: 12),
                    const Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('FACTORY FLOOR CONTROL', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: Colors.white)),
                          Text('Live Drum Batching & Extraction Queue', style: TextStyle(color: AppColors.textSecondary, fontSize: 12)),
                        ],
                      ),
                    ),
                  ],
                );

                final signBtn = ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(backgroundColor: AppColors.surfaceLight),
                  onPressed: () async {
                    final sig = await SignatureDialog.show(
                      context,
                      title: 'Washing Master Batch Sign-off',
                      subtitle: 'S Pen sign-off for drum chemical balance & shade inspection',
                    );
                    if (sig != null && context.mounted) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Washing Master inspection sign-off logged!'), backgroundColor: AppColors.success),
                      );
                    }
                  },
                  icon: const Icon(Icons.draw_rounded, size: 18),
                  label: const Text('S Pen Floor Sign-off'),
                );

                if (isNarrow) {
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      headerInfo,
                      const SizedBox(height: 12),
                      signBtn,
                    ],
                  );
                }

                return Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(child: headerInfo),
                    const SizedBox(width: 16),
                    signBtn,
                  ],
                );
              },
            ),
            const SizedBox(height: 16),

            // Drum Machine Status Cards
            Expanded(
              child: ordersAsync.when(
                loading: () => const Center(child: CircularProgressIndicator()),
                error: (e, _) => Center(child: Text('Error: $e', style: const TextStyle(color: Colors.white))),
                data: (orders) {
                  if (orders.isEmpty) {
                    return const Center(
                      child: Text(
                        'All wash drums idle. No orders currently in process.\nCreate intake to load drums.',
                        textAlign: TextAlign.center,
                        style: TextStyle(color: AppColors.textMuted, fontSize: 15),
                      ),
                    );
                  }

                  return GridView.builder(
                    gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
                      maxCrossAxisExtent: 360,
                      mainAxisSpacing: 16,
                      crossAxisSpacing: 16,
                      childAspectRatio: 1.35,
                    ),
                    itemCount: orders.length,
                    itemBuilder: (context, index) {
                      final order = orders[index];
                      return _buildDrumBatchCard(order, index + 1);
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDrumBatchCard(WashingOrder order, int drumIndex) {
    final lotsAsync = ref.watch(lotsByOrderIdProvider(order.id));

    return Container(
      decoration: BoxDecoration(
        color: AppColors.floorCard,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.floorAccent.withOpacity(0.4), width: 1.5),
      ),
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(color: AppColors.primary, borderRadius: BorderRadius.circular(4)),
                    child: Text('DRUM #$drumIndex', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 11, color: Colors.white)),
                  ),
                  const SizedBox(width: 8),
                  Text(order.orderNumber, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13, color: Colors.white)),
                ],
              ),
              const Icon(Icons.sync_rounded, color: AppColors.floorAccent, size: 20),
            ],
          ),

          lotsAsync.when(
            loading: () => const LinearProgressIndicator(),
            error: (_, __) => const SizedBox.shrink(),
            data: (lots) {
              final lotNumbers = lots.map((l) => 'Lot ${l.lotNumber}').join(', ');
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('${order.totalPieces} Pieces (${order.garmentType})', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: Colors.white)),
                  const SizedBox(height: 2),
                  Text(lotNumbers, style: const TextStyle(color: AppColors.textSecondary, fontSize: 12)),
                  if (order.specialInstructions != null && order.specialInstructions!.isNotEmpty)
                    Padding(
                      padding: const EdgeInsets.only(top: 4),
                      child: Text(
                        'Note: ${order.specialInstructions}',
                        style: const TextStyle(color: AppColors.warning, fontSize: 11),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                ],
              );
            },
          ),

          // Touch-First Floor Action Button
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.success,
                padding: const EdgeInsets.symmetric(vertical: 10),
              ),
              onPressed: () async {
                await ref.read(productionNotifierProvider).updateOrderStatus(order.id, 'Completed');
                if (mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('Order ${order.orderNumber} wash & spin completed! Ready for finishing.'),
                      backgroundColor: AppColors.success,
                    ),
                  );
                }
              },
              icon: const Icon(Icons.done_all_rounded, size: 18, color: Colors.white),
              label: const Text('Mark Wash Cycle Completed', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
            ),
          ),
        ],
      ),
    );
  }
}
