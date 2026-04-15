import 'package:freezed_annotation/freezed_annotation.dart';

part 'device_model.freezed.dart';
part 'device_model.g.dart';

@freezed
class DeviceModel with _$DeviceModel {
  const factory DeviceModel({
    required String ip,
    String? mac,
    String? hostname,
    String? vendor,
    int? latencyMs,
    @Default(true) bool isOnline,
    @Default(false) bool isGateway,
    @Default(false) bool isPaired,
    required DateTime lastSeenAt,
    @Default([]) List<int> openPorts,
    int? rxBytes,
    int? txBytes,
    @Default([]) List<LatencyReading> latencyHistory,
    String? deviceId,
    String? deviceType,
  }) = _DeviceModel;

  factory DeviceModel.fromJson(Map<String, dynamic> json) =>
      _$DeviceModelFromJson(json);

  const DeviceModel._();

  /// Get display name for the device
  String get displayName {
    if (hostname != null && hostname!.isNotEmpty) {
      return hostname!;
    }
    if (vendor != null && vendor!.isNotEmpty) {
      return vendor!;
    }
    return ip;
  }

  /// Get latency quality color indicator
  LatencyQuality get latencyQuality {
    if (latencyMs == null) return LatencyQuality.unknown;
    if (latencyMs! < 20) return LatencyQuality.excellent;
    if (latencyMs! < 100) return LatencyQuality.good;
    if (latencyMs! < 300) return LatencyQuality.fair;
    return LatencyQuality.poor;
  }

  /// Check if device can be woken up via WOL
  bool get canWakeOnLan => mac != null && mac!.isNotEmpty;
}

enum LatencyQuality {
  unknown,
  excellent,
  good,
  fair,
  poor,
}

@freezed
class LatencyReading with _$LatencyReading {
  const factory LatencyReading({
    required DateTime timestamp,
    required int latencyMs,
  }) = _LatencyReading;

  factory LatencyReading.fromJson(Map<String, dynamic> json) =>
      _$LatencyReadingFromJson(json);
}

@freezed
class RouterDevice with _$RouterDevice {
  const factory RouterDevice({
    required String mac,
    required String ip,
    String? hostname,
    bool? isBlocked,
    int? rxBytes,
    int? txBytes,
    DateTime? connectedSince,
  }) = _RouterDevice;

  factory RouterDevice.fromJson(Map<String, dynamic> json) =>
      _$RouterDeviceFromJson(json);
}
