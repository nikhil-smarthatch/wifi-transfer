// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'device_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$DeviceModelImpl _$$DeviceModelImplFromJson(Map<String, dynamic> json) =>
    _$DeviceModelImpl(
      ip: json['ip'] as String,
      mac: json['mac'] as String?,
      hostname: json['hostname'] as String?,
      vendor: json['vendor'] as String?,
      latencyMs: (json['latencyMs'] as num?)?.toInt(),
      isOnline: json['isOnline'] as bool? ?? true,
      isGateway: json['isGateway'] as bool? ?? false,
      isPaired: json['isPaired'] as bool? ?? false,
      lastSeenAt: DateTime.parse(json['lastSeenAt'] as String),
      openPorts: (json['openPorts'] as List<dynamic>?)
              ?.map((e) => (e as num).toInt())
              .toList() ??
          const [],
      rxBytes: (json['rxBytes'] as num?)?.toInt(),
      txBytes: (json['txBytes'] as num?)?.toInt(),
      latencyHistory: (json['latencyHistory'] as List<dynamic>?)
              ?.map((e) => LatencyReading.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      deviceId: json['deviceId'] as String?,
      deviceType: json['deviceType'] as String?,
    );

Map<String, dynamic> _$$DeviceModelImplToJson(_$DeviceModelImpl instance) =>
    <String, dynamic>{
      'ip': instance.ip,
      'mac': instance.mac,
      'hostname': instance.hostname,
      'vendor': instance.vendor,
      'latencyMs': instance.latencyMs,
      'isOnline': instance.isOnline,
      'isGateway': instance.isGateway,
      'isPaired': instance.isPaired,
      'lastSeenAt': instance.lastSeenAt.toIso8601String(),
      'openPorts': instance.openPorts,
      'rxBytes': instance.rxBytes,
      'txBytes': instance.txBytes,
      'latencyHistory': instance.latencyHistory,
      'deviceId': instance.deviceId,
      'deviceType': instance.deviceType,
    };

_$LatencyReadingImpl _$$LatencyReadingImplFromJson(Map<String, dynamic> json) =>
    _$LatencyReadingImpl(
      timestamp: DateTime.parse(json['timestamp'] as String),
      latencyMs: (json['latencyMs'] as num).toInt(),
    );

Map<String, dynamic> _$$LatencyReadingImplToJson(
        _$LatencyReadingImpl instance) =>
    <String, dynamic>{
      'timestamp': instance.timestamp.toIso8601String(),
      'latencyMs': instance.latencyMs,
    };

_$RouterDeviceImpl _$$RouterDeviceImplFromJson(Map<String, dynamic> json) =>
    _$RouterDeviceImpl(
      mac: json['mac'] as String,
      ip: json['ip'] as String,
      hostname: json['hostname'] as String?,
      isBlocked: json['isBlocked'] as bool?,
      rxBytes: (json['rxBytes'] as num?)?.toInt(),
      txBytes: (json['txBytes'] as num?)?.toInt(),
      connectedSince: json['connectedSince'] == null
          ? null
          : DateTime.parse(json['connectedSince'] as String),
    );

Map<String, dynamic> _$$RouterDeviceImplToJson(_$RouterDeviceImpl instance) =>
    <String, dynamic>{
      'mac': instance.mac,
      'ip': instance.ip,
      'hostname': instance.hostname,
      'isBlocked': instance.isBlocked,
      'rxBytes': instance.rxBytes,
      'txBytes': instance.txBytes,
      'connectedSince': instance.connectedSince?.toIso8601String(),
    };
