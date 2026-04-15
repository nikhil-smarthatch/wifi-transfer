import 'dart:async';
import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:wifi_bridge/models/network_stats_model.dart';
import 'package:wifi_bridge/services/discovery_service.dart';

part 'pairing_provider.g.dart';

/// Paired devices provider
@riverpod
class PairedDevices extends _$PairedDevices {
  final _discovery = DiscoveryService();

  @override
  Future<List<PairedDevice>> build() async {
    return _discovery.getPairedDevices();
  }

  /// Add a new paired device
  Future<void> addDevice(PairedDevice device) async {
    await _discovery.storePairedDevice(device);
    ref.invalidateSelf();
  }

  /// Remove a paired device
  Future<void> removeDevice(String deviceId) async {
    await _discovery.removePairedDevice(deviceId);
    ref.invalidateSelf();
  }

  /// Update device connection status
  Future<void> updateConnectionStatus(String deviceId, bool isConnected) async {
    final devices = await future;
    final device = devices.firstWhere((d) => d.deviceId == deviceId);
    final updated = device.copyWith(
      isConnected: isConnected,
      lastConnectedAt: isConnected ? DateTime.now() : device.lastConnectedAt,
    );
    await _discovery.storePairedDevice(updated);
    ref.invalidateSelf();
  }
}

/// Current PIN provider
final currentPinProvider = StateProvider<String?>((ref) => null);

/// Pairing mode provider
final isPairingModeProvider = StateProvider<bool>((ref) => false);

/// QR data provider (for displaying QR code)
final qrDataProvider = Provider<String?>((ref) {
  final pin = ref.watch(currentPinProvider);
  // Return QR data string containing pairing info
  if (pin == null) return null;
  return jsonEncode({'pin': pin, 'type': 'wifibridge_pairing'});
});
