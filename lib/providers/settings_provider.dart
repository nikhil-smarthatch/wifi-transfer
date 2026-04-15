import 'dart:io';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:logger/logger.dart';
import 'package:path_provider/path_provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Provider for app settings
final settingsProvider = StateNotifierProvider<SettingsNotifier, SettingsState>((ref) {
  return SettingsNotifier();
});

/// Settings state
class SettingsState {
  final String? downloadPath;
  final bool isLoading;

  const SettingsState({
    this.downloadPath,
    this.isLoading = false,
  });

  SettingsState copyWith({
    String? downloadPath,
    bool? isLoading,
  }) {
    return SettingsState(
      downloadPath: downloadPath ?? this.downloadPath,
      isLoading: isLoading ?? this.isLoading,
    );
  }
}

/// Settings notifier
class SettingsNotifier extends StateNotifier<SettingsState> {
  final _logger = Logger();
  static const _downloadPathKey = 'download_path';

  SettingsNotifier() : super(const SettingsState()) {
    loadSettings();
  }

  /// Load settings from storage
  Future<void> loadSettings() async {
    state = state.copyWith(isLoading: true);
    try {
      final prefs = await SharedPreferences.getInstance();
      final path = prefs.getString(_downloadPathKey);

      // If no path set, use default Downloads folder
      final defaultPath = await _getDefaultDownloadPath();

      state = SettingsState(
        downloadPath: path ?? defaultPath,
        isLoading: false,
      );
      _logger.i('Settings loaded, download path: ${state.downloadPath}');
    } catch (e) {
      _logger.e('Error loading settings: $e');
      state = state.copyWith(isLoading: false);
    }
  }

  /// Get default download path
  Future<String> _getDefaultDownloadPath() async {
    if (Platform.isAndroid) {
      final docs = await getExternalStorageDirectory();
      if (docs != null) {
        final downloads = Directory('${docs.path}/WiFiBridge');
        if (!downloads.existsSync()) {
          downloads.createSync(recursive: true);
        }
        return downloads.path;
      }
    }

    // Fallback to app documents
    final docs = await getApplicationDocumentsDirectory();
    final downloads = Directory('${docs.path}/WiFiBridge');
    if (!downloads.existsSync()) {
      downloads.createSync(recursive: true);
    }
    return downloads.path;
  }

  /// Set custom download path
  Future<void> setDownloadPath(String path) async {
    try {
      final dir = Directory(path);
      if (!dir.existsSync()) {
        dir.createSync(recursive: true);
      }

      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(_downloadPathKey, path);

      state = state.copyWith(downloadPath: path);
      _logger.i('Download path updated to: $path');
    } catch (e) {
      _logger.e('Error setting download path: $e');
      rethrow;
    }
  }

  /// Reset to default download path
  Future<void> resetToDefault() async {
    final defaultPath = await _getDefaultDownloadPath();
    await setDownloadPath(defaultPath);
  }
}
