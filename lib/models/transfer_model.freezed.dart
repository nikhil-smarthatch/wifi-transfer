// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'transfer_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

TransferModel _$TransferModelFromJson(Map<String, dynamic> json) {
  return _TransferModel.fromJson(json);
}

/// @nodoc
mixin _$TransferModel {
  String get id => throw _privateConstructorUsedError;
  String get filename => throw _privateConstructorUsedError;
  int get fileSize => throw _privateConstructorUsedError;
  TransferDirection get direction => throw _privateConstructorUsedError;
  TransferStatus get status => throw _privateConstructorUsedError;
  int get bytesTransferred => throw _privateConstructorUsedError;
  double get speedBps => throw _privateConstructorUsedError;
  int get etaSeconds => throw _privateConstructorUsedError;
  DateTime? get startedAt => throw _privateConstructorUsedError;
  DateTime? get completedAt => throw _privateConstructorUsedError;
  String get localPath => throw _privateConstructorUsedError;
  String get remotePath => throw _privateConstructorUsedError;
  String? get error => throw _privateConstructorUsedError;
  String? get remoteDeviceId => throw _privateConstructorUsedError;
  String? get remoteDeviceName => throw _privateConstructorUsedError;
  int get retryCount => throw _privateConstructorUsedError;
  int? get resumeFromByte => throw _privateConstructorUsedError;

  /// Serializes this TransferModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of TransferModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $TransferModelCopyWith<TransferModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $TransferModelCopyWith<$Res> {
  factory $TransferModelCopyWith(
          TransferModel value, $Res Function(TransferModel) then) =
      _$TransferModelCopyWithImpl<$Res, TransferModel>;
  @useResult
  $Res call(
      {String id,
      String filename,
      int fileSize,
      TransferDirection direction,
      TransferStatus status,
      int bytesTransferred,
      double speedBps,
      int etaSeconds,
      DateTime? startedAt,
      DateTime? completedAt,
      String localPath,
      String remotePath,
      String? error,
      String? remoteDeviceId,
      String? remoteDeviceName,
      int retryCount,
      int? resumeFromByte});
}

/// @nodoc
class _$TransferModelCopyWithImpl<$Res, $Val extends TransferModel>
    implements $TransferModelCopyWith<$Res> {
  _$TransferModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of TransferModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? filename = null,
    Object? fileSize = null,
    Object? direction = null,
    Object? status = null,
    Object? bytesTransferred = null,
    Object? speedBps = null,
    Object? etaSeconds = null,
    Object? startedAt = freezed,
    Object? completedAt = freezed,
    Object? localPath = null,
    Object? remotePath = null,
    Object? error = freezed,
    Object? remoteDeviceId = freezed,
    Object? remoteDeviceName = freezed,
    Object? retryCount = null,
    Object? resumeFromByte = freezed,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      filename: null == filename
          ? _value.filename
          : filename // ignore: cast_nullable_to_non_nullable
              as String,
      fileSize: null == fileSize
          ? _value.fileSize
          : fileSize // ignore: cast_nullable_to_non_nullable
              as int,
      direction: null == direction
          ? _value.direction
          : direction // ignore: cast_nullable_to_non_nullable
              as TransferDirection,
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as TransferStatus,
      bytesTransferred: null == bytesTransferred
          ? _value.bytesTransferred
          : bytesTransferred // ignore: cast_nullable_to_non_nullable
              as int,
      speedBps: null == speedBps
          ? _value.speedBps
          : speedBps // ignore: cast_nullable_to_non_nullable
              as double,
      etaSeconds: null == etaSeconds
          ? _value.etaSeconds
          : etaSeconds // ignore: cast_nullable_to_non_nullable
              as int,
      startedAt: freezed == startedAt
          ? _value.startedAt
          : startedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      completedAt: freezed == completedAt
          ? _value.completedAt
          : completedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      localPath: null == localPath
          ? _value.localPath
          : localPath // ignore: cast_nullable_to_non_nullable
              as String,
      remotePath: null == remotePath
          ? _value.remotePath
          : remotePath // ignore: cast_nullable_to_non_nullable
              as String,
      error: freezed == error
          ? _value.error
          : error // ignore: cast_nullable_to_non_nullable
              as String?,
      remoteDeviceId: freezed == remoteDeviceId
          ? _value.remoteDeviceId
          : remoteDeviceId // ignore: cast_nullable_to_non_nullable
              as String?,
      remoteDeviceName: freezed == remoteDeviceName
          ? _value.remoteDeviceName
          : remoteDeviceName // ignore: cast_nullable_to_non_nullable
              as String?,
      retryCount: null == retryCount
          ? _value.retryCount
          : retryCount // ignore: cast_nullable_to_non_nullable
              as int,
      resumeFromByte: freezed == resumeFromByte
          ? _value.resumeFromByte
          : resumeFromByte // ignore: cast_nullable_to_non_nullable
              as int?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$TransferModelImplCopyWith<$Res>
    implements $TransferModelCopyWith<$Res> {
  factory _$$TransferModelImplCopyWith(
          _$TransferModelImpl value, $Res Function(_$TransferModelImpl) then) =
      __$$TransferModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      String filename,
      int fileSize,
      TransferDirection direction,
      TransferStatus status,
      int bytesTransferred,
      double speedBps,
      int etaSeconds,
      DateTime? startedAt,
      DateTime? completedAt,
      String localPath,
      String remotePath,
      String? error,
      String? remoteDeviceId,
      String? remoteDeviceName,
      int retryCount,
      int? resumeFromByte});
}

