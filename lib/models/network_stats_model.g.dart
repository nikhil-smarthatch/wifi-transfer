// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'network_stats_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$NetworkStatsImpl _$$NetworkStatsImplFromJson(Map<String, dynamic> json) =>
    _$NetworkStatsImpl(
      timestamp: DateTime.parse(json['timestamp'] as String),
      totalRxBytes: (json['totalRxBytes'] as num).toInt(),
      totalTxBytes: (json['totalTxBytes'] as num).toInt(),
      mobileRxBytes: (json['mobileRxBytes'] as num).toInt(),
      mobileTxBytes: (json['mobileTxBytes'] as num).toInt(),
      wifiRxBytes: (json['wifiRxBytes'] as num).toInt(),
      wifiTxBytes: (json['wifiTxBytes'] as num).toInt(),
      wifiRxBps: (json['wifiRxBps'] as num).toDouble(),
      wifiTxBps: (json['wifiTxBps'] as num).toDouble(),
      ssid: json['ssid'] as String?,
      gatewayIp: json['gatewayIp'] as String?,
      deviceIp: json['deviceIp'] as String?,
      signalStrength: (json['signalStrength'] as num?)?.toInt(),
      history: (json['history'] as List<dynamic>?)
              ?.map((e) =>
                  BandwidthHistoryPoint.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
    );

Map<String, dynamic> _$$NetworkStatsImplToJson(_$NetworkStatsImpl instance) =>
    <String, dynamic>{
      'timestamp': instance.timestamp.toIso8601String(),
      'totalRxBytes': instance.totalRxBytes,
      'totalTxBytes': instance.totalTxBytes,
      'mobileRxBytes': instance.mobileRxBytes,
      'mobileTxBytes': instance.mobileTxBytes,
      'wifiRxBytes': instance.wifiRxBytes,
      'wifiTxBytes': instance.wifiTxBytes,
      'wifiRxBps': instance.wifiRxBps,
      'wifiTxBps': instance.wifiTxBps,
      'ssid': instance.ssid,
      'gatewayIp': instance.gatewayIp,
      'deviceIp': instance.deviceIp,
      'signalStrength': instance.signalStrength,
      'history': instance.history,
    };

_$BandwidthHistoryPointImpl _$$BandwidthHistoryPointImplFromJson(
        Map<String, dynamic> json) =>
    _$BandwidthHistoryPointImpl(
      timestamp: DateTime.parse(json['timestamp'] as String),
      rxBps: (json['rxBps'] as num).toDouble(),
      txBps: (json['txBps'] as num).toDouble(),
    );

Map<String, dynamic> _$$BandwidthHistoryPointImplToJson(
        _$BandwidthHistoryPointImpl instance) =>
    <String, dynamic>{
      'timestamp': instance.timestamp.toIso8601String(),
      'rxBps': instance.rxBps,
      'txBps': instance.txBps,
    };

_$SpeedTestResultImpl _$$SpeedTestResultImplFromJson(
        Map<String, dynamic> json) =>
    _$SpeedTestResultImpl(
      timestamp: DateTime.parse(json['timestamp'] as String),
      downloadSpeedMbps: (json['downloadSpeedMbps'] as num).toDouble(),
      uploadSpeedMbps: (json['uploadSpeedMbps'] as num).toDouble(),
      pingMs: (json['pingMs'] as num).toInt(),
      jitterMs: (json['jitterMs'] as num).toInt(),
      serverLocation: json['serverLocation'] as String?,
      isp: json['isp'] as String?,
    );

Map<String, dynamic> _$$SpeedTestResultImplToJson(
        _$SpeedTestResultImpl instance) =>
    <String, dynamic>{
      'timestamp': instance.timestamp.toIso8601String(),
      'downloadSpeedMbps': instance.downloadSpeedMbps,
      'uploadSpeedMbps': instance.uploadSpeedMbps,
      'pingMs': instance.pingMs,
      'jitterMs': instance.jitterMs,
      'serverLocation': instance.serverLocation,
      'isp': instance.isp,
    };

_$RouterStatsImpl _$$RouterStatsImplFromJson(Map<String, dynamic> json) =>
    _$RouterStatsImpl(
      uptime: json['uptime'] as String,
      wanIp: json['wanIp'] as String?,
      dnsServers: (json['dnsServers'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
      firmwareVersion: json['firmwareVersion'] as String?,
      connectedDevices: (json['connectedDevices'] as num?)?.toInt(),
      cpuUsage: (json['cpuUsage'] as num?)?.toInt(),
      memoryUsage: (json['memoryUsage'] as num?)?.toInt(),
    );

Map<String, dynamic> _$$RouterStatsImplToJson(_$RouterStatsImpl instance) =>
    <String, dynamic>{
      'uptime': instance.uptime,
      'wanIp': instance.wanIp,
      'dnsServers': instance.dnsServers,
      'firmwareVersion': instance.firmwareVersion,
      'connectedDevices': instance.connectedDevices,
      'cpuUsage': instance.cpuUsage,
      'memoryUsage': instance.memoryUsage,
    };

_$PairedDeviceImpl _$$PairedDeviceImplFromJson(Map<String, dynamic> json) =>
    _$PairedDeviceImpl(
      deviceId: json['deviceId'] as String,
      deviceName: json['deviceName'] as String,
      ip: json['ip'] as String,
      port: (json['port'] as num).toInt(),
      token: json['token'] as String,
      pairedAt: DateTime.parse(json['pairedAt'] as String),
      lastConnectedAt: json['lastConnectedAt'] == null
          ? null
          : DateTime.parse(json['lastConnectedAt'] as String),
      isConnected: json['isConnected'] as bool? ?? false,
    );

Map<String, dynamic> _$$PairedDeviceImplToJson(_$PairedDeviceImpl instance) =>
    <String, dynamic>{
      'deviceId': instance.deviceId,
      'deviceName': instance.deviceName,
      'ip': instance.ip,
      'port': instance.port,
      'token': instance.token,
      'pairedAt': instance.pairedAt.toIso8601String(),
      'lastConnectedAt': instance.lastConnectedAt?.toIso8601String(),
      'isConnected': instance.isConnected,
    };

_$DeviceInfoImpl _$$DeviceInfoImplFromJson(Map<String, dynamic> json) =>
    _$DeviceInfoImpl(
      deviceName: json['deviceName'] as String,
      os: json['os'] as String,
      ip: json['ip'] as String,
      availableStorageBytes: (json['availableStorageBytes'] as num).toInt(),
      appVersion: json['appVersion'] as String,
      port: (json['port'] as num?)?.toInt(),
    );

Map<String, dynamic> _$$DeviceInfoImplToJson(_$DeviceInfoImpl instance) =>
    <String, dynamic>{
      'deviceName': instance.deviceName,
      'os': instance.os,
      'ip': instance.ip,
      'availableStorageBytes': instance.availableStorageBytes,
      'appVersion': instance.appVersion,
      'port': instance.port,
    };
