import 'dart:async';
import 'dart:io';

import 'package:wifi_bridge/core/constants.dart';
import 'package:wifi_bridge/core/utils/network_utils.dart';
import 'package:wifi_bridge/models/device_model.dart';

/// LAN Scanner Service - Scans local network for devices
class LanScannerService {
  LanScannerService._();
  static final LanScannerService _instance = LanScannerService._();
  factory LanScannerService() => _instance;

  Timer? _scanTimer;
  bool _isScanning = false;
  final _devicesController = StreamController<List<DeviceModel>>.broadcast();
  final _devices = <String, DeviceModel>{};

  Stream<List<DeviceModel>> get devicesStream => _devicesController.stream;
  List<DeviceModel> get currentDevices => _devices.values.toList();
  bool get isScanning => _isScanning;

  /// Start periodic scanning
  void startPeriodicScan() {
    _scanTimer?.cancel();
    scan(); // Initial scan
    _scanTimer = Timer.periodic(kLanScanInterval, (_) => scan());
  }

  /// Stop scanning
  void stopScan() {
    _scanTimer?.cancel();
    _scanTimer = null;
  }

  /// Perform a single scan
  Future<List<DeviceModel>> scan() async {
    if (_isScanning) return currentDevices;

    _isScanning = true;
    final devices = <DeviceModel>[];

    try {
      final ip = await NetworkUtils.getDeviceIP();
      if (ip == null) {
        _isScanning = false;
        return currentDevices;
      }

      // Get subnet
      final parts = ip.split('.');
      if (parts.length != 4) {
        _isScanning = false;
        return currentDevices;
      }

      parts[3] = '0';
      final subnet = parts.join('.');

      // Scan in parallel batches
      final futures = <Future<void>>[];
      for (var i = 1; i <= 254; i += 50) {
        final end = (i + 49).clamp(1, 254);
        futures.add(_scanBatch(subnet, i, end, devices));
      }

      await Future.wait(futures);

      // Update devices map
      for (final device in devices) {
        _devices[device.ip] = device;
      }

      // Remove stale devices
      final now = DateTime.now();
      _devices.removeWhere((ip, device) {
        return now.difference(device.lastSeenAt).inMinutes > 5;
      });

      _devicesController.add(currentDevices);
    } catch (e) {
      // Silently handle errors
    }

    _isScanning = false;
    return currentDevices;
  }

  Future<void> _scanBatch(
    String subnet,
    int start,
    int end,
    List<DeviceModel> devices,
  ) async {
    final futures = <Future<DeviceModel?>>[];

    for (var i = start; i <= end; i++) {
      final ip = '$subnet.$i';
      futures.add(_pingDevice(ip));
    }

    final results = await Future.wait(futures);
    devices.addAll(results.whereType<DeviceModel>());
  }

  Future<DeviceModel?> _pingDevice(String ip) async {
    try {
      // Try socket connection on port 80 (HTTP) or 22 (SSH) to check if device is online
      final socket =
          await Socket.connect(ip, 80, timeout: const Duration(seconds: 1))
              .catchError((_) async {
        // Try port 22 if 80 fails
        return await Socket.connect(ip, 22,
            timeout: const Duration(seconds: 1));
      });
      await socket.close();

      const latency = 1; // Approximate latency

      // Try reverse DNS lookup
      String? hostname;
      try {
        final addresses = await InternetAddress.lookup(ip);
        if (addresses.isNotEmpty) {
          // Try to get hostname
        }
      } catch (_) {}

      // Try to get MAC from ARP
      final mac = await _getMacFromArp(ip);

      // Get vendor from MAC OUI
      final vendor = mac != null ? _getVendorFromMac(mac) : null;

      // Check if gateway
      final isGateway = await _isGateway(ip);

      return DeviceModel(
        ip: ip,
        mac: mac,
        hostname: hostname,
        vendor: vendor,
        latencyMs: latency,
        isOnline: true,
        isGateway: isGateway,
        lastSeenAt: DateTime.now(),
      );
    } catch (e) {
      // Device offline or error
    }
    return null;
  }

  Future<String?> _getMacFromArp(String ip) async {
    try {
      final file = File('/proc/net/arp');
      if (!await file.exists()) return null;

      final lines = await file.readAsLines();
      for (final line in lines.skip(1)) {
        final parts = line.trim().split(RegExp(r'\s+'));
        if (parts.isNotEmpty && parts[0] == ip) {
          if (parts.length >= 4) {
            final mac = parts[3];
            if (mac != '00:00:00:00:00:00') {
              return mac.toUpperCase();
            }
          }
        }
      }
    } catch (e) {
      // ARP not available
    }
    return null;
  }

  String? _getVendorFromMac(String mac) {
    // Extract OUI (first 3 octets)
    final oui = mac.substring(0, 8).replaceAll(':', '-');

    // Common vendors lookup (simplified)
    final vendors = {
      '00-50-56': 'VMware',
      '08-00-27': 'VirtualBox',
      '52-54-00': 'QEMU/KVM',
      'B8-27-EB': 'Raspberry Pi',
      'DC-A6-32': 'Raspberry Pi',
      '00-17-88': 'Philips Hue',
      '18-B4-30': 'Nest Labs',
      '64-69-4E': 'Google',
      'A4-77-33': 'Google',
      'AC-DE-48': 'Apple',
      'F0-18-98': 'Apple',
      'D0-49-00': 'Apple',
      '04-52-F3': 'Google',
      '90-DD-5D': 'Sonos',
      '48-D6-D5': 'Amazon',
      'FC-A6-67': 'Samsung',
      'A0-86-C6': 'Xiaomi',
      '5C-CF-7F': 'ESP8266',
    };

    return vendors[oui] ?? 'Unknown';
  }

  Future<bool> _isGateway(String ip) async {
    final gateway = await NetworkUtils.getGatewayIP();
    return ip == gateway;
  }

  void dispose() {
    stopScan();
    _devicesController.close();
  }
}