/// @nodoc
class __$$TransferModelImplCopyWithImpl<$Res>
    extends _$TransferModelCopyWithImpl<$Res, _$TransferModelImpl>
    implements _$$TransferModelImplCopyWith<$Res> {
  __$$TransferModelImplCopyWithImpl(
      _$TransferModelImpl _value, $Res Function(_$TransferModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of TransferModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? filename = null,
    Object? fileSize = null,
    Object? direction = null,
    Object? status = null,
    Object? bytesTransferred = null,
    Object? speedBps = null,
    Object? etaSeconds = null,
    Object? startedAt = freezed,
    Object? completedAt = freezed,
    Object? localPath = null,
    Object? remotePath = null,
    Object? error = freezed,
    Object? remoteDeviceId = freezed,
    Object? remoteDeviceName = freezed,
    Object? retryCount = null,
    Object? resumeFromByte = freezed,
  }) {
    return _then(_$TransferModelImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      filename: null == filename
          ? _value.filename
          : filename // ignore: cast_nullable_to_non_nullable
              as String,
      fileSize: null == fileSize
          ? _value.fileSize
          : fileSize // ignore: cast_nullable_to_non_nullable
              as int,
      direction: null == direction
          ? _value.direction
          : direction // ignore: cast_nullable_to_non_nullable
              as TransferDirection,
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as TransferStatus,
      bytesTransferred: null == bytesTransferred
          ? _value.bytesTransferred
          : bytesTransferred // ignore: cast_nullable_to_non_nullable
              as int,
      speedBps: null == speedBps
          ? _value.speedBps
          : speedBps // ignore: cast_nullable_to_non_nullable
              as double,
      etaSeconds: null == etaSeconds
          ? _value.etaSeconds
          : etaSeconds // ignore: cast_nullable_to_non_nullable
              as int,
      startedAt: freezed == startedAt
          ? _value.startedAt
          : startedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      completedAt: freezed == completedAt
          ? _value.completedAt
          : completedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      localPath: null == localPath
          ? _value.localPath
          : localPath // ignore: cast_nullable_to_non_nullable
              as String,
      remotePath: null == remotePath
          ? _value.remotePath
          : remotePath // ignore: cast_nullable_to_non_nullable
              as String,
      error: freezed == error
          ? _value.error
          : error // ignore: cast_nullable_to_non_nullable
              as String?,
      remoteDeviceId: freezed == remoteDeviceId
          ? _value.remoteDeviceId
          : remoteDeviceId // ignore: cast_nullable_to_non_nullable
              as String?,
      remoteDeviceName: freezed == remoteDeviceName
          ? _value.remoteDeviceName
          : remoteDeviceName // ignore: cast_nullable_to_non_nullable
              as String?,
      retryCount: null == retryCount
          ? _value.retryCount
          : retryCount // ignore: cast_nullable_to_non_nullable
              as int,
      resumeFromByte: freezed == resumeFromByte
          ? _value.resumeFromByte
          : resumeFromByte // ignore: cast_nullable_to_non_nullable
              as int?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$TransferModelImpl extends _TransferModel {
  const _$TransferModelImpl(
      {required this.id,
      required this.filename,
      required this.fileSize,
      required this.direction,
      this.status = TransferStatus.queued,
      this.bytesTransferred = 0,
      this.speedBps = 0.0,
      this.etaSeconds = -1,
      this.startedAt,
      this.completedAt,
      required this.localPath,
      required this.remotePath,
      this.error,
      this.remoteDeviceId,
      this.remoteDeviceName,
      this.retryCount = 0,
      this.resumeFromByte})
      : super._();

  factory _$TransferModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$TransferModelImplFromJson(json);

  @override
  final String id;
  @override
  final String filename;
  @override
  final int fileSize;
  @override
  final TransferDirection direction;
  @override
  @JsonKey()
  final TransferStatus status;
  @override
  @JsonKey()
  final int bytesTransferred;
  @override
  @JsonKey()
  final double speedBps;
  @override
  @JsonKey()
  final int etaSeconds;
  @override
  final DateTime? startedAt;
  @override
  final DateTime? completedAt;
  @override
  final String localPath;
  @override
  final String remotePath;
  @override
  final String? error;
  @override
  final String? remoteDeviceId;
  @override
  final String? remoteDeviceName;
  @override
  @JsonKey()
  final int retryCount;
  @override
  final int? resumeFromByte;

  @override
  String toString() {
    return 'TransferModel(id: $id, filename: $filename, fileSize: $fileSize, direction: $direction, status: $status, bytesTransferred: $bytesTransferred, speedBps: $speedBps, etaSeconds: $etaSeconds, startedAt: $startedAt, completedAt: $completedAt, localPath: $localPath, remotePath: $remotePath, error: $error, remoteDeviceId: $remoteDeviceId, remoteDeviceName: $remoteDeviceName, retryCount: $retryCount, resumeFromByte: $resumeFromByte)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TransferModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.filename, filename) ||
                other.filename == filename) &&
            (identical(other.fileSize, fileSize) ||
                other.fileSize == fileSize) &&
            (identical(other.direction, direction) ||
                other.direction == direction) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.bytesTransferred, bytesTransferred) ||
                other.bytesTransferred == bytesTransferred) &&
            (identical(other.speedBps, speedBps) ||
                other.speedBps == speedBps) &&
            (identical(other.etaSeconds, etaSeconds) ||
                other.etaSeconds == etaSeconds) &&
            (identical(other.startedAt, startedAt) ||
                other.startedAt == startedAt) &&
            (identical(other.completedAt, completedAt) ||
                other.completedAt == completedAt) &&
            (identical(other.localPath, localPath) ||
                other.localPath == localPath) &&
            (identical(other.remotePath, remotePath) ||
                other.remotePath == remotePath) &&
            (identical(other.error, error) || other.error == error) &&
            (identical(other.remoteDeviceId, remoteDeviceId) ||
                other.remoteDeviceId == remoteDeviceId) &&
            (identical(other.remoteDeviceName, remoteDeviceName) ||
                other.remoteDeviceName == remoteDeviceName) &&
            (identical(other.retryCount, retryCount) ||
                other.retryCount == retryCount) &&
            (identical(other.resumeFromByte, resumeFromByte) ||
                other.resumeFromByte == resumeFromByte));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      filename,
      fileSize,
      direction,
      status,
      bytesTransferred,
      speedBps,
      etaSeconds,
      startedAt,
      completedAt,
      localPath,
      remotePath,
      error,
      remoteDeviceId,
      remoteDeviceName,
      retryCount,
      resumeFromByte);

  /// Create a copy of TransferModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$TransferModelImplCopyWith<_$TransferModelImpl> get copyWith =>
      __$$TransferModelImplCopyWithImpl<_$TransferModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$TransferModelImplToJson(
      this,
    );
  }
}

