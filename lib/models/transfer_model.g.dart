// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'transfer_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$TransferModelImpl _$$TransferModelImplFromJson(Map<String, dynamic> json) =>
    _$TransferModelImpl(
      id: json['id'] as String,
      filename: json['filename'] as String,
      fileSize: (json['fileSize'] as num).toInt(),
      direction: $enumDecode(_$TransferDirectionEnumMap, json['direction']),
      status: $enumDecodeNullable(_$TransferStatusEnumMap, json['status']) ??
          TransferStatus.queued,
      bytesTransferred: (json['bytesTransferred'] as num?)?.toInt() ?? 0,
      speedBps: (json['speedBps'] as num?)?.toDouble() ?? 0.0,
      etaSeconds: (json['etaSeconds'] as num?)?.toInt() ?? -1,
      startedAt: json['startedAt'] == null
          ? null
          : DateTime.parse(json['startedAt'] as String),
      completedAt: json['completedAt'] == null
          ? null
          : DateTime.parse(json['completedAt'] as String),
      localPath: json['localPath'] as String,
      remotePath: json['remotePath'] as String,
      error: json['error'] as String?,
      remoteDeviceId: json['remoteDeviceId'] as String?,
      remoteDeviceName: json['remoteDeviceName'] as String?,
      retryCount: (json['retryCount'] as num?)?.toInt() ?? 0,
      resumeFromByte: (json['resumeFromByte'] as num?)?.toInt(),
    );

Map<String, dynamic> _$$TransferModelImplToJson(_$TransferModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'filename': instance.filename,
      'fileSize': instance.fileSize,
      'direction': _$TransferDirectionEnumMap[instance.direction]!,
      'status': _$TransferStatusEnumMap[instance.status]!,
      'bytesTransferred': instance.bytesTransferred,
      'speedBps': instance.speedBps,
      'etaSeconds': instance.etaSeconds,
      'startedAt': instance.startedAt?.toIso8601String(),
      'completedAt': instance.completedAt?.toIso8601String(),
      'localPath': instance.localPath,
      'remotePath': instance.remotePath,
      'error': instance.error,
      'remoteDeviceId': instance.remoteDeviceId,
      'remoteDeviceName': instance.remoteDeviceName,
      'retryCount': instance.retryCount,
      'resumeFromByte': instance.resumeFromByte,
    };

const _$TransferDirectionEnumMap = {
  TransferDirection.send: 'send',
  TransferDirection.receive: 'receive',
};

const _$TransferStatusEnumMap = {
  TransferStatus.queued: 'queued',
  TransferStatus.active: 'active',
  TransferStatus.paused: 'paused',
  TransferStatus.done: 'done',
  TransferStatus.failed: 'failed',
  TransferStatus.cancelled: 'cancelled',
};

_$TransferQueueImpl _$$TransferQueueImplFromJson(Map<String, dynamic> json) =>
    _$TransferQueueImpl(
      transfers: (json['transfers'] as List<dynamic>)
          .map((e) => TransferModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      activeCount: (json['activeCount'] as num?)?.toInt() ?? 0,
      completedCount: (json['completedCount'] as num?)?.toInt() ?? 0,
      failedCount: (json['failedCount'] as num?)?.toInt() ?? 0,
    );

Map<String, dynamic> _$$TransferQueueImplToJson(_$TransferQueueImpl instance) =>
    <String, dynamic>{
      'transfers': instance.transfers,
      'activeCount': instance.activeCount,
      'completedCount': instance.completedCount,
      'failedCount': instance.failedCount,
    };

_$TransferProgressImpl _$$TransferProgressImplFromJson(
        Map<String, dynamic> json) =>
    _$TransferProgressImpl(
      transferId: json['transferId'] as String,
      bytesTransferred: (json['bytesTransferred'] as num).toInt(),
      totalBytes: (json['totalBytes'] as num).toInt(),
      speedBps: (json['speedBps'] as num).toDouble(),
    );

Map<String, dynamic> _$$TransferProgressImplToJson(
        _$TransferProgressImpl instance) =>
    <String, dynamic>{
      'transferId': instance.transferId,
      'bytesTransferred': instance.bytesTransferred,
      'totalBytes': instance.totalBytes,
      'speedBps': instance.speedBps,
    };
