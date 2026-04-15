import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:wifi_bridge/models/network_stats_model.dart';

part 'network_stats_provider.g.dart';

/// Speed test history provider
@riverpod
class SpeedTestHistory extends _$SpeedTestHistory {
  static const _key = 'speed_test_history';

  @override
  Future<List<SpeedTestResult>> build() async {
    final prefs = await SharedPreferences.getInstance();
    final jsonList = prefs.getStringList(_key) ?? [];

    return jsonList
        .map((json) => SpeedTestResult.fromJson(jsonDecode(json)))
        .toList();
  }

  /// Add a new speed test result
  Future<void> addResult(SpeedTestResult result) async {
    final prefs = await SharedPreferences.getInstance();
    final current = await future;

    // Keep only last 10 results
    final updated = [result, ...current].take(10).toList();

    await prefs.setStringList(
      _key,
      updated.map((r) => jsonEncode(r.toJson())).toList(),
    );

    ref.invalidateSelf();
  }

  /// Clear history
  Future<void> clear() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_key);
    ref.invalidateSelf();
  }
}

/// Current speed test provider
final speedTestInProgressProvider = StateProvider<bool>((ref) => false);

/// Speed test progress provider
final speedTestProgressProvider = StateProvider<double>((ref) => 0.0);

/// Settings providers
final settingsProvider = Provider<Map<String, dynamic>>((ref) {
  // Settings would be loaded from SharedPreferences
  return {};
});