abstract class _TransferModel extends TransferModel {
  const factory _TransferModel(
      {required final String id,
      required final String filename,
      required final int fileSize,
      required final TransferDirection direction,
      final TransferStatus status,
      final int bytesTransferred,
      final double speedBps,
      final int etaSeconds,
      final DateTime? startedAt,
      final DateTime? completedAt,
      required final String localPath,
      required final String remotePath,
      final String? error,
      final String? remoteDeviceId,
      final String? remoteDeviceName,
      final int retryCount,
      final int? resumeFromByte}) = _$TransferModelImpl;
  const _TransferModel._() : super._();

  factory _TransferModel.fromJson(Map<String, dynamic> json) =
      _$TransferModelImpl.fromJson;

  @override
  String get id;
  @override
  String get filename;
  @override
  int get fileSize;
  @override
  TransferDirection get direction;
  @override
  TransferStatus get status;
  @override
  int get bytesTransferred;
  @override
  double get speedBps;
  @override
  int get etaSeconds;
  @override
  DateTime? get startedAt;
  @override
  DateTime? get completedAt;
  @override
  String get localPath;
  @override
  String get remotePath;
  @override
  String? get error;
  @override
  String? get remoteDeviceId;
  @override
  String? get remoteDeviceName;
  @override
  int get retryCount;
  @override
  int? get resumeFromByte;

