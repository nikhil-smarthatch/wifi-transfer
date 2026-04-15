import 'dart:async';
import 'dart:convert';
import 'dart:math';

import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:multicast_dns/multicast_dns.dart';
import 'package:uuid/uuid.dart';
import 'package:wifi_bridge/core/constants.dart';
import 'package:wifi_bridge/models/network_stats_model.dart';

/// Device Discovery Service - Uses mDNS to advertise and discover devices
class DiscoveryService {
  DiscoveryService._();
  static final DiscoveryService _instance = DiscoveryService._();
  factory DiscoveryService() => _instance;

  final _storage = const FlutterSecureStorage();
  // ignore: unused_field
  final _uuid = const Uuid();

  MDnsClient? _mdnsClient;
  Timer? _advertiseTimer;
  Timer? _discoveryTimer;

  final _discoveredDevices = <String, DiscoveredDevice>{};
  final _discoveryController =
      StreamController<List<DiscoveredDevice>>.broadcast();

  Stream<List<DiscoveredDevice>> get discoveryStream =>
      _discoveryController.stream;
  List<DiscoveredDevice> get discoveredDevices =>
      _discoveredDevices.values.toList();

  /// Start advertising and discovering
  /// NOTE: Automatic discovery is disabled for production use.
  /// Use QR code scanning for device pairing instead.
  Future<void> start({required int port, required String deviceName}) async {
    await stop();

    // NOTE: mDNS discovery disabled for production.
    // The app uses QR code scanning for reliable device pairing.
    // Keeping this method for backward compatibility but it does nothing.
  }

  /// Stop all discovery services
  Future<void> stop() async {
    _advertiseTimer?.cancel();
    _discoveryTimer?.cancel();
    _mdnsClient?.stop();
    _mdnsClient = null;
  }

  // NOTE: These methods are disabled for production use.
  // QR code scanning is the preferred method for device discovery.
  /*
  void _startAdvertising({required int port, required String deviceName}) {
    // Note: Advertising via mDNS in Flutter requires platform-specific implementation
    // For now, we rely on discovery from desktop side or manual IP entry
    _advertiseTimer = Timer.periodic(const Duration(seconds: 30), (_) async {
      // Broadcast presence via any available method
    });
  }

  void _startDiscovery() {
    _discoveryTimer = Timer.periodic(kDiscoveryInterval, (_) async {
      if (_mdnsClient == null) return;

      try {
        await for (final ptr in _mdnsClient!.lookup<PtrResourceRecord>(
          ResourceRecordQuery.serverPointer(kMdnsServiceType),
        )) {
          await for (final srv in _mdnsClient!.lookup<SrvResourceRecord>(
            ResourceRecordQuery.service(ptr.domainName),
          )) {
            await for (final ip in _mdnsClient!.lookup<IPAddressResourceRecord>(
              ResourceRecordQuery.addressIPv4(srv.target),
            )) {
              final device = DiscoveredDevice(
                name: srv.name,
                host: srv.target,
                port: srv.port,
                ip: ip.address.address,
                lastSeen: DateTime.now(),
              );

              _discoveredDevices[device.ip] = device;
              _discoveryController.add(discoveredDevices);
            }
          }
        }
      } catch (e) {
        // mDNS lookup error
      }
    });
  }
  */

  /// Generate a new pairing PIN
  Future<String> generatePin() async {
    final random = Random.secure();
    final pin = List.generate(kPinLength, (_) => random.nextInt(10)).join();
    await _storage.write(key: 'current_pin', value: pin);
    return pin;
  }

  /// Validate a pairing PIN
  Future<bool> validatePin(String pin) async {
    final storedPin = await _storage.read(key: 'current_pin');
    return storedPin == pin;
  }

  /// Store paired device
  Future<void> storePairedDevice(PairedDevice device) async {
    final key = '$kKeyPrefixPairedDevice${device.deviceId}';
    await _storage.write(
      key: key,
      value: jsonEncode(device.toJson()),
    );
  }

  /// Get all paired devices
  Future<List<PairedDevice>> getPairedDevices() async {
    final allKeys = await _storage.readAll();
    final devices = <PairedDevice>[];

    for (final entry in allKeys.entries) {
      if (entry.key.startsWith(kKeyPrefixPairedDevice)) {
        try {
          final json = jsonDecode(entry.value) as Map<String, dynamic>;
          devices.add(PairedDevice.fromJson(json));
        } catch (_) {}
      }
    }

    return devices;
  }

  /// Remove paired device
  Future<void> removePairedDevice(String deviceId) async {
    final key = '$kKeyPrefixPairedDevice$deviceId';
    await _storage.delete(key: key);
  }

  void dispose() {
    stop();
    _discoveryController.close();
  }
}

class DiscoveredDevice {
  final String name;
  final String host;
  final int port;
  final String ip;
  final DateTime lastSeen;

  DiscoveredDevice({
    required this.name,
    required this.host,
    required this.port,
    required this.ip,
    required this.lastSeen,
  });
}
