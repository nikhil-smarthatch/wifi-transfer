import 'package:freezed_annotation/freezed_annotation.dart';

part 'network_stats_model.freezed.dart';
part 'network_stats_model.g.dart';

@freezed
class NetworkStats with _$NetworkStats {
  const factory NetworkStats({
    required DateTime timestamp,
    required int totalRxBytes,
    required int totalTxBytes,
    required int mobileRxBytes,
    required int mobileTxBytes,
    required int wifiRxBytes,
    required int wifiTxBytes,
    required double wifiRxBps,
    required double wifiTxBps,
    String? ssid,
    String? gatewayIp,
    String? deviceIp,
    int? signalStrength,
    @Default([]) List<BandwidthHistoryPoint> history,
  }) = _NetworkStats;

  factory NetworkStats.fromJson(Map<String, dynamic> json) =>
      _$NetworkStatsFromJson(json);

  const NetworkStats._();

  /// Get total WiFi usage
  int get totalWifiBytes => wifiRxBytes + wifiTxBytes;

  /// Get formatted download speed
  String get formattedDownloadSpeed => _formatSpeed(wifiRxBps);

  /// Get formatted upload speed
  String get formattedUploadSpeed => _formatSpeed(wifiTxBps);

  /// Get formatted total received
  String get formattedTotalRx => _formatBytes(totalRxBytes);

  /// Get formatted total sent
  String get formattedTotalTx => _formatBytes(totalTxBytes);

  static String _formatSpeed(double bps) {
    if (bps <= 0) return '0 B/s';
    const suffixes = ['B/s', 'KB/s', 'MB/s', 'GB/s'];
    var i = 0;
    var value = bps;
    while (value >= 1024 && i < suffixes.length - 1) {
      value /= 1024;
      i++;
    }
    return '${value.toStringAsFixed(1)} ${suffixes[i]}';
  }

  static String _formatBytes(int bytes) {
    if (bytes <= 0) return '0 B';
    const suffixes = ['B', 'KB', 'MB', 'GB', 'TB'];
    var i = 0;
    var value = bytes.toDouble();
    while (value >= 1024 && i < suffixes.length - 1) {
      value /= 1024;
      i++;
    }
    return '${value.toStringAsFixed(1)} ${suffixes[i]}';
  }
}

@freezed
class BandwidthHistoryPoint with _$BandwidthHistoryPoint {
  const factory BandwidthHistoryPoint({
    required DateTime timestamp,
    required double rxBps,
    required double txBps,
  }) = _BandwidthHistoryPoint;

  factory BandwidthHistoryPoint.fromJson(Map<String, dynamic> json) =>
      _$BandwidthHistoryPointFromJson(json);
}

@freezed
class SpeedTestResult with _$SpeedTestResult {
  const factory SpeedTestResult({
    required DateTime timestamp,
    required double downloadSpeedMbps,
    required double uploadSpeedMbps,
    required int pingMs,
    required int jitterMs,
    String? serverLocation,
    String? isp,
  }) = _SpeedTestResult;

  factory SpeedTestResult.fromJson(Map<String, dynamic> json) =>
      _$SpeedTestResultFromJson(json);

  const SpeedTestResult._();

  /// Get speed rating
  String get rating {
    if (downloadSpeedMbps >= 100) return 'Excellent';
    if (downloadSpeedMbps >= 50) return 'Very Good';
    if (downloadSpeedMbps >= 25) return 'Good';
    if (downloadSpeedMbps >= 10) return 'Fair';
    if (downloadSpeedMbps >= 5) return 'Poor';
    return 'Very Poor';
  }
}

@freezed
class RouterStats with _$RouterStats {
  const factory RouterStats({
    required String uptime,
    String? wanIp,
    List<String>? dnsServers,
    String? firmwareVersion,
    int? connectedDevices,
    int? cpuUsage,
    int? memoryUsage,
  }) = _RouterStats;

  factory RouterStats.fromJson(Map<String, dynamic> json) =>
      _$RouterStatsFromJson(json);
}

@freezed
class PairedDevice with _$PairedDevice {
  const factory PairedDevice({
    required String deviceId,
    required String deviceName,
    required String ip,
    required int port,
    required String token,
    required DateTime pairedAt,
    DateTime? lastConnectedAt,
    @Default(false) bool isConnected,
  }) = _PairedDevice;

  factory PairedDevice.fromJson(Map<String, dynamic> json) =>
      _$PairedDeviceFromJson(json);
}

@freezed
class DeviceInfo with _$DeviceInfo {
  const factory DeviceInfo({
    required String deviceName,
    required String os,
    required String ip,
    required int availableStorageBytes,
    required String appVersion,
    int? port,
  }) = _DeviceInfo;

  factory DeviceInfo.fromJson(Map<String, dynamic> json) =>
      _$DeviceInfoFromJson(json);
}
