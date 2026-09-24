import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/database/app_database.dart';
import '../../customers/providers/customer_providers.dart';
import '../providers/production_providers.dart';

class LotIntakeModal extends ConsumerStatefulWidget {
  const LotIntakeModal({super.key});

  static Future<void> show(BuildContext context) {
    return showDialog(
      context: context,
      barrierDismissible: false,
      builder: (ctx) => const LotIntakeModal(),
    );
  }

  @override
  ConsumerState<LotIntakeModal> createState() => _LotIntakeModalState();
}

class _LotDraftState {
  final TextEditingController lotNumberCtrl;
  final TextEditingController piecesCtrl;
  final TextEditingController remarksCtrl;
  String preWashStatus;
  final Set<String> selectedProcessCodes;

  _LotDraftState({
    required String defaultLotNum,
    required String defaultPieces,
    required List<WashingProcess> processes,
    Set<String>? initialSelected,
  })  : lotNumberCtrl = TextEditingController(text: defaultLotNum),
        piecesCtrl = TextEditingController(text: defaultPieces),
        remarksCtrl = TextEditingController(),
        preWashStatus = AppConstants.defaultPreWashStatus,
        selectedProcessCodes = initialSelected ?? (processes.isNotEmpty ? {processes.first.processCode} : {});

  int get receivedPieces => int.tryParse(piecesCtrl.text) ?? 0;

  double calculateLotRate(List<WashingProcess> allProcesses) {
    double sum = 0.0;
    for (final p in allProcesses) {
      if (selectedProcessCodes.contains(p.processCode)) {
        sum += p.defaultRate;
      }
    }
    return sum;
  }

  double calculateEstimatedTotal(List<WashingProcess> allProcesses) {
    return receivedPieces * calculateLotRate(allProcesses);
  }

  void toggleProcess(String code) {
    if (selectedProcessCodes.contains(code)) {
      selectedProcessCodes.remove(code);
    } else {
      selectedProcessCodes.add(code);
    }
  }

  void selectAll(List<WashingProcess> allProcesses) {
    selectedProcessCodes.addAll(allProcesses.map((p) => p.processCode));
  }

  void clearAll() {
    selectedProcessCodes.clear();
  }

  void dispose() {
    lotNumberCtrl.dispose();
    piecesCtrl.dispose();
    remarksCtrl.dispose();
  }
}

class _LotIntakeModalState extends ConsumerState<LotIntakeModal> {
  String? _selectedCustomerId;
  String _garmentType = AppConstants.garmentTypes.first;
  final _specialInstructionsCtrl = TextEditingController();

  final List<_LotDraftState> _lots = [];
  bool _isSubmitting = false;
  String? _errorMessage;

  @override
  void dispose() {
    _specialInstructionsCtrl.dispose();
    for (final lot in _lots) {
      lot.dispose();
    }
    super.dispose();
  }

