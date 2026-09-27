import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:file_picker/file_picker.dart';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as p;
import '../../../core/constants/app_colors.dart';
import '../../../core/security/biometrics_service.dart';
import '../../../core/services/app_settings_service.dart';
import '../../../core/services/backup_restore_service.dart';
import '../../../core/printer/thermal_printer_service.dart';
import '../../../core/database/app_database.dart';
import '../../../core/database/database_provider.dart';
import '../../production/providers/production_providers.dart';

class SettingsView extends ConsumerStatefulWidget {
  const SettingsView({super.key});

  @override
  ConsumerState<SettingsView> createState() => _SettingsViewState();
}

class _SettingsViewState extends ConsumerState<SettingsView> {
  late final TextEditingController _upiCtrl;
  late final TextEditingController _shopNameCtrl;
  late final TextEditingController _shopAddressCtrl;
  late final TextEditingController _shopPhonesCtrl;

  bool _biometricsEnabled = false;
  final _biometrics = BiometricsService();

  List<BackupFileInfo> _availableBackups = [];
  bool _loadingBackups = false;
  bool _creatingBackup = false;

  @override
  void initState() {
    super.initState();
    _upiCtrl = TextEditingController(text: AppSettingsService.getUpiId());
    _shopNameCtrl = TextEditingController(text: AppSettingsService.getShopName());
    _shopAddressCtrl = TextEditingController(text: AppSettingsService.getShopAddress());
    _shopPhonesCtrl = TextEditingController(text: AppSettingsService.getShopPhones());
    _checkBiometrics();
    _loadBackups();
  }

  @override
  void dispose() {
    _upiCtrl.dispose();
    _shopNameCtrl.dispose();
    _shopAddressCtrl.dispose();
    _shopPhonesCtrl.dispose();
    super.dispose();
  }

  Future<void> _checkBiometrics() async {
    final canAuth = await _biometrics.canCheckBiometrics();
    if (mounted) setState(() => _biometricsEnabled = canAuth);
  }

  Future<void> _loadBackups() async {
    if (!mounted) return;
    setState(() => _loadingBackups = true);
    try {
      final list = await BackupRestoreService.listAvailableBackups();
      if (mounted) {
        setState(() {
          _availableBackups = list;
          _loadingBackups = false;
        });
      }
    } catch (_) {
      if (mounted) setState(() => _loadingBackups = false);
    }
  }