  /// Create a copy of TransferModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$TransferModelImplCopyWith<_$TransferModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

TransferQueue _$TransferQueueFromJson(Map<String, dynamic> json) {
  return _TransferQueue.fromJson(json);
}

/// @nodoc
mixin _$TransferQueue {
  List<TransferModel> get transfers => throw _privateConstructorUsedError;
  int get activeCount => throw _privateConstructorUsedError;
  int get completedCount => throw _privateConstructorUsedError;
  int get failedCount => throw _privateConstructorUsedError;

  /// Serializes this TransferQueue to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of TransferQueue
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $TransferQueueCopyWith<TransferQueue> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $TransferQueueCopyWith<$Res> {
  factory $TransferQueueCopyWith(
          TransferQueue value, $Res Function(TransferQueue) then) =
      _$TransferQueueCopyWithImpl<$Res, TransferQueue>;
  @useResult
  $Res call(
      {List<TransferModel> transfers,
      int activeCount,
      int completedCount,
      int failedCount});
}

/// @nodoc
class _$TransferQueueCopyWithImpl<$Res, $Val extends TransferQueue>
    implements $TransferQueueCopyWith<$Res> {
  _$TransferQueueCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of TransferQueue
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? transfers = null,
    Object? activeCount = null,
    Object? completedCount = null,
    Object? failedCount = null,
  }) {
    return _then(_value.copyWith(
      transfers: null == transfers
          ? _value.transfers
          : transfers // ignore: cast_nullable_to_non_nullable
              as List<TransferModel>,
      activeCount: null == activeCount
          ? _value.activeCount
          : activeCount // ignore: cast_nullable_to_non_nullable
              as int,
      completedCount: null == completedCount
          ? _value.completedCount
          : completedCount // ignore: cast_nullable_to_non_nullable
              as int,
      failedCount: null == failedCount
          ? _value.failedCount
          : failedCount // ignore: cast_nullable_to_non_nullable
              as int,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$TransferQueueImplCopyWith<$Res>
    implements $TransferQueueCopyWith<$Res> {
  factory _$$TransferQueueImplCopyWith(
          _$TransferQueueImpl value, $Res Function(_$TransferQueueImpl) then) =
      __$$TransferQueueImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {List<TransferModel> transfers,
      int activeCount,
      int completedCount,
      int failedCount});
}

/// @nodoc
class __$$TransferQueueImplCopyWithImpl<$Res>
    extends _$TransferQueueCopyWithImpl<$Res, _$TransferQueueImpl>
    implements _$$TransferQueueImplCopyWith<$Res> {
  __$$TransferQueueImplCopyWithImpl(
      _$TransferQueueImpl _value, $Res Function(_$TransferQueueImpl) _then)
      : super(_value, _then);

  /// Create a copy of TransferQueue
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? transfers = null,
    Object? activeCount = null,
    Object? completedCount = null,
    Object? failedCount = null,
  }) {
    return _then(_$TransferQueueImpl(
      transfers: null == transfers
          ? _value._transfers
          : transfers // ignore: cast_nullable_to_non_nullable
              as List<TransferModel>,
      activeCount: null == activeCount
          ? _value.activeCount
          : activeCount // ignore: cast_nullable_to_non_nullable
              as int,
      completedCount: null == completedCount
          ? _value.completedCount
          : completedCount // ignore: cast_nullable_to_non_nullable
              as int,
      failedCount: null == failedCount
          ? _value.failedCount
          : failedCount // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$TransferQueueImpl implements _TransferQueue {
  const _$TransferQueueImpl(
      {required final List<TransferModel> transfers,
      this.activeCount = 0,
      this.completedCount = 0,
      this.failedCount = 0})
      : _transfers = transfers;

  factory _$TransferQueueImpl.fromJson(Map<String, dynamic> json) =>
      _$$TransferQueueImplFromJson(json);

  final List<TransferModel> _transfers;
  @override
  List<TransferModel> get transfers {
    if (_transfers is EqualUnmodifiableListView) return _transfers;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_transfers);
  }

  @override
  @JsonKey()
  final int activeCount;
  @override
  @JsonKey()
  final int completedCount;
  @override
  @JsonKey()
  final int failedCount;

  @override
  String toString() {
    return 'TransferQueue(transfers: $transfers, activeCount: $activeCount, completedCount: $completedCount, failedCount: $failedCount)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TransferQueueImpl &&
            const DeepCollectionEquality()
                .equals(other._transfers, _transfers) &&
            (identical(other.activeCount, activeCount) ||
                other.activeCount == activeCount) &&
            (identical(other.completedCount, completedCount) ||
                other.completedCount == completedCount) &&
            (identical(other.failedCount, failedCount) ||
                other.failedCount == failedCount));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      const DeepCollectionEquality().hash(_transfers),
      activeCount,
      completedCount,
      failedCount);

  /// Create a copy of TransferQueue
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$TransferQueueImplCopyWith<_$TransferQueueImpl> get copyWith =>
      __$$TransferQueueImplCopyWithImpl<_$TransferQueueImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$TransferQueueImplToJson(
      this,
    );
  }
}

abstract class _TransferQueue implements TransferQueue {
  const factory _TransferQueue(
      {required final List<TransferModel> transfers,
      final int activeCount,
      final int completedCount,
      final int failedCount}) = _$TransferQueueImpl;