  void _addLot(List<WashingProcess> processes) {
    final nextNum = _lots.isEmpty ? '503' : '555';
    setState(() {
      _lots.add(
        _LotDraftState(
          defaultLotNum: nextNum,
          defaultPieces: '50',
          processes: processes,
        ),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    final customersAsync = ref.watch(customersStreamProvider);
    final processesAsync = ref.watch(washingProcessesStreamProvider);

    return processesAsync.when(
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (err, _) => AlertDialog(title: Text('Error loading processes: $err')),
      data: (processes) {
        if (_lots.isEmpty) {
          _lots.add(_LotDraftState(defaultLotNum: '503', defaultPieces: '50', processes: processes));
        }

        return customersAsync.when(
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (err, _) => AlertDialog(title: Text('Error loading customers: $err')),
          data: (customers) {
            _selectedCustomerId ??= customers.isNotEmpty ? customers.first.id : null;

            final screenWidth = MediaQuery.of(context).size.width;
            final screenHeight = MediaQuery.of(context).size.height;
            final isMobile = screenWidth < 650;

            return Dialog(
              backgroundColor: AppColors.surface,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
                side: const BorderSide(color: AppColors.border, width: 0.75),
              ),
              clipBehavior: Clip.antiAlias,
              insetPadding: isMobile
                  ? const EdgeInsets.symmetric(horizontal: 10, vertical: 16)
                  : const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
              child: Container(
                width: isMobile ? double.infinity : 860,
                constraints: BoxConstraints(maxHeight: isMobile ? screenHeight * 0.92 : 740),
                child: Column(
                    children: [
                      // Header
                      Container(
                        padding: EdgeInsets.symmetric(horizontal: isMobile ? 14 : 20, vertical: 14),
                        decoration: const BoxDecoration(
                          color: AppColors.surfaceLight,
                          border: Border(bottom: BorderSide(color: AppColors.border, width: 0.75)),
                        ),
                        child: Row(
                          children: [
                            Container(
                              width: 32,
                              height: 32,
                              decoration: BoxDecoration(
                                color: AppColors.primary,
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: const Icon(Icons.add_task_rounded, color: Colors.white, size: 18),
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: Text(
                                isMobile ? 'New Intake & Wash Matrix' : 'New Lot-Based Intake & 8-Wash Allocation Matrix',
                                style: const TextStyle(color: AppColors.textPrimary, fontSize: 16, fontWeight: FontWeight.w600, letterSpacing: -0.3),
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                            IconButton(
                              icon: const Icon(Icons.close_rounded, color: AppColors.textSecondary, size: 20),
                              onPressed: () => Navigator.of(context).pop(),
                              padding: EdgeInsets.zero,
                              constraints: const BoxConstraints(minWidth: 32, minHeight: 32),
                            ),
                          ],
                        ),
                      ),

                    // Body
                    Expanded(
                      child: SingleChildScrollView(
                        padding: EdgeInsets.all(isMobile ? 14 : 20),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Order General Details
                            if (isMobile) ...[
                              DropdownButtonFormField<String>(
                                initialValue: _selectedCustomerId,
                                decoration: const InputDecoration(labelText: 'Customer / Client Firm *'),
                                items: customers.map((c) {
                                  final label = '${c.customerName} ${c.companyName != null ? "(${c.companyName})" : ""}';
                                  return DropdownMenuItem(value: c.id, child: Text(label, overflow: TextOverflow.ellipsis));
                                }).toList(),
                                onChanged: (val) => setState(() => _selectedCustomerId = val),
                              ),
                              const SizedBox(height: 10),
                              DropdownButtonFormField<String>(
                                initialValue: _garmentType,
                                decoration: const InputDecoration(labelText: 'Garment Type *'),
                                items: AppConstants.garmentTypes.map((g) {
                                  return DropdownMenuItem(value: g, child: Text(g));
                                }).toList(),
                                onChanged: (val) {
                                  if (val != null) setState(() => _garmentType = val);
                                },
                              ),
                            ] else ...[
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  // Customer
                                  Expanded(
                                    flex: 2,
                                    child: DropdownButtonFormField<String>(
                                      initialValue: _selectedCustomerId,
                                      decoration: const InputDecoration(labelText: 'Customer / Client Firm *'),
                                      items: customers.map((c) {
                                        final label = '${c.customerName} ${c.companyName != null ? "(${c.companyName})" : ""}';
                                        return DropdownMenuItem(value: c.id, child: Text(label, overflow: TextOverflow.ellipsis));
                                      }).toList(),
                                      onChanged: (val) => setState(() => _selectedCustomerId = val),
                                    ),
                                  ),
                                  const SizedBox(width: 16),

                                  // Garment Type
                                  Expanded(
                                    flex: 1,
                                    child: DropdownButtonFormField<String>(
                                      initialValue: _garmentType,
                                      decoration: const InputDecoration(labelText: 'Garment Type *'),
                                      items: AppConstants.garmentTypes.map((g) {
                                        return DropdownMenuItem(value: g, child: Text(g));
                                      }).toList(),
                                      onChanged: (val) {
                                        if (val != null) setState(() => _garmentType = val);
                                      },
                                    ),
                                  ),
                                ],
                              ),
                            ],
                            const SizedBox(height: 12),

                            // Special Instructions
                            TextField(
                              controller: _specialInstructionsCtrl,
                              decoration: const InputDecoration(
                                labelText: 'Special Wash Instructions / Bleach Tone Notes',
                                hintText: 'e.g., Target vintage ocean blue fade, low abrasion whiskers',
                              ),
                            ),
                            const SizedBox(height: 20),

                            // Lots Header
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Expanded(
                                  child: Text(
                                    isMobile ? 'BATCH LOTS & 8-WASH MATRIX' : 'BATCH LOTS & 8-STAGE WASH ALLOCATION MATRIX',
                                    style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: AppColors.primaryLight, letterSpacing: 0.5),
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                                const SizedBox(width: 8),
                                ElevatedButton.icon(
                                  onPressed: () => _addLot(processes),
                                  icon: const Icon(Icons.add, size: 14),
                                  label: Text(isMobile ? 'Add Lot' : 'Add Another Lot', style: const TextStyle(fontSize: 12)),
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: AppColors.surfaceLight,
                                    foregroundColor: AppColors.textPrimary,
                                    padding: EdgeInsets.symmetric(horizontal: isMobile ? 10 : 16, vertical: 8),
                                    minimumSize: const Size(36, 36),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 12),

                            // Dynamic Lot Cards
                            ..._lots.asMap().entries.map((entry) {
                              final index = entry.key;
                              final lot = entry.value;
                              return _buildLotCard(index, lot, processes, isMobile);
                            }),

                            if (_errorMessage != null) ...[
                              const SizedBox(height: 12),
                              Container(
                                padding: const EdgeInsets.all(12),
                                decoration: BoxDecoration(
                                  color: AppColors.error.withValues(alpha: 0.15),
                                  borderRadius: BorderRadius.circular(8),
                                  border: Border.all(color: AppColors.error),
                                ),
                                child: Row(
                                  children: [
                                    const Icon(Icons.error_outline, color: AppColors.error),
                                    const SizedBox(width: 8),
                                    Expanded(
                                      child: Text(
                                        _errorMessage!,
                                        style: const TextStyle(color: AppColors.error, fontWeight: FontWeight.w600),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ],
                        ),
                      ),
                    ),

                    // Footer actions
                    Container(
                      padding: EdgeInsets.symmetric(horizontal: isMobile ? 12 : 20, vertical: 12),
                      decoration: const BoxDecoration(
                        color: AppColors.surface,
                        border: Border(top: BorderSide(color: AppColors.border)),
                      ),
                      child: isMobile
                          ? Column(
                              mainAxisSize: MainAxisSize.min,
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: [
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text('Lots: ${_lots.length}', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
                                    Text(
                                      'Received Pieces: ${_lots.fold(0, (s, l) => s + l.receivedPieces)}',
                                      style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13, color: AppColors.primaryLight),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 10),
                                Row(
                                  children: [
                                    Expanded(
                                      child: OutlinedButton(
                                        onPressed: () => Navigator.of(context).pop(),
                                        style: OutlinedButton.styleFrom(minimumSize: const Size(44, 44)),
                                        child: const Text('Cancel'),
                                      ),
                                    ),
                                    const SizedBox(width: 8),
                                    Expanded(
                                      flex: 2,
                                      child: ElevatedButton(
                                        onPressed: _isSubmitting ? null : () => _confirmOrder(processes),
                                        style: ElevatedButton.styleFrom(minimumSize: const Size(44, 44)),
                                        child: _isSubmitting
                                            ? const SizedBox(width: 20, height: 20, child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white))
                                            : const Text('Confirm Intake & Lock', style: TextStyle(fontSize: 13, fontWeight: FontWeight.bold)),
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            )
                          : Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  'Total Lots: ${_lots.length} | Received Pieces: ${_lots.fold(0, (s, l) => s + l.receivedPieces)}',
                                  style: const TextStyle(fontWeight: FontWeight.bold),
                                ),
                                Row(
                                  children: [
                                    TextButton(
                                      onPressed: () => Navigator.of(context).pop(),
                                      child: const Text('Cancel'),
                                    ),
                                    const SizedBox(width: 12),
                                    ElevatedButton(
                                      onPressed: _isSubmitting ? null : () => _confirmOrder(processes),
                                      child: _isSubmitting
                                          ? const SizedBox(width: 20, height: 20, child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white))
                                          : const Text('Confirm Intake & Lock Rates'),
                                    ),
                                  ],
                                ),
                              ],
                            ),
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

  Widget _buildLotCard(int index, _LotDraftState lot, List<WashingProcess> processes, bool isMobile) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      child: Padding(
        padding: EdgeInsets.all(isMobile ? 12 : 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Lot metadata
            if (isMobile) ...[
              Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: lot.lotNumberCtrl,
                      decoration: const InputDecoration(labelText: 'Lot # *', hintText: '503'),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: TextField(
                      controller: lot.piecesCtrl,
                      keyboardType: TextInputType.number,
                      decoration: const InputDecoration(labelText: 'Universal Qty (Pcs) *', hintText: '50'),
                      onChanged: (_) => setState(() {}),
                    ),
                  ),
                  if (_lots.length > 1)
                    IconButton(
                      icon: const Icon(Icons.delete_outline, color: AppColors.error),
                      onPressed: () {
                        setState(() {
                          lot.dispose();
                          _lots.removeAt(index);
                        });
                      },
                    ),
                ],
              ),
              const SizedBox(height: 10),
              DropdownButtonFormField<String>(
                initialValue: lot.preWashStatus,
                decoration: const InputDecoration(labelText: 'Pre-Wash Verification *'),
                items: AppConstants.preWashStatusOptions.map((status) {
                  return DropdownMenuItem(value: status, child: Text(status, style: const TextStyle(fontSize: 12)));
                }).toList(),
                onChanged: (val) {
                  if (val != null) setState(() => lot.preWashStatus = val);
                },
              ),
            ] else ...[
              Row(
                children: [
                  Expanded(
                    flex: 2,
                    child: TextField(
                      controller: lot.lotNumberCtrl,
                      decoration: const InputDecoration(labelText: 'Lot # * (e.g. 503, 555)'),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    flex: 2,
                    child: TextField(
                      controller: lot.piecesCtrl,
                      keyboardType: TextInputType.number,
                      decoration: const InputDecoration(labelText: 'Universal Batch Quantity (Pieces) *'),
                      onChanged: (_) => setState(() {}),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    flex: 3,
                    child: DropdownButtonFormField<String>(
                      initialValue: lot.preWashStatus,
                      decoration: const InputDecoration(labelText: 'Pre-Wash Verification *'),
                      items: AppConstants.preWashStatusOptions.map((status) {
                        return DropdownMenuItem(value: status, child: Text(status, style: const TextStyle(fontSize: 12)));
                      }).toList(),
                      onChanged: (val) {
                        if (val != null) setState(() => lot.preWashStatus = val);
                      },
                    ),
                  ),
                  if (_lots.length > 1)
                    IconButton(
                      icon: const Icon(Icons.delete_outline, color: AppColors.error),
                      onPressed: () {
                        setState(() {
                          lot.dispose();
                          _lots.removeAt(index);
                        });
                      },
                    ),
                ],
              ),
            ],
            const SizedBox(height: 14),

            // Wash Treatments Selection (Tickable)
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    'Tick Wash Treatments for this Batch (${lot.selectedProcessCodes.length} selected):',
                    style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: AppColors.textSecondary),
                  ),
                ),
                TextButton.icon(
                  style: TextButton.styleFrom(
                    visualDensity: VisualDensity.compact,
                    padding: const EdgeInsets.symmetric(horizontal: 8),
                  ),
                  onPressed: () => setState(() => lot.selectAll(processes)),
                  icon: const Icon(Icons.select_all_rounded, size: 14),
                  label: const Text('Select All', style: TextStyle(fontSize: 11)),
                ),
                TextButton.icon(
                  style: TextButton.styleFrom(
                    visualDensity: VisualDensity.compact,
                    padding: const EdgeInsets.symmetric(horizontal: 8),
                  ),
                  onPressed: () => setState(() => lot.clearAll()),
                  icon: const Icon(Icons.clear_all_rounded, size: 14, color: AppColors.textMuted),
                  label: const Text('Clear', style: TextStyle(fontSize: 11, color: AppColors.textMuted)),
                ),
              ],
            ),
            const SizedBox(height: 8),

            LayoutBuilder(
              builder: (context, cardConstraints) {
                final itemWidth = isMobile
                    ? ((cardConstraints.maxWidth - 10) / 2).floorToDouble()
                    : 185.0;

                return Wrap(
                  spacing: 10,
                  runSpacing: 10,
                  children: processes.map((proc) {
                    final isSelected = lot.selectedProcessCodes.contains(proc.processCode);
                    return InkWell(
                      onTap: () => setState(() => lot.toggleProcess(proc.processCode)),
                      borderRadius: BorderRadius.circular(8),
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 150),
                        width: itemWidth,
                        padding: EdgeInsets.symmetric(horizontal: isMobile ? 6 : 10, vertical: 6),
                        decoration: BoxDecoration(
                          color: isSelected
                              ? AppColors.primary.withValues(alpha: 0.22)
                              : AppColors.surfaceLight.withValues(alpha: 0.35),
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(
                            color: isSelected ? AppColors.primaryLight : AppColors.border,
                            width: isSelected ? 1.5 : 1.0,
                          ),
                        ),
                        child: Row(
                          children: [
                            Checkbox(
                              value: isSelected,
                              activeColor: AppColors.primaryLight,
                              visualDensity: VisualDensity.compact,
                              materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                              onChanged: (val) => setState(() => lot.toggleProcess(proc.processCode)),
                            ),
                            const SizedBox(width: 4),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Row(
                                    children: [
                                      Expanded(
                                        child: Text(
                                          proc.processCode,
                                          style: TextStyle(
                                            fontWeight: FontWeight.bold,
                                            fontSize: isMobile ? 12 : 13,
                                            color: isSelected ? AppColors.primaryLight : AppColors.textPrimary,
                                          ),
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                      ),
                                      const SizedBox(width: 4),
                                      Text(
                                        '₹${proc.defaultRate.toInt()}/pc',
                                        style: TextStyle(
                                          fontSize: isMobile ? 10 : 11,
                                          fontWeight: FontWeight.w600,
                                          color: isSelected ? AppColors.primaryLight : AppColors.textMuted,
                                        ),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 2),
                                  Text(
                                    proc.processName,
                                    style: const TextStyle(fontSize: 11, color: AppColors.textSecondary),
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  }).toList(),
                );
              },
            ),
            const SizedBox(height: 12),

            // Batch summary banner
            _buildLotSummaryBanner(lot, processes),
          ],
        ),
      ),
    );
  }

  Widget _buildLotSummaryBanner(_LotDraftState lot, List<WashingProcess> processes) {
    if (lot.selectedProcessCodes.isEmpty) {
      return Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        decoration: BoxDecoration(
          color: AppColors.warning.withValues(alpha: 0.15),
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: AppColors.warning),
        ),
        child: const Row(
          children: [
            Icon(Icons.warning_amber_rounded, color: AppColors.warning, size: 18),
            SizedBox(width: 8),
            Expanded(
              child: Text(
                'Please tick at least 1 wash treatment for this batch.',
                style: TextStyle(color: AppColors.warning, fontSize: 12, fontWeight: FontWeight.bold),
              ),
            ),
          ],
        ),
      );
    }

    final totalRate = lot.calculateLotRate(processes);
    final estimatedTotal = lot.calculateEstimatedTotal(processes);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: AppColors.primary.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: AppColors.primaryLight.withValues(alpha: 0.4)),
      ),
      child: Row(
        children: [
          const Icon(Icons.check_circle_outline, color: AppColors.primaryLight, size: 18),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              'Batch: ${lot.receivedPieces} pcs × ₹${totalRate.toInt()}/pc (${lot.selectedProcessCodes.length} treatments) = Total ₹${estimatedTotal.toInt()}',
              style: const TextStyle(color: AppColors.primaryLight, fontSize: 12, fontWeight: FontWeight.bold),
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _confirmOrder(List<WashingProcess> processes) async {
    setState(() => _errorMessage = null);

    if (_selectedCustomerId == null) {
      setState(() => _errorMessage = 'Please select a customer.');
      return;
    }

    final drafts = <LotAllocationDraft>[];

    for (final lot in _lots) {
      final lotNum = lot.lotNumberCtrl.text.trim();
      final pieces = lot.receivedPieces;

      if (lotNum.isEmpty) {
        setState(() => _errorMessage = 'Please enter a Lot Number for all lots.');
        return;
      }
      if (pieces <= 0) {
        setState(() => _errorMessage = 'Pieces received for Lot $lotNum must be greater than zero.');
        return;
      }
      if (lot.selectedProcessCodes.isEmpty) {
        setState(() => _errorMessage = 'Please select at least one wash treatment for Lot $lotNum.');
        return;
      }

      // Each ticked process applies to all pieces in the batch
      final procMap = <String, int>{
        for (final code in lot.selectedProcessCodes) code: pieces,
      };

      drafts.add(
        LotAllocationDraft(
          lotNumber: lotNum,
          lotPieces: pieces,
          preWashStatus: lot.preWashStatus,
          remarks: lot.remarksCtrl.text.trim().isEmpty ? null : lot.remarksCtrl.text.trim(),
          processQuantities: procMap,
        ),
      );
    }

    setState(() => _isSubmitting = true);

    try {
      await ref.read(productionNotifierProvider).createOrderWithLots(
            customerId: _selectedCustomerId!,
            garmentType: _garmentType,
            specialInstructions: _specialInstructionsCtrl.text.trim().isEmpty ? null : _specialInstructionsCtrl.text.trim(),
            lotDrafts: drafts,
          );

      if (mounted) {
        Navigator.of(context).pop();
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Washing Order created successfully with snapshot rate locking!'),
            backgroundColor: AppColors.success,
          ),
        );
      }
    } catch (e) {
      setState(() {
        _errorMessage = e.toString();
        _isSubmitting = false;
      });
    }
  }
}