  Future<void> _createBackupNow() async {
    setState(() => _creatingBackup = true);
    try {
      final db = ref.read(databaseProvider);
      final backup = await BackupRestoreService.createBackup(db: db);
      await _loadBackups();
      if (mounted) {
        setState(() => _creatingBackup = false);
        _showBackupSuccessDialog(backup);
      }
    } catch (e) {
      if (mounted) {
        setState(() => _creatingBackup = false);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Backup failed: $e'),
            backgroundColor: AppColors.error,
          ),
        );
      }
    }
  }

  void _showBackupSuccessDialog(BackupFileInfo backup) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: AppColors.surface,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: Row(
          children: [
            Icon(Icons.check_circle_rounded, color: AppColors.success, size: 28),
            SizedBox(width: 10),
            Text('Backup Saved Successfully!', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'A complete database snapshot was exported directly into your Downloads folder:',
              style: TextStyle(fontSize: 12, color: AppColors.textSecondary),
            ),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: AppColors.surfaceLight,
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: AppColors.border),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(Icons.description_rounded, size: 16, color: AppColors.primaryLight),
                      const SizedBox(width: 6),
                      Expanded(
                        child: Text(
                          backup.fileName,
                          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Text('📁 Location: ${backup.filePath}', style: TextStyle(fontSize: 11, color: AppColors.textMuted)),
                  const SizedBox(height: 4),
                  Text('💾 Size: ${backup.formattedSize}  •  📅 ${backup.formattedDate}',
                      style: TextStyle(fontSize: 11, color: AppColors.primaryLight, fontWeight: FontWeight.bold)),
                ],
              ),
            ),
            const SizedBox(height: 12),
            Text(
              '💡 You can copy this file to another device, email it, or restore it anytime using the "Restore Data" button.',
              style: TextStyle(fontSize: 11, color: AppColors.textMuted),
            ),
          ],
        ),
        actions: [
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primary,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
            ),
            onPressed: () => Navigator.pop(ctx),
            child: const Text('OK, Got It'),
          ),
        ],
      ),
    );
  }

  Future<void> _confirmAndRestoreBackup(BackupFileInfo backup) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: AppColors.surface,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: Row(
          children: [
            Icon(Icons.warning_amber_rounded, color: AppColors.warning, size: 28),
            SizedBox(width: 10),
            Text('Confirm Restore Database', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Are you sure you want to restore the entire database from this backup?',
              style: TextStyle(fontSize: 13, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: AppColors.surfaceLight,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: AppColors.border),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Selected File: ${backup.fileName}',
                      style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12, color: AppColors.primaryLight)),
                  const SizedBox(height: 4),
                  Text('Backup Date: ${backup.formattedDate}', style: TextStyle(fontSize: 11, color: AppColors.textMuted)),
                  Text('Backup Size: ${backup.formattedSize}', style: TextStyle(fontSize: 11, color: AppColors.textMuted)),
                ],
              ),
            ),
            const SizedBox(height: 12),
            Text(
              '⚠️ This action will replace your active database with the backup data. A safety snapshot of your current database will be saved before restoring.',
              style: TextStyle(fontSize: 11, color: AppColors.warning),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Cancel'),
          ),
          ElevatedButton.icon(
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.warning,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
            ),
            onPressed: () => Navigator.pop(ctx, true),
            icon: const Icon(Icons.restore_rounded, size: 16, color: Colors.black),
            label: const Text('Confirm Restore Data', style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
          ),
        ],
      ),
    );

    if (confirmed != true || !mounted) return;

    // Perform restore
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (ctx) => const Center(
        child: Card(
          child: Padding(
            padding: EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                CircularProgressIndicator(),
                SizedBox(height: 16),
                Text('Restoring ERP Database...', style: TextStyle(fontWeight: FontWeight.bold)),
              ],
            ),
          ),
        ),
      ),
    );

    try {
      final db = ref.read(databaseProvider);
      await BackupRestoreService.restoreBackup(backup.file, db: db);
      ref.invalidate(databaseProvider);
      await _loadBackups();

      if (mounted && context.mounted) {
        Navigator.pop(context); // Close progress dialog
        showDialog(
          context: context,
          builder: (ctx) => AlertDialog(
            backgroundColor: AppColors.surface,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            title: Row(
              children: [
                Icon(Icons.check_circle_rounded, color: AppColors.success, size: 28),
                SizedBox(width: 10),
                Text('Data Restored Successfully!', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
              ],
            ),
            content: Text(
              'All orders, invoices, staff records, and inventory have been restored from:\n\n${backup.fileName}\n\nAll screens and database streams have been refreshed.',
              style: const TextStyle(fontSize: 13),
            ),
            actions: [
              ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: AppColors.primary),
                onPressed: () => Navigator.pop(ctx),
                child: const Text('Done'),
              ),
            ],
          ),
        );
      }
    } catch (e) {
      if (mounted && context.mounted) {
        Navigator.pop(context); // Close progress
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Restore failed: $e'),
            backgroundColor: AppColors.error,
          ),
        );
      }
    }
  }

  Future<void> _pickAndRestoreFile() async {
    try {
      await BackupRestoreService.requestStoragePermissions();

      final result = await FilePicker.pickFiles(
        type: FileType.any,
        dialogTitle: 'Select DENIMAX Backup File (.denimax, .sqlite, .db)',
      );

      if (result.isEmpty) {
        return; // User cancelled
      }

      final picked = result.first;
      File? file;

      if (picked.path != null && picked.path!.isNotEmpty) {
        file = File(picked.path!);
      } else {
        // Fallback for SAF streams providing data via xFile
        final bytes = await picked.xFile.readAsBytes();
        final tempDir = await getTemporaryDirectory();
        final tempFile = File(p.join(tempDir.path, picked.name));
        await tempFile.writeAsBytes(bytes);
        file = tempFile;
      }

      if (!await file.exists()) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: const Text('Could not open the selected file. Please try again.'),
              backgroundColor: AppColors.error,
            ),
          );
        }
        return;
      }

      // Validate SQLite database header integrity
      final isValid = await BackupRestoreService.isValidDatabaseFile(file);
      if (!isValid) {
        if (mounted) {
          showDialog(
            context: context,
            builder: (ctx) => AlertDialog(
              backgroundColor: AppColors.surface,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              title: Row(
                children: [
                  Icon(Icons.error_outline_rounded, color: AppColors.error, size: 26),
                  const SizedBox(width: 8),
                  const Text('Invalid Backup File', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                ],
              ),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'The selected file "${picked.name}" is not a valid DENIMAX database backup.',
                    style: const TextStyle(fontSize: 13),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Please select a valid .denimax, .sqlite, or .db backup file created by DENIMAX Fold ERP.',
                    style: TextStyle(fontSize: 12, color: AppColors.textMuted),
                  ),
                ],
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(ctx),
                  child: const Text('OK'),
                ),
              ],
            ),
          );
        }
        return;
      }

      final stat = await file.stat();
      final backupInfo = BackupFileInfo(
        file: file,
        fileName: picked.name,
        filePath: file.path,
        fileSizeBytes: stat.size,
        modifiedAt: stat.modified,
      );

      if (mounted) {
        await _confirmAndRestoreBackup(backupInfo);
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error selecting backup file: $e'),
            backgroundColor: AppColors.error,
          ),
        );
      }
    }
  }

  Future<void> _restoreCustomPathDialog() async {
    final pathCtrl = TextEditingController();
    await showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: AppColors.surface,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: Row(
          children: [
            Icon(Icons.folder_open_rounded, color: AppColors.primaryLight),
            SizedBox(width: 8),
            Text('Restore from Custom File', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Enter the full absolute path of a .denimax, .sqlite, or .db backup file to restore:',
              style: TextStyle(fontSize: 12, color: AppColors.textSecondary),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: pathCtrl,
              decoration: const InputDecoration(
                labelText: 'File Path',
                hintText: '/storage/emulated/0/...',
                prefixIcon: Icon(Icons.file_copy_outlined),
                border: OutlineInputBorder(),
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Cancel'),
          ),
          ElevatedButton.icon(
            style: ElevatedButton.styleFrom(backgroundColor: AppColors.primary),
            onPressed: () async {
              final rawPath = pathCtrl.text.trim();
              if (rawPath.isEmpty) return;
              final file = File(rawPath);
              if (!await file.exists()) {
                if (ctx.mounted) {
                  ScaffoldMessenger.of(ctx).showSnackBar(
                    SnackBar(content: Text('File does not exist at specified path'), backgroundColor: AppColors.error),
                  );
                }
                return;
              }
              final stat = await file.stat();
              if (ctx.mounted) Navigator.pop(ctx);
              _confirmAndRestoreBackup(
                BackupFileInfo(
                  file: file,
                  fileName: file.uri.pathSegments.last,
                  filePath: file.path,
                  fileSizeBytes: stat.size,
                  modifiedAt: stat.modified,
                ),
              );
            },
            icon: const Icon(Icons.restore_rounded, size: 16),
            label: const Text('Load & Restore'),
          ),
        ],
      ),
    );
    pathCtrl.dispose();
  }

  Future<void> _showEditShopDialog() async {
    final nameCtrl = TextEditingController(text: AppSettingsService.getShopName());
    final addrCtrl = TextEditingController(text: AppSettingsService.getShopAddress());
    final phonesCtrl = TextEditingController(text: AppSettingsService.getShopPhones());

    await showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: AppColors.surface,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: Row(
          children: [
            Icon(Icons.storefront_rounded, color: AppColors.primaryLight),
            SizedBox(width: 8),
            Text('Edit Shop & Plant Profile', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
          ],
        ),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'These details are dynamically printed on all A4 Invoices, Delivery Challans, Gate Passes, and 2" Thermal Slips.',
                style: TextStyle(fontSize: 12, color: AppColors.textSecondary),
              ),
              const SizedBox(height: 16),
              TextField(
                controller: nameCtrl,
                textCapitalization: TextCapitalization.words,
                decoration: const InputDecoration(
                  labelText: 'Shop / Factory Name',
                  hintText: 'e.g. DENIMAX GARMENT WASHING PLANT',
                  prefixIcon: Icon(Icons.business_rounded),
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: addrCtrl,
                maxLines: 2,
                textCapitalization: TextCapitalization.words,
                decoration: const InputDecoration(
                  labelText: 'Plant Address / Location',
                  hintText: 'e.g. LAL GUTAWA, NEAR GUTAWA BANDH, RANCHI',
                  prefixIcon: Icon(Icons.location_on_outlined),
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: phonesCtrl,
                keyboardType: TextInputType.phone,
                decoration: const InputDecoration(
                  labelText: 'Contact Numbers / Mobile',
                  hintText: 'e.g. 6205819401 / 9939336939',
                  prefixIcon: Icon(Icons.phone_outlined),
                  border: OutlineInputBorder(),
                ),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Cancel'),
          ),
          ElevatedButton.icon(
            style: ElevatedButton.styleFrom(backgroundColor: AppColors.primary),
            onPressed: () async {
              final newName = nameCtrl.text.trim();
              final newAddr = addrCtrl.text.trim();
              final newPhones = phonesCtrl.text.trim();
              if (newName.isEmpty) {
                ScaffoldMessenger.of(ctx).showSnackBar(
                  SnackBar(content: Text('Shop Name cannot be empty'), backgroundColor: AppColors.error),
                );
                return;
              }

              await ref.read(shopInfoProvider.notifier).updateShopInfo(
                    name: newName,
                    address: newAddr.isNotEmpty ? newAddr : AppSettingsService.defaultShopAddress,
                    phones: newPhones.isNotEmpty ? newPhones : AppSettingsService.defaultShopPhones,
                  );

              _shopNameCtrl.text = newName;
              _shopAddressCtrl.text = newAddr;
              _shopPhonesCtrl.text = newPhones;

              if (ctx.mounted) Navigator.pop(ctx);
              if (mounted) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('✅ Shop details updated and synced across all prints!'),
                    backgroundColor: AppColors.success,
                  ),
                );
              }
            },
            icon: const Icon(Icons.save_rounded, size: 16),
            label: const Text('Save Shop Profile'),
          ),
        ],
      ),
    );
    nameCtrl.dispose();
    addrCtrl.dispose();
    phonesCtrl.dispose();
  }

  Future<void> _saveUpiId(String raw) async {
    final clean = raw.trim();
    if (clean.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('UPI ID cannot be empty'), backgroundColor: Colors.red),
      );
      return;
    }
    await ref.read(upiIdProvider.notifier).updateUpiId(clean);
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('✅ Business UPI ID saved: $clean'),
          backgroundColor: Colors.green,
          duration: const Duration(seconds: 3),
        ),
      );
    }
  }

  Future<void> _showEditUpiDialog() async {
    final dialogCtrl = TextEditingController(text: ref.read(upiIdProvider));
    await showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Row(
          children: [
            Icon(Icons.qr_code_2_rounded, color: AppColors.primaryLight),
            SizedBox(width: 8),
            Text('Update Business UPI ID', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Enter your Virtual Payment Address (UPI ID) for QR codes on 2" thermal receipts and A4 invoices:',
              style: TextStyle(fontSize: 12, color: AppColors.textSecondary),
            ),
            const SizedBox(height: 14),
            TextField(
              controller: dialogCtrl,
              autofocus: true,
              keyboardType: TextInputType.emailAddress,
              decoration: const InputDecoration(
                labelText: 'UPI ID / VPA',
                hintText: 'e.g. 6205819401@upi',
                prefixIcon: Icon(Icons.payment_rounded),
                border: OutlineInputBorder(),
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Cancel'),
          ),
          ElevatedButton.icon(
            style: ElevatedButton.styleFrom(backgroundColor: AppColors.primary),
            onPressed: () async {
              final text = dialogCtrl.text.trim();
              if (text.isNotEmpty) {
                _upiCtrl.text = text;
                await _saveUpiId(text);
                if (ctx.mounted) Navigator.pop(ctx);
              }
            },
            icon: const Icon(Icons.check_rounded, size: 16),
            label: const Text('Save UPI'),
          ),
        ],
      ),
    );
    dialogCtrl.dispose();
  }

  Future<void> _showEditRateDialog(WashingProcess process) async {
    final rateCtrl = TextEditingController(
      text: process.defaultRate % 1 == 0
          ? process.defaultRate.toInt().toString()
          : process.defaultRate.toString(),
    );
    String? errorText;

    await showDialog(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (context, setDialogState) {
          return AlertDialog(
            backgroundColor: AppColors.surface,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            title: Row(
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                  decoration: BoxDecoration(
                    color: AppColors.primary.withValues(alpha: 0.3),
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: AppColors.primaryLight.withValues(alpha: 0.5)),
                  ),
                  child: Text(
                    process.processCode,
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 14,
                      color: AppColors.primaryLight,
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    process.processName,
                    style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold, color: AppColors.textPrimary),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Set the default base rate charged per piece for this washing treatment. New lot intakes will automatically use this rate.',
                  style: TextStyle(fontSize: 12, color: AppColors.textSecondary),
                ),
                const SizedBox(height: 16),
                TextField(
                  controller: rateCtrl,
                  autofocus: true,
                  keyboardType: const TextInputType.numberWithOptions(decimal: true),
                  decoration: InputDecoration(
                    labelText: 'Catalog Base Rate (₹ / piece)',
                    hintText: 'e.g. 25 or 28.50',
                    prefixText: '₹ ',
                    prefixStyle: TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: AppColors.primaryLight),
                    suffixText: '/ pc',
                    suffixStyle: TextStyle(color: AppColors.textMuted, fontSize: 13),
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                    errorText: errorText,
                  ),
                  onChanged: (val) {
                    if (errorText != null) {
                      setDialogState(() => errorText = null);
                    }
                  },
                ),
              ],
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(ctx),
                child: const Text('Cancel'),
              ),
              ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                ),
                onPressed: () async {
                  final text = rateCtrl.text.trim();
                  final newRate = double.tryParse(text);
                  if (newRate == null || newRate < 0) {
                    setDialogState(() {
                      errorText = 'Enter a valid rate (≥ 0)';
                    });
                    return;
                  }
                  await ref.read(productionNotifierProvider).updateProcessRate(process.id, newRate);
                  if (ctx.mounted) Navigator.pop(ctx);
                  if (mounted && context.mounted) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text('✅ Updated ${process.processCode} rate to ₹${newRate.toStringAsFixed(newRate % 1 == 0 ? 0 : 2)} / pc'),
                        backgroundColor: AppColors.success,
                      ),
                    );
                  }
                },
                icon: const Icon(Icons.check_rounded, size: 16),
                label: const Text('Save Rate'),
              ),
            ],
          );
        },
      ),
    );
    rateCtrl.dispose();
  }

  Future<void> _confirmResetRates() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: AppColors.surface,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: Row(
          children: [
            Icon(Icons.restart_alt_rounded, color: AppColors.warning),
            SizedBox(width: 8),
            Text('Reset Catalog Rates', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
          ],
        ),
        content: Text(
          'Are you sure you want to reset all 8 wash processes to standard factory default rates (e.g. DX: ₹25, DX2: ₹5, ICE: ₹5)?',
          style: TextStyle(fontSize: 13, color: AppColors.textSecondary),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: AppColors.warning),
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Reset to Defaults', style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
          ),
        ],
      ),
    );

    if (confirmed == true) {
      await ref.read(productionNotifierProvider).resetProcessRatesToDefaults();
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('✅ Catalog wash rates reset to factory defaults'),
            backgroundColor: AppColors.success,
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final processesAsync = ref.watch(washingProcessesStreamProvider);
    final currentUpi = ref.watch(upiIdProvider);
    final shopInfo = ref.watch(shopInfoProvider);

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: EdgeInsets.only(left: 4, bottom: 12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Settings', style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, letterSpacing: -0.5, color: AppColors.textPrimary)),
                  SizedBox(height: 2),
                  Text('Factory configuration, print branding & Knox backups', style: TextStyle(color: AppColors.textSecondary, fontSize: 13)),
                ],
              ),
            ),
            Padding(
              padding: EdgeInsets.fromLTRB(6, 6, 6, 6),
              child: Text(
                'SHOP & FACTORY PROFILE',
                style: TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: AppColors.textMuted, letterSpacing: 0.5),
              ),
            ),

            // 1. Shop & Factory Profile Card
            Card(
              margin: const EdgeInsets.only(bottom: 16),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Container(
                          width: 32,
                          height: 32,
                          decoration: BoxDecoration(
                            color: AppColors.primary,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: const Icon(Icons.storefront_rounded, color: Colors.white, size: 18),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('Shop & Factory Profile', style: TextStyle(fontWeight: FontWeight.w600, fontSize: 15, letterSpacing: -0.2)),
                              SizedBox(height: 2),
                              Text('Printed on all A4 Invoices, Delivery Challans, Gate Passes & 2" Thermal Slips',
                                  style: TextStyle(color: AppColors.textMuted, fontSize: 11)),
                            ],
                          ),
                        ),
                        ElevatedButton.icon(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.primary,
                            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                          ),
                          onPressed: _showEditShopDialog,
                          icon: const Icon(Icons.edit_rounded, size: 14),
                          label: const Text('Edit Details', style: TextStyle(fontSize: 12)),
                        ),
                      ],
                    ),
                    const Divider(height: 24),
                    _buildProfileItem(
                      icon: Icons.business_rounded,
                      label: 'Shop / Factory Name',
                      value: shopInfo.shopName,
                    ),
                    const SizedBox(height: 12),
                    _buildProfileItem(
                      icon: Icons.location_on_outlined,
                      label: 'Factory / Plant Address',
                      value: shopInfo.shopAddress,
                    ),
                    const SizedBox(height: 12),
                    _buildProfileItem(
                      icon: Icons.phone_outlined,
                      label: 'Contact Numbers / Mobile',
                      value: shopInfo.shopPhones,
                    ),
                    const SizedBox(height: 12),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                      decoration: BoxDecoration(
                        color: Colors.green.withValues(alpha: 0.12),
                        borderRadius: BorderRadius.circular(6),
                        border: Border.all(color: Colors.greenAccent.withValues(alpha: 0.3)),
                      ),
                      child: const Row(
                        children: [
                          Icon(Icons.check_circle_outline_rounded, size: 14, color: Colors.greenAccent),
                          SizedBox(width: 6),
                          Expanded(
                            child: Text(
                              'Live Print Branding: Updates here immediately reflect on all printed bills and gate passes.',
                              style: TextStyle(fontSize: 11, color: Colors.greenAccent),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Padding(
              padding: EdgeInsets.fromLTRB(6, 6, 6, 6),
              child: Text(
                'WASH CATALOG BASE RATES',
                style: TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: AppColors.textMuted, letterSpacing: 0.5),
              ),
            ),

            // 2. Base Rates Card
            Card(
              margin: const EdgeInsets.only(bottom: 16),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Container(
                          width: 32,
                          height: 32,
                          decoration: BoxDecoration(
                            color: AppColors.secondary,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: const Icon(Icons.local_laundry_service_rounded, color: Colors.white, size: 18),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('Catalog Wash Rates (Base ₹ / pc)', style: TextStyle(fontWeight: FontWeight.w600, fontSize: 15, letterSpacing: -0.2)),
                              SizedBox(height: 2),
                              Text('Tap any process or click Edit to update the default rate', style: TextStyle(color: AppColors.textMuted, fontSize: 11)),
                            ],
                          ),
                        ),
                        TextButton.icon(
                          onPressed: _confirmResetRates,
                          icon: Icon(Icons.restart_alt_rounded, size: 16, color: AppColors.warning),
                          label: Text('Reset Defaults', style: TextStyle(color: AppColors.warning, fontSize: 12)),
                        ),
                      ],
                    ),
                    const Divider(height: 24),
                    processesAsync.when(
                      loading: () => const Center(child: Padding(padding: EdgeInsets.all(20), child: CircularProgressIndicator())),
                      error: (err, _) => Text('Error loading processes: $err', style: TextStyle(color: AppColors.error)),
                      data: (processes) {
                        return ListView.separated(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          itemCount: processes.length,
                          separatorBuilder: (_, __) => const Divider(height: 1),
                          itemBuilder: (ctx, i) {
                            final p = processes[i];
                            return ListTile(
                              contentPadding: const EdgeInsets.symmetric(vertical: 4),
                              leading: Container(
                                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                                decoration: BoxDecoration(
                                  color: AppColors.primary.withValues(alpha: 0.15),
                                  borderRadius: BorderRadius.circular(8),
                                  border: Border.all(color: AppColors.primaryLight.withValues(alpha: 0.3)),
                                ),
                                child: Text(
                                  p.processCode,
                                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13, color: AppColors.primaryLight),
                                ),
                              ),
                              title: Text(p.processName, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14)),
                              subtitle: Text(
                                'Code: ${p.processCode}',
                                style: TextStyle(fontSize: 11, color: AppColors.textMuted),
                              ),
                              trailing: InkWell(
                                onTap: () => _showEditRateDialog(p),
                                borderRadius: BorderRadius.circular(8),
                                child: Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                                  decoration: BoxDecoration(
                                    color: AppColors.surfaceLight,
                                    borderRadius: BorderRadius.circular(8),
                                    border: Border.all(color: AppColors.border),
                                  ),
                                  child: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Text(
                                        '₹${p.defaultRate % 1 == 0 ? p.defaultRate.toInt() : p.defaultRate.toStringAsFixed(2)}',
                                        style: const TextStyle(
                                          fontWeight: FontWeight.bold,
                                          fontSize: 15,
                                          color: Colors.greenAccent,
                                        ),
                                      ),
                                      const SizedBox(width: 4),
                                      Text('/ pc', style: TextStyle(fontSize: 11, color: AppColors.textMuted)),
                                      const SizedBox(width: 6),
                                      Icon(Icons.edit_rounded, size: 14, color: AppColors.textSecondary),
                                    ],
                                  ),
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
            ),
            Padding(
              padding: EdgeInsets.fromLTRB(6, 6, 6, 6),
              child: Text(
                'UPI PAYMENT & PERIPHERALS',
                style: TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: AppColors.textMuted, letterSpacing: 0.5),
              ),
            ),

            // 3. Peripheral & Printing Settings
            Card(
              margin: const EdgeInsets.only(bottom: 16),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Container(
                          width: 32,
                          height: 32,
                          decoration: BoxDecoration(
                            color: AppColors.accent,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: const Icon(Icons.qr_code_2_rounded, color: Colors.white, size: 18),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('UPI Payment & Peripheral Setup', style: TextStyle(fontWeight: FontWeight.w600, fontSize: 15, letterSpacing: -0.2)),
                              SizedBox(height: 2),
                              Text('Instant payment QR generation for thermal slips and A4 invoices', style: TextStyle(color: AppColors.textMuted, fontSize: 11)),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const Divider(height: 24),
                    const SizedBox(height: 14),
                    Row(
                      children: [
                        Expanded(
                          child: TextField(
                            controller: _upiCtrl,
                            keyboardType: TextInputType.emailAddress,
                            decoration: InputDecoration(
                              labelText: 'Business UPI ID / VPA',
                              hintText: 'e.g. 6205819401@upi or firm@okicici',
                              prefixIcon: const Icon(Icons.qr_code_2_rounded, color: Color(0xFF64B5F6)),
                              suffixIcon: IconButton(
                                icon: Icon(Icons.edit_rounded, size: 20, color: AppColors.primaryLight),
                                tooltip: 'Edit in Popup Dialog',
                                onPressed: _showEditUpiDialog,
                              ),
                              border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                            ),
                            onSubmitted: (val) => _saveUpiId(val),
                          ),
                        ),
                        const SizedBox(width: 12),
                        ElevatedButton.icon(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.primary,
                            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                          ),
                          onPressed: () => _saveUpiId(_upiCtrl.text),
                          icon: const Icon(Icons.save_rounded, size: 18),
                          label: const Text('Save UPI'),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                          decoration: BoxDecoration(
                            color: Colors.green.withValues(alpha: 0.15),
                            borderRadius: BorderRadius.circular(6),
                            border: Border.all(color: Colors.greenAccent.withValues(alpha: 0.3)),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const Icon(Icons.check_circle_rounded, size: 14, color: Colors.greenAccent),
                              const SizedBox(width: 6),
                              Text('Active on QR: $currentUpi',
                                  style: const TextStyle(fontSize: 12, color: Colors.greenAccent, fontWeight: FontWeight.bold)),
                            ],
                          ),
                        ),
                        const SizedBox(width: 8),
                        OutlinedButton.icon(
                          style: OutlinedButton.styleFrom(
                            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                            minimumSize: const Size(0, 32),
                          ),
                          onPressed: _showEditUpiDialog,
                          icon: const Icon(Icons.open_in_new_rounded, size: 14),
                          label: const Text('Change', style: TextStyle(fontSize: 12)),
                        ),
                        const Spacer(),
                        TextButton.icon(
                          onPressed: () => ThermalPrinterService.printSelfTest(context, upiId: _upiCtrl.text),
                          icon: const Icon(Icons.print_rounded, size: 16),
                          label: const Text('Test Print QR Slip'),
                        ),
                      ],
                    ),
                    const Divider(height: 24),
                    ListTile(
                      contentPadding: EdgeInsets.zero,
                      leading: Icon(Icons.fingerprint_rounded, color: AppColors.primaryLight),
                      title: const Text('Samsung Knox & Android Biometrics (NFR 6.2)'),
                      subtitle: const Text('Require fingerprint / PIN before viewing Khata ledger balances'),
                      trailing: Switch(
                        value: _biometricsEnabled,
                        onChanged: (val) async {
                          if (val) {
                            final authenticated = await _biometrics.authenticate(localizedReason: 'Enable Knox biometric lock for Khata balances');
                            if (authenticated && mounted) setState(() => _biometricsEnabled = true);
                          } else {
                            setState(() => _biometricsEnabled = false);
                          }
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Padding(
              padding: EdgeInsets.fromLTRB(6, 6, 6, 6),
              child: Text(
                'DATA BACKUP & RECOVERY (KNOX)',
                style: TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: AppColors.textMuted, letterSpacing: 0.5),
              ),
            ),

            // 4. Data Backup & Restore Hub (Downloads Folder)
            Card(
              margin: const EdgeInsets.only(bottom: 16),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Container(
                          width: 32,
                          height: 32,
                          decoration: BoxDecoration(
                            color: AppColors.pillarStaff,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: const Icon(Icons.backup_rounded, color: Colors.white, size: 18),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('Knox Secure Backup & Recovery', style: TextStyle(fontWeight: FontWeight.w600, fontSize: 15, letterSpacing: -0.2)),
                              SizedBox(height: 2),
                              Text('Saved directly to your device Downloads folder for instant offline restore',
                                  style: TextStyle(color: AppColors.textMuted, fontSize: 11)),
                            ],
                          ),
                        ),
                        IconButton(
                          icon: const Icon(Icons.refresh_rounded, size: 20),
                          tooltip: 'Refresh Backups List',
                          onPressed: _loadBackups,
                        ),
                      ],
                    ),
                    const Divider(height: 24),

                    // Folder location indicator
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: AppColors.surfaceLight,
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(color: AppColors.border),
                      ),
                      child: Row(
                        children: [
                          Icon(Icons.folder_special_rounded, color: AppColors.secondary, size: 24),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text('Backup Storage Location', style: TextStyle(fontSize: 11, color: AppColors.textMuted)),
                                SizedBox(height: 2),
                                Text('Downloads Folder (/storage/emulated/0/Download)',
                                    style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: AppColors.textPrimary)),
                              ],
                            ),
                          ),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                            decoration: BoxDecoration(
                              color: AppColors.primary.withValues(alpha: 0.15),
                              borderRadius: BorderRadius.circular(6),
                            ),
                            child: Text(
                              '${_availableBackups.length} Backups',
                              style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: AppColors.primaryLight),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 16),

                    // Primary Action Buttons
                    Row(
                      children: [
                        Expanded(
                          child: ElevatedButton.icon(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.teal.shade700,
                              padding: const EdgeInsets.symmetric(vertical: 14),
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                            ),
                            onPressed: _creatingBackup ? null : _createBackupNow,
                            icon: _creatingBackup
                                ? const SizedBox(width: 16, height: 16, child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white))
                                : const Icon(Icons.download_rounded, size: 18),
                            label: Text(
                              _creatingBackup ? 'Creating...' : 'Backup Now',
                              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
                            ),
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: ElevatedButton.icon(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: AppColors.primary,
                              foregroundColor: Colors.white,
                              padding: const EdgeInsets.symmetric(vertical: 14),
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                            ),
                            onPressed: _pickAndRestoreFile,
                            icon: const Icon(Icons.folder_open_rounded, size: 18),
                            label: const Text(
                              'Select File to Restore',
                              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
                            ),
                          ),
                        ),
                      ],
                    ),
                    Align(
                      alignment: Alignment.centerRight,
                      child: TextButton.icon(
                        style: TextButton.styleFrom(visualDensity: VisualDensity.compact),
                        onPressed: _restoreCustomPathDialog,
                        icon: const Icon(Icons.edit_note_rounded, size: 14),
                        label: const Text('Or enter file path manually', style: TextStyle(fontSize: 11)),
                      ),
                    ),
                    const SizedBox(height: 12),

                    // Backups List
                    const Text('Available Backups in Downloads Folder:', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
                    const SizedBox(height: 4),
                    Text('Tap "Restore Data" on any backup to instantly restore your orders, customers, and inventory:',
                        style: TextStyle(fontSize: 11, color: AppColors.textMuted)),
                    const SizedBox(height: 10),

                    if (_loadingBackups)
                      const Center(child: Padding(padding: EdgeInsets.all(20), child: CircularProgressIndicator()))
                    else if (_availableBackups.isEmpty)
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(20),
                        decoration: BoxDecoration(
                          color: AppColors.surfaceLight,
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(color: AppColors.border, style: BorderStyle.solid),
                        ),
                        child: Column(
                          children: [
                            Icon(Icons.cloud_off_rounded, size: 36, color: AppColors.textMuted),
                            const SizedBox(height: 8),
                            const Text('No Backups Found in Downloads Folder', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
                            const SizedBox(height: 4),
                            Text('Tap "Backup Now" above to save your first snapshot, or select an existing backup file to restore.',
                                textAlign: TextAlign.center, style: TextStyle(fontSize: 11, color: AppColors.textMuted)),
                            const SizedBox(height: 14),
                            Wrap(
                              spacing: 10,
                              runSpacing: 10,
                              alignment: WrapAlignment.center,
                              children: [
                                ElevatedButton.icon(
                                  style: ElevatedButton.styleFrom(backgroundColor: AppColors.primary),
                                  onPressed: _createBackupNow,
                                  icon: const Icon(Icons.download_rounded, size: 16),
                                  label: const Text('Create First Backup'),
                                ),
                                OutlinedButton.icon(
                                  style: OutlinedButton.styleFrom(
                                    side: BorderSide(color: AppColors.primaryLight),
                                  ),
                                  onPressed: _pickAndRestoreFile,
                                  icon: Icon(Icons.folder_open_rounded, size: 16, color: AppColors.primaryLight),
                                  label: Text('Select File to Restore', style: TextStyle(color: AppColors.primaryLight)),
                                ),
                              ],
                            ),
                          ],
                        ),
                      )
                    else
                      ListView.separated(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: _availableBackups.length,
                        separatorBuilder: (_, __) => const SizedBox(height: 8),
                        itemBuilder: (ctx, idx) {
                          final backup = _availableBackups[idx];
                          final isLatest = idx == 0;

                          return Container(
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              color: AppColors.surfaceLight,
                              borderRadius: BorderRadius.circular(10),
                              border: Border.all(
                                color: isLatest ? Colors.tealAccent.withValues(alpha: 0.4) : AppColors.border,
                              ),
                            ),
                            child: Row(
                              children: [
                                Container(
                                  padding: const EdgeInsets.all(8),
                                  decoration: BoxDecoration(
                                    color: isLatest ? Colors.teal.withValues(alpha: 0.2) : AppColors.surface,
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  child: Icon(
                                    Icons.storage_rounded,
                                    color: isLatest ? Colors.tealAccent : AppColors.primaryLight,
                                    size: 20,
                                  ),
                                ),
                                const SizedBox(width: 10),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Row(
                                        children: [
                                          Expanded(
                                            child: Text(
                                              backup.fileName,
                                              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
                                              overflow: TextOverflow.ellipsis,
                                            ),
                                          ),
                                          if (isLatest) ...[
                                            const SizedBox(width: 6),
                                            Container(
                                              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                                              decoration: BoxDecoration(
                                                color: Colors.green.withValues(alpha: 0.2),
                                                borderRadius: BorderRadius.circular(4),
                                                border: Border.all(color: Colors.greenAccent.withValues(alpha: 0.4)),
                                              ),
                                              child: const Text('LATEST',
                                                  style: TextStyle(fontSize: 9, fontWeight: FontWeight.bold, color: Colors.greenAccent)),
                                            ),
                                          ],
                                        ],
                                      ),
                                      const SizedBox(height: 3),
                                      Text(
                                        '📅 ${backup.formattedDate}   •   💾 ${backup.formattedSize}',
                                        style: TextStyle(fontSize: 11, color: AppColors.textMuted),
                                      ),
                                    ],
                                  ),
                                ),
                                const SizedBox(width: 8),
                                ElevatedButton.icon(
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: AppColors.warning,
                                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                                    elevation: 0,
                                  ),
                                  onPressed: () => _confirmAndRestoreBackup(backup),
                                  icon: const Icon(Icons.restore_rounded, size: 14, color: Colors.black),
                                  label: const Text(
                                    'Restore Data',
                                    style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold, fontSize: 11),
                                  ),
                                ),
                              ],
                            ),
                          );
                        },
                      ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProfileItem({
    required IconData icon,
    required String label,
    required String value,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, size: 18, color: AppColors.textMuted),
        const SizedBox(width: 10),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(label, style: TextStyle(fontSize: 11, color: AppColors.textMuted)),
              const SizedBox(height: 2),
              Text(
                value,
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13, color: AppColors.textPrimary),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
