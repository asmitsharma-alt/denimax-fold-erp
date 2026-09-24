import 'dart:convert';
import 'dart:io';
import 'package:intl/intl.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';
import '../constants/app_constants.dart';
import '../database/app_database.dart';

class BackupFileInfo {
  final File file;
  final String fileName;
  final String filePath;
  final int fileSizeBytes;
  final DateTime modifiedAt;

  BackupFileInfo({
    required this.file,
    required this.fileName,
    required this.filePath,
    required this.fileSizeBytes,
    required this.modifiedAt,
  });

  String get formattedSize => BackupRestoreService.formatBytes(fileSizeBytes);
  String get formattedDate => DateFormat('dd MMM yyyy, hh:mm a').format(modifiedAt);
}

class BackupRestoreService {
  /// Locates the user-accessible Downloads directory.
  /// On Android, prioritizes `/storage/emulated/0/Download` for universal file-manager visibility.
  static Future<Directory> getPublicDownloadsDirectory() async {
    if (Platform.isAndroid) {
      final androidPublicDownload = Directory('/storage/emulated/0/Download');
      if (await androidPublicDownload.exists()) {
        return androidPublicDownload;
      }
    }

    try {
      final downloadDir = await getDownloadsDirectory();
      if (downloadDir != null && await downloadDir.exists()) {
        return downloadDir;
      }
    } catch (_) {}

    try {
      final extDir = await getExternalStorageDirectory();
      if (extDir != null) return extDir;
    } catch (_) {}

    return await getApplicationDocumentsDirectory();
  }

  /// Requests storage read/write permissions on Android if required.
  static Future<bool> requestStoragePermissions() async {
    if (Platform.isAndroid) {
      try {
        final storage = await Permission.storage.request();
        if (!storage.isGranted) {
          final manage = await Permission.manageExternalStorage.request();
          return manage.isGranted;
        }
        return storage.isGranted;
      } catch (_) {
        return false;
      }
    }
    return true;
  }

  /// Path to the primary local SQLite database file.
  static Future<File> getDatabaseFile() async {
    final docDir = await getApplicationDocumentsDirectory();
    return File(p.join(docDir.path, 'denimax_fold_erp.sqlite'));
  }

  /// Flushes write-ahead logs and copies the entire database to the Downloads directory.
  static Future<BackupFileInfo> createBackup({AppDatabase? db}) async {
    await requestStoragePermissions();

    // 1. Commit and truncate WAL so all recent transactions are merged into the main file
    if (db != null) {
      try {
        await db.customStatement('PRAGMA wal_checkpoint(TRUNCATE);');
      } catch (_) {}
    }

    final dbFile = await getDatabaseFile();
    final targetDir = await getPublicDownloadsDirectory();
    if (!await targetDir.exists()) {
      await targetDir.create(recursive: true);
    }

    final now = DateTime.now();
    final timestamp = DateFormat('yyyyMMdd_HHmmss').format(now);
    final backupFileName = 'DENIMAX_Backup_$timestamp.denimax';
    final destinationFile = File(p.join(targetDir.path, backupFileName));

    if (await dbFile.exists()) {
      await dbFile.copy(destinationFile.path);
    } else {
      // Standalone initial snapshot
      await destinationFile.writeAsString(jsonEncode({
        'appName': AppConstants.appName,
        'appVersion': AppConstants.appVersion,
        'createdAt': now.toIso8601String(),
      }));
    }

    final stat = await destinationFile.stat();
    return BackupFileInfo(
      file: destinationFile,
      fileName: backupFileName,
      filePath: destinationFile.path,
      fileSizeBytes: stat.size,
      modifiedAt: stat.modified,
    );
  }

  /// Scans the Downloads folder and finds all DENIMAX database backups.
  static Future<List<BackupFileInfo>> listAvailableBackups() async {
    final List<BackupFileInfo> result = [];
    final Set<String> seenPaths = {};

    final searchDirs = <Directory>[];

    // Primary: Public Downloads
    final downloadDir = await getPublicDownloadsDirectory();
    searchDirs.add(downloadDir);

    // Fallback: App support / documents directory
    try {
      final supportDir = await getApplicationSupportDirectory();
      searchDirs.add(supportDir);
    } catch (_) {}

    for (final dir in searchDirs) {
      if (!await dir.exists()) continue;

      try {
        final entries = dir.listSync();
        for (final entry in entries) {
          if (entry is File) {
            final name = p.basename(entry.path);
            final isBackup = (name.startsWith('DENIMAX_Backup_') ||
                    name.startsWith('DENIMAX_ERP_') ||
                    name.startsWith('denimax_backup_')) &&
                (name.endsWith('.denimax') || name.endsWith('.sqlite') || name.endsWith('.db'));

            if (isBackup && !seenPaths.contains(entry.path)) {
              seenPaths.add(entry.path);
              final stat = entry.statSync();
              result.add(BackupFileInfo(
                file: entry,
                fileName: name,
                filePath: entry.path,
                fileSizeBytes: stat.size,
                modifiedAt: stat.modified,
              ));
            }
          }
        }
      } catch (_) {}
    }

    // Sort newest modified first
    result.sort((a, b) => b.modifiedAt.compareTo(a.modifiedAt));
    return result;
  }

  /// Restores the database from a backup file with automatic safety backup preservation.
  static Future<void> restoreBackup(File backupSource, {AppDatabase? db}) async {
    if (!await backupSource.exists()) {
      throw Exception('Backup file does not exist at: ${backupSource.path}');
    }

    final dbFile = await getDatabaseFile();
    final dbFolder = dbFile.parent;
    final walFile = File(p.join(dbFolder.path, 'denimax_fold_erp.sqlite-wal'));
    final shmFile = File(p.join(dbFolder.path, 'denimax_fold_erp.sqlite-shm'));

    // 1. Create a safety snapshot of the active database before overwriting
    if (await dbFile.exists()) {
      try {
        final supportDir = await getApplicationSupportDirectory();
        final safetyFile = File(p.join(
          supportDir.path,
          'DENIMAX_PreRestore_Safety_${DateTime.now().millisecondsSinceEpoch}.denimax',
        ));
        await dbFile.copy(safetyFile.path);
      } catch (_) {}
    }

    // 2. Close active DB handles if provided
    if (db != null) {
      try {
        await db.close();
      } catch (_) {}
    }

    // 3. Remove stale WAL & SHM to prevent lock contention
    if (await walFile.exists()) {
      try {
        await walFile.delete();
      } catch (_) {}
    }
    if (await shmFile.exists()) {
      try {
        await shmFile.delete();
      } catch (_) {}
    }

    // 4. Overwrite database file with the selected backup
    await backupSource.copy(dbFile.path);
  }

  static String formatBytes(int bytes) {
    if (bytes < 1024) return '$bytes B';
    if (bytes < 1024 * 1024) return '${(bytes / 1024).toStringAsFixed(1)} KB';
    return '${(bytes / (1024 * 1024)).toStringAsFixed(2)} MB';
  }
}
