import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:wifi_bridge/core/constants.dart';
import 'package:wifi_bridge/models/network_stats_model.dart';
import 'package:wifi_bridge/services/bandwidth_service.dart';
import 'package:wifi_bridge/services/http_server_service.dart';

part 'server_provider.g.dart';

/// Server status provider
@riverpod
class ServerStatus extends _$ServerStatus {
  final _server = HttpServerService();

  @override
  ({bool isRunning, int? port, String? error}) build() {
    ref.onDispose(() {
      _server.dispose();
    });

    return (isRunning: false, port: null, error: null);
  }

  /// Start the server
  Future<void> start({int preferredPort = kDefaultServerPort}) async {
    state = (isRunning: false, port: null, error: null);

    try {
      final port = await _server.start(preferredPort: preferredPort);
      state = (isRunning: true, port: port, error: null);
    } catch (e) {
      state = (isRunning: false, port: null, error: e.toString());
    }
  }

  /// Stop the server
  Future<void> stop() async {
    await _server.stop();
    state = (isRunning: false, port: null, error: null);
  }

  /// Toggle server state
  Future<void> toggle() async {
    if (state.isRunning) {
      await stop();
    } else {
      await start();
    }
  }
}

/// Network stats provider
@riverpod
class NetworkStatsNotifier extends _$NetworkStatsNotifier {
  final _service = BandwidthService();
  StreamSubscription<NetworkStats>? _subscription;

  @override
  AsyncValue<NetworkStats> build() {
    ref.onDispose(() {
      _subscription?.cancel();
      _service.dispose();
    });

    _service.startMonitoring();

    _subscription = _service.statsStream.listen(
      (stats) => state = AsyncValue.data(stats),
      onError: (err, stack) => state = AsyncValue.error(err, stack),
    );

    return const AsyncValue.loading();
  }

  List<BandwidthHistoryPoint> get history => _service.history;
}

/// Server port setting provider
final serverPortProvider = StateProvider<int>((ref) => kDefaultServerPort);

/// Auto-start server setting provider
final autoStartServerProvider = StateProvider<bool>((ref) => false);