  factory _TransferQueue.fromJson(Map<String, dynamic> json) =
      _$TransferQueueImpl.fromJson;

  @override
  List<TransferModel> get transfers;
  @override
  int get activeCount;
  @override
  int get completedCount;
  @override
  int get failedCount;

  /// Create a copy of TransferQueue
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$TransferQueueImplCopyWith<_$TransferQueueImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

TransferProgress _$TransferProgressFromJson(Map<String, dynamic> json) {
  return _TransferProgress.fromJson(json);
}

/// @nodoc
mixin _$TransferProgress {
  String get transferId => throw _privateConstructorUsedError;
  int get bytesTransferred => throw _privateConstructorUsedError;
  int get totalBytes => throw _privateConstructorUsedError;
  double get speedBps => throw _privateConstructorUsedError;

  /// Serializes this TransferProgress to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of TransferProgress
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $TransferProgressCopyWith<TransferProgress> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $TransferProgressCopyWith<$Res> {
  factory $TransferProgressCopyWith(
          TransferProgress value, $Res Function(TransferProgress) then) =
      _$TransferProgressCopyWithImpl<$Res, TransferProgress>;
  @useResult
  $Res call(
      {String transferId,
      int bytesTransferred,
      int totalBytes,
      double speedBps});
}

/// @nodoc
class _$TransferProgressCopyWithImpl<$Res, $Val extends TransferProgress>
    implements $TransferProgressCopyWith<$Res> {
  _$TransferProgressCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of TransferProgress
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? transferId = null,
    Object? bytesTransferred = null,
    Object? totalBytes = null,
    Object? speedBps = null,
  }) {
    return _then(_value.copyWith(
      transferId: null == transferId
          ? _value.transferId
          : transferId // ignore: cast_nullable_to_non_nullable
              as String,
      bytesTransferred: null == bytesTransferred
          ? _value.bytesTransferred
          : bytesTransferred // ignore: cast_nullable_to_non_nullable
              as int,
      totalBytes: null == totalBytes
          ? _value.totalBytes
          : totalBytes // ignore: cast_nullable_to_non_nullable
              as int,
      speedBps: null == speedBps
          ? _value.speedBps
          : speedBps // ignore: cast_nullable_to_non_nullable
              as double,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$TransferProgressImplCopyWith<$Res>
    implements $TransferProgressCopyWith<$Res> {
  factory _$$TransferProgressImplCopyWith(_$TransferProgressImpl value,
          $Res Function(_$TransferProgressImpl) then) =
      __$$TransferProgressImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String transferId,
      int bytesTransferred,
      int totalBytes,
      double speedBps});
}

/// @nodoc
class __$$TransferProgressImplCopyWithImpl<$Res>
    extends _$TransferProgressCopyWithImpl<$Res, _$TransferProgressImpl>
    implements _$$TransferProgressImplCopyWith<$Res> {
  __$$TransferProgressImplCopyWithImpl(_$TransferProgressImpl _value,
      $Res Function(_$TransferProgressImpl) _then)
      : super(_value, _then);

  /// Create a copy of TransferProgress
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? transferId = null,
    Object? bytesTransferred = null,
    Object? totalBytes = null,
    Object? speedBps = null,
  }) {
    return _then(_$TransferProgressImpl(
      transferId: null == transferId
          ? _value.transferId
          : transferId // ignore: cast_nullable_to_non_nullable
              as String,
      bytesTransferred: null == bytesTransferred
          ? _value.bytesTransferred
          : bytesTransferred // ignore: cast_nullable_to_non_nullable
              as int,
      totalBytes: null == totalBytes
          ? _value.totalBytes
          : totalBytes // ignore: cast_nullable_to_non_nullable
              as int,
      speedBps: null == speedBps
          ? _value.speedBps
          : speedBps // ignore: cast_nullable_to_non_nullable
              as double,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$TransferProgressImpl implements _TransferProgress {
  const _$TransferProgressImpl(
      {required this.transferId,
      required this.bytesTransferred,
      required this.totalBytes,
      required this.speedBps});

  factory _$TransferProgressImpl.fromJson(Map<String, dynamic> json) =>
      _$$TransferProgressImplFromJson(json);

  @override
  final String transferId;
  @override
  final int bytesTransferred;
  @override
  final int totalBytes;
  @override
  final double speedBps;

  @override
  String toString() {
    return 'TransferProgress(transferId: $transferId, bytesTransferred: $bytesTransferred, totalBytes: $totalBytes, speedBps: $speedBps)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TransferProgressImpl &&
            (identical(other.transferId, transferId) ||
                other.transferId == transferId) &&
            (identical(other.bytesTransferred, bytesTransferred) ||
                other.bytesTransferred == bytesTransferred) &&
            (identical(other.totalBytes, totalBytes) ||
                other.totalBytes == totalBytes) &&
            (identical(other.speedBps, speedBps) ||
                other.speedBps == speedBps));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType, transferId, bytesTransferred, totalBytes, speedBps);

  /// Create a copy of TransferProgress
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$TransferProgressImplCopyWith<_$TransferProgressImpl> get copyWith =>
      __$$TransferProgressImplCopyWithImpl<_$TransferProgressImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$TransferProgressImplToJson(
      this,
    );
  }
}

abstract class _TransferProgress implements TransferProgress {
  const factory _TransferProgress(
      {required final String transferId,
      required final int bytesTransferred,
      required final int totalBytes,
      required final double speedBps}) = _$TransferProgressImpl;

  factory _TransferProgress.fromJson(Map<String, dynamic> json) =
      _$TransferProgressImpl.fromJson;

  @override
  String get transferId;
  @override
  int get bytesTransferred;
  @override
  int get totalBytes;
  @override
  double get speedBps;

  /// Create a copy of TransferProgress
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$TransferProgressImplCopyWith<_$TransferProgressImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
