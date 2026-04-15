import 'dart:io';

import 'package:path_provider/path_provider.dart';
import 'package:wifi_bridge/core/utils/format_utils.dart';

/// Utility functions for file operations
class FileUtils {
  /// Get the app's documents directory
  static Future<Directory> getDocumentsDirectory() async {
    return await getApplicationDocumentsDirectory();
  }

  /// Get the receive folder for WiFi Bridge
  static Future<Directory> getReceiveFolder() async {
    final documents = await getDocumentsDirectory();
    final receiveDir = Directory('${documents.path}/WiFiBridge/Received');
    if (!await receiveDir.exists()) {
      await receiveDir.create(recursive: true);
    }
    return receiveDir;
  }

  /// Get available storage space in bytes
  static Future<int> getAvailableStorage() async {
    try {
      final directory = await getApplicationDocumentsDirectory();
      await directory.stat();
      // On Android, we can use statfs via method channel for more accurate results
      // For now, return a large value
      return 1024 * 1024 * 1024 * 10; // 10GB placeholder
    } catch (e) {
      return 0;
    }
  }

  /// Check if there's enough storage for a file
  static Future<bool> hasEnoughStorage(int requiredBytes) async {
    final available = await getAvailableStorage();
    return available >= requiredBytes;
  }

  /// Generate a unique filename if file already exists
  static Future<String> generateUniqueFilename(
    String directory,
    String filename,
  ) async {
    final file = File('$directory/$filename');
    if (!await file.exists()) {
      return filename;
    }

    final name = getFileNameWithoutExtension(filename);
    final ext = getFileExtension(filename);
    var counter = 1;

    while (true) {
      final newName =
          ext.isEmpty ? '$name ($counter)' : '$name ($counter).$ext';
      final newFile = File('$directory/$newName');

      if (!await newFile.exists()) {
        return newName;
      }

      counter++;
      if (counter > 1000) {
        // Fallback with timestamp
        final timestamp = DateTime.now().millisecondsSinceEpoch;
        return ext.isEmpty ? '$name _$timestamp' : '$name _$timestamp.$ext';
      }
    }
  }

  /// Get file icon based on extension
  static String getFileIcon(String filename) {
    final ext = getFileExtension(filename);

    const imageExts = ['jpg', 'jpeg', 'png', 'gif', 'bmp', 'webp', 'svg'];
    const videoExts = ['mp4', 'avi', 'mov', 'mkv', 'flv', 'wmv'];
    const audioExts = ['mp3', 'wav', 'flac', 'aac', 'ogg', 'm4a'];
    const docExts = ['pdf', 'doc', 'docx', 'txt', 'rtf'];
    const archiveExts = ['zip', 'rar', '7z', 'tar', 'gz'];
    const codeExts = [
      'dart',
      'java',
      'kt',
      'swift',
      'js',
      'ts',
      'html',
      'css',
      'py',
      'cpp',
      'c',
      'h'
    ];

    if (imageExts.contains(ext)) return '📷';
    if (videoExts.contains(ext)) return '🎬';
    if (audioExts.contains(ext)) return '🎵';
    if (docExts.contains(ext)) return '📄';
    if (archiveExts.contains(ext)) return '📦';
    if (codeExts.contains(ext)) return '💻';
    return '📎';
  }

  /// Check if file type is media
  static bool isMediaFile(String filename) {
    final ext = getFileExtension(filename);
    const mediaExts = [
      'jpg',
      'jpeg',
      'png',
      'gif',
      'bmp',
      'webp',
      'svg',
      'mp4',
      'avi',
      'mov',
      'mkv',
      'flv',
      'wmv',
      'mp3',
      'wav',
      'flac',
      'aac',
      'ogg',
      'm4a'
    ];
    return mediaExts.contains(ext);
  }

  /// Open a file using system default app
  static Future<void> openFile(String path) async {
    // This will be implemented using open_file package
  }

  /// Delete a file
  static Future<bool> deleteFile(String path) async {
    try {
      final file = File(path);
      if (await file.exists()) {
        await file.delete();
        return true;
      }
      return false;
    } catch (e) {
      return false;
    }
  }

  /// Get file size
  static Future<int?> getFileSize(String path) async {
    try {
      final file = File(path);
      if (await file.exists()) {
        return await file.length();
      }
      return null;
    } catch (e) {
      return null;
    }
  }

  /// Copy file with progress callback
  static Future<void> copyFileWithProgress(
    String sourcePath,
    String destPath, {
    void Function(int bytesCopied, int totalBytes)? onProgress,
  }) async {
    final sourceFile = File(sourcePath);
    final totalBytes = await sourceFile.length();

    final sourceStream = sourceFile.openRead();
    final destFile = File(destPath);
    final sink = destFile.openWrite();

    var bytesCopied = 0;

    try {
      await for (final chunk in sourceStream) {
        sink.add(chunk);
        bytesCopied += chunk.length;
        onProgress?.call(bytesCopied, totalBytes);
      }
    } finally {
      await sink.close();
    }
  }
}
