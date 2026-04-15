import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:wifi_bridge/models/device_model.dart';
import 'package:wifi_bridge/services/lan_scanner_service.dart';

part 'devices_provider.g.dart';

/// LAN devices provider
@riverpod
class LanDevices extends _$LanDevices {
  final _scanner = LanScannerService();
  StreamSubscription<List<DeviceModel>>? _subscription;

  @override
  AsyncValue<List<DeviceModel>> build() {
    ref.onDispose(() {
      _subscription?.cancel();
      _scanner.dispose();
    });

    // Start scanning
    _scanner.startPeriodicScan();

    // Listen to scan results
    _subscription = _scanner.devicesStream.listen(
      (devices) => state = AsyncValue.data(devices),
      onError: (err, stack) => state = AsyncValue.error(err, stack),
    );

    return const AsyncValue.loading();
  }

  /// Refresh the scan
  Future<void> refresh() async {
    state = const AsyncValue.loading();
    final devices = await _scanner.scan();
    state = AsyncValue.data(devices);
  }

  /// Get device count
  int get deviceCount => state.valueOrNull?.length ?? 0;

  /// Get online device count
  int get onlineCount =>
      state.valueOrNull?.where((d) => d.isOnline).length ?? 0;
}

/// Selected device provider
final selectedDeviceProvider = StateProvider<DeviceModel?>((ref) => null);

/// Device filter provider
final deviceFilterProvider = StateProvider<String>((ref) => '');

/// Filtered devices provider
final filteredDevicesProvider = Provider<List<DeviceModel>>((ref) {
  final devicesAsync = ref.watch(lanDevicesProvider);
  final filter = ref.watch(deviceFilterProvider);

  return devicesAsync.when(
    data: (devices) {
      if (filter.isEmpty) return devices;
      return devices.where((d) {
        return d.ip.contains(filter) ||
            (d.hostname?.toLowerCase().contains(filter.toLowerCase()) ??
                false) ||
            (d.vendor?.toLowerCase().contains(filter.toLowerCase()) ?? false);
      }).toList();
    },
    loading: () => [],
    error: (_, __) => [],
  );
});

/// Gateway device provider
final gatewayDeviceProvider = Provider<DeviceModel?>((ref) {
  final devicesAsync = ref.watch(lanDevicesProvider);
  return devicesAsync.when(
    data: (devices) {
      try {
        return devices.firstWhere((d) => d.isGateway);
      } catch (_) {
        return null;
      }
    },
    loading: () => null,
    error: (_, __) => null,
  );
});
