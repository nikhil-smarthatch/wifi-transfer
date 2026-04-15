import 'dart:async';

import 'package:flutter/services.dart';
import 'package:wifi_bridge/core/constants.dart';
import 'package:wifi_bridge/models/network_stats_model.dart';

/// Bandwidth Service - Monitors network usage via Android TrafficStats
class BandwidthService {
  BandwidthService._();
  static final BandwidthService _instance = BandwidthService._();
  factory BandwidthService() => _instance;

  static const _channel = MethodChannel('com.wifibridge.app/bandwidth');

  Timer? _pollTimer;
  NetworkStats? _lastStats;
  final _statsController = StreamController<NetworkStats>.broadcast();
  final _history = <BandwidthHistoryPoint>[];

  Stream<NetworkStats> get statsStream => _statsController.stream;
  List<BandwidthHistoryPoint> get history => List.unmodifiable(_history);

  /// Start monitoring bandwidth
  void startMonitoring() {
    _pollTimer?.cancel();
    _pollTimer = Timer.periodic(kBandwidthPollInterval, (_) async {
      final stats = await _getStats();
      if (stats != null) {
        _statsController.add(stats);
        _addToHistory(stats);
      }
    });
  }

  /// Stop monitoring
  void stopMonitoring() {
    _pollTimer?.cancel();
    _pollTimer = null;
  }

  /// Get current stats (one-time)
  Future<NetworkStats?> getCurrentStats() => _getStats();

  Future<NetworkStats?> _getStats() async {
    try {
      final result =
          await _channel.invokeMethod<Map<dynamic, dynamic>>('getStats');
      if (result == null) return null;

      final stats = NetworkStats(
        timestamp:
            DateTime.fromMillisecondsSinceEpoch(result['timestamp'] as int),
        totalRxBytes: result['totalRxBytes'] as int? ?? 0,
        totalTxBytes: result['totalTxBytes'] as int? ?? 0,
        mobileRxBytes: result['mobileRxBytes'] as int? ?? 0,
        mobileTxBytes: result['mobileTxBytes'] as int? ?? 0,
        wifiRxBytes: result['wifiRxBytes'] as int? ?? 0,
        wifiTxBytes: result['wifiTxBytes'] as int? ?? 0,
        wifiRxBps: 0,
        wifiTxBps: 0,
      );

      // Calculate speeds
      if (_lastStats != null) {
        final timeDiff =
            stats.timestamp.difference(_lastStats!.timestamp).inSeconds;
        if (timeDiff > 0) {
          final rxDiff = stats.wifiRxBytes - _lastStats!.wifiRxBytes;
          final txDiff = stats.wifiTxBytes - _lastStats!.wifiTxBytes;

          return stats.copyWith(
            wifiRxBps: (rxDiff / timeDiff).clamp(0, double.infinity),
            wifiTxBps: (txDiff / timeDiff).clamp(0, double.infinity),
          );
        }
      }

      _lastStats = stats;
      return stats;
    } catch (e) {
      return null;
    }
  }

  void _addToHistory(NetworkStats stats) {
    _history.add(BandwidthHistoryPoint(
      timestamp: stats.timestamp,
      rxBps: stats.wifiRxBps,
      txBps: stats.wifiTxBps,
    ));

    // Keep only last 60 points (1 minute)
    if (_history.length > 60) {
      _history.removeAt(0);
    }
  }

  void dispose() {
    stopMonitoring();
    _statsController.close();
  }
}
