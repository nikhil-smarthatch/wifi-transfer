import 'dart:io';
import 'dart:math';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:network_info_plus/network_info_plus.dart';
import 'package:wifi_bridge/core/constants.dart';

/// Utility functions for network operations
class NetworkUtils {
  static final _networkInfo = NetworkInfo();
  static final _connectivity = Connectivity();

  /// Check if device is connected to WiFi
  static Future<bool> isWifiConnected() async {
    final result = await _connectivity.checkConnectivity();
    return result.contains(ConnectivityResult.wifi);
  }

  /// Get WiFi connection stream
  static Stream<List<ConnectivityResult>> get connectivityStream {
    return _connectivity.onConnectivityChanged;
  }

  /// Get WiFi SSID (requires location permission)
  static Future<String?> getWifiSSID() async {
    try {
      return await _networkInfo.getWifiName();
    } catch (e) {
      return null;
    }
  }

  /// Get WiFi BSSID
  static Future<String?> getWifiBSSID() async {
    try {
      return await _networkInfo.getWifiBSSID();
    } catch (e) {
      return null;
    }
  }

  /// Get device IP address
  static Future<String?> getDeviceIP() async {
    try {
      // Try to get WiFi IP first
      final wifiIP = await _networkInfo.getWifiIP();
      if (wifiIP != null && wifiIP.isNotEmpty && wifiIP != '0.0.0.0') {
        return wifiIP;
      }

      // Fallback: find any non-loopback IPv4 address
      final interfaces = await NetworkInterface.list(
        type: InternetAddressType.IPv4,
        includeLoopback: false,
      );

      for (final interface in interfaces) {
        for (final address in interface.addresses) {
          if (!address.isLoopback && !address.address.startsWith('127.')) {
            return address.address;
          }
        }
      }

      return null;
    } catch (e) {
      return null;
    }
  }

  /// Get subnet mask
  static Future<String?> getSubnetMask() async {
    try {
      return await _networkInfo.getWifiSubmask();
    } catch (e) {
      return null;
    }
  }

  /// Get gateway IP (best effort)
  static Future<String?> getGatewayIP() async {
    // On Android, we can't easily get the gateway without platform-specific code
    // We'll infer it from the IP address
    final ip = await getDeviceIP();
    if (ip == null) return null;

    final parts = ip.split('.');
    if (parts.length != 4) return null;

    // Common gateway patterns
    parts[3] = '1';
    return parts.join('.');
  }

  /// Derive subnet from IP
  static String? getSubnet(String? ip) {
    if (ip == null) return null;
    
    final parts = ip.split('.');
    if (parts.length != 4) return null;
    
    parts[3] = '0';
    return parts.join('.');
  }

  /// Get subnet prefix from IP and mask
  static String? getSubnetPrefix(String? ip, String? mask) {
    if (ip == null || mask == null) return null;
    
    final ipParts = ip.split('.');
    final maskParts = mask.split('.');
    
    if (ipParts.length != 4 || maskParts.length != 4) return null;
    
    final prefixParts = <String>[];
    for (var i = 0; i < 4; i++) {
      final ipVal = int.tryParse(ipParts[i]) ?? 0;
      final maskVal = int.tryParse(maskParts[i]) ?? 0;
      prefixParts.add((ipVal & maskVal).toString());
    }
    
    // For /24 network, return first 3 octets
    if (maskParts[3] == '0') {
      prefixParts.removeLast();
      return prefixParts.join('.');
    }
    
    return prefixParts.join('.');
  }

  /// Generate all IPs in a subnet range
  static List<String> generateSubnetIPs(String subnet, {int start = 1, int end = 254}) {
    final ips = <String>[];
    for (var i = start; i <= end; i++) {
      ips.add('$subnet.$i');
    }
    return ips;
  }

  /// Check if a port is available
  static Future<bool> isPortAvailable(int port) async {
    try {
      final server = await ServerSocket.bind(InternetAddress.anyIPv4, port);
      await server.close();
      return true;
    } catch (e) {
      return false;
    }
  }

  /// Find an available port in range
  static Future<int> findAvailablePort({int start = kMinPortRange, int end = kMaxPortRange}) async {
    for (var port = start; port <= end; port++) {
      if (await isPortAvailable(port)) {
        return port;
      }
    }
    throw Exception('No available ports in range $start-$end');
  }

  /// Validate IP address format
  static bool isValidIP(String ip) {
    final pattern = RegExp(r'^(\d{1,3})\.(\d{1,3})\.(\d{1,3})\.(\d{1,3})$');
    final match = pattern.firstMatch(ip);
    if (match == null) return false;

    for (var i = 1; i <= 4; i++) {
      final octet = int.tryParse(match.group(i)!) ?? 0;
      if (octet < 0 || octet > 255) return false;
    }

    return true;
  }

  /// Calculate download speed rating
  static String getSpeedRating(double downloadSpeedMbps) {
    if (downloadSpeedMbps >= 100) return 'Excellent';
    if (downloadSpeedMbps >= 50) return 'Very Good';
    if (downloadSpeedMbps >= 25) return 'Good';
    if (downloadSpeedMbps >= 10) return 'Fair';
    if (downloadSpeedMbps >= 5) return 'Poor';
    return 'Very Poor';
  }

  /// Parse MAC address from ARP cache entry
  static String? parseMacFromArp(String arpLine) {
    // ARP format: IP address       HW type     Flags       HW address            Mask     Device
    // 192.168.1.1    0x1         0x2         aa:bb:cc:dd:ee:ff     *        wlan0
    final parts = arpLine.trim().split(RegExp(r'\s+'));
    if (parts.length >= 4) {
      final mac = parts[3];
      if (mac.length == 17 && mac.contains(':')) {
        return mac.toUpperCase();
      }
    }
    return null;
  }

  /// Calculate exponential backoff delay
  static Duration getExponentialBackoff(int attempt, {Duration base = const Duration(seconds: 1)}) {
    final delayMs = base.inMilliseconds * pow(2, attempt).toInt();
    return Duration(milliseconds: delayMs);
  }
}
