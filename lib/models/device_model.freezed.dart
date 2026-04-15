// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'device_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

DeviceModel _$DeviceModelFromJson(Map<String, dynamic> json) {
  return _DeviceModel.fromJson(json);
}

/// @nodoc
mixin _$DeviceModel {
  String get ip => throw _privateConstructorUsedError;
  String? get mac => throw _privateConstructorUsedError;
  String? get hostname => throw _privateConstructorUsedError;
  String? get vendor => throw _privateConstructorUsedError;
  int? get latencyMs => throw _privateConstructorUsedError;
  bool get isOnline => throw _privateConstructorUsedError;
  bool get isGateway => throw _privateConstructorUsedError;
  bool get isPaired => throw _privateConstructorUsedError;
  DateTime get lastSeenAt => throw _privateConstructorUsedError;
  List<int> get openPorts => throw _privateConstructorUsedError;
  int? get rxBytes => throw _privateConstructorUsedError;
  int? get txBytes => throw _privateConstructorUsedError;
  List<LatencyReading> get latencyHistory => throw _privateConstructorUsedError;
  String? get deviceId => throw _privateConstructorUsedError;
  String? get deviceType => throw _privateConstructorUsedError;

  /// Serializes this DeviceModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of DeviceModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $DeviceModelCopyWith<DeviceModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $DeviceModelCopyWith<$Res> {
  factory $DeviceModelCopyWith(
          DeviceModel value, $Res Function(DeviceModel) then) =
      _$DeviceModelCopyWithImpl<$Res, DeviceModel>;
  @useResult
  $Res call(
      {String ip,
      String? mac,
      String? hostname,
      String? vendor,
      int? latencyMs,
      bool isOnline,
      bool isGateway,
      bool isPaired,
      DateTime lastSeenAt,
      List<int> openPorts,
      int? rxBytes,
      int? txBytes,
      List<LatencyReading> latencyHistory,
      String? deviceId,
      String? deviceType});
}

/// @nodoc
class _$DeviceModelCopyWithImpl<$Res, $Val extends DeviceModel>
    implements $DeviceModelCopyWith<$Res> {
  _$DeviceModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of DeviceModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? ip = null,
    Object? mac = freezed,
    Object? hostname = freezed,
    Object? vendor = freezed,
    Object? latencyMs = freezed,
    Object? isOnline = null,
    Object? isGateway = null,
    Object? isPaired = null,
    Object? lastSeenAt = null,
    Object? openPorts = null,
    Object? rxBytes = freezed,
    Object? txBytes = freezed,
    Object? latencyHistory = null,
    Object? deviceId = freezed,
    Object? deviceType = freezed,
  }) {
    return _then(_value.copyWith(
      ip: null == ip
          ? _value.ip
          : ip // ignore: cast_nullable_to_non_nullable
              as String,
      mac: freezed == mac
          ? _value.mac
          : mac // ignore: cast_nullable_to_non_nullable
              as String?,
      hostname: freezed == hostname
          ? _value.hostname
          : hostname // ignore: cast_nullable_to_non_nullable
              as String?,
      vendor: freezed == vendor
          ? _value.vendor
          : vendor // ignore: cast_nullable_to_non_nullable
              as String?,
      latencyMs: freezed == latencyMs
          ? _value.latencyMs
          : latencyMs // ignore: cast_nullable_to_non_nullable
              as int?,
      isOnline: null == isOnline
          ? _value.isOnline
          : isOnline // ignore: cast_nullable_to_non_nullable
              as bool,
      isGateway: null == isGateway
          ? _value.isGateway
          : isGateway // ignore: cast_nullable_to_non_nullable
              as bool,
      isPaired: null == isPaired
          ? _value.isPaired
          : isPaired // ignore: cast_nullable_to_non_nullable
              as bool,
      lastSeenAt: null == lastSeenAt
          ? _value.lastSeenAt
          : lastSeenAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      openPorts: null == openPorts
          ? _value.openPorts
          : openPorts // ignore: cast_nullable_to_non_nullable
              as List<int>,
      rxBytes: freezed == rxBytes
          ? _value.rxBytes
          : rxBytes // ignore: cast_nullable_to_non_nullable
              as int?,
      txBytes: freezed == txBytes
          ? _value.txBytes
          : txBytes // ignore: cast_nullable_to_non_nullable
              as int?,
      latencyHistory: null == latencyHistory
          ? _value.latencyHistory
          : latencyHistory // ignore: cast_nullable_to_non_nullable
              as List<LatencyReading>,
      deviceId: freezed == deviceId
          ? _value.deviceId
          : deviceId // ignore: cast_nullable_to_non_nullable
              as String?,
      deviceType: freezed == deviceType
          ? _value.deviceType
          : deviceType // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$DeviceModelImplCopyWith<$Res>
    implements $DeviceModelCopyWith<$Res> {
  factory _$$DeviceModelImplCopyWith(
          _$DeviceModelImpl value, $Res Function(_$DeviceModelImpl) then) =
      __$$DeviceModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String ip,
      String? mac,
      String? hostname,
      String? vendor,
      int? latencyMs,
      bool isOnline,
      bool isGateway,
      bool isPaired,
      DateTime lastSeenAt,
      List<int> openPorts,
      int? rxBytes,
      int? txBytes,
      List<LatencyReading> latencyHistory,
      String? deviceId,
      String? deviceType});
}

/// @nodoc
class __$$DeviceModelImplCopyWithImpl<$Res>
    extends _$DeviceModelCopyWithImpl<$Res, _$DeviceModelImpl>
    implements _$$DeviceModelImplCopyWith<$Res> {
  __$$DeviceModelImplCopyWithImpl(
      _$DeviceModelImpl _value, $Res Function(_$DeviceModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of DeviceModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? ip = null,
    Object? mac = freezed,
    Object? hostname = freezed,
    Object? vendor = freezed,
    Object? latencyMs = freezed,
    Object? isOnline = null,
    Object? isGateway = null,
    Object? isPaired = null,
    Object? lastSeenAt = null,
    Object? openPorts = null,
    Object? rxBytes = freezed,
    Object? txBytes = freezed,
    Object? latencyHistory = null,
    Object? deviceId = freezed,
    Object? deviceType = freezed,
  }) {
    return _then(_$DeviceModelImpl(
      ip: null == ip
          ? _value.ip
          : ip // ignore: cast_nullable_to_non_nullable
              as String,
      mac: freezed == mac
          ? _value.mac
          : mac // ignore: cast_nullable_to_non_nullable
              as String?,
      hostname: freezed == hostname
          ? _value.hostname
          : hostname // ignore: cast_nullable_to_non_nullable
              as String?,
      vendor: freezed == vendor
          ? _value.vendor
          : vendor // ignore: cast_nullable_to_non_nullable
              as String?,
      latencyMs: freezed == latencyMs
          ? _value.latencyMs
          : latencyMs // ignore: cast_nullable_to_non_nullable
              as int?,
      isOnline: null == isOnline
          ? _value.isOnline
          : isOnline // ignore: cast_nullable_to_non_nullable
              as bool,
      isGateway: null == isGateway
          ? _value.isGateway
          : isGateway // ignore: cast_nullable_to_non_nullable
              as bool,
      isPaired: null == isPaired
          ? _value.isPaired
          : isPaired // ignore: cast_nullable_to_non_nullable
              as bool,
      lastSeenAt: null == lastSeenAt
          ? _value.lastSeenAt
          : lastSeenAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      openPorts: null == openPorts
          ? _value._openPorts
          : openPorts // ignore: cast_nullable_to_non_nullable
              as List<int>,
      rxBytes: freezed == rxBytes
          ? _value.rxBytes
          : rxBytes // ignore: cast_nullable_to_non_nullable
              as int?,
      txBytes: freezed == txBytes
          ? _value.txBytes
          : txBytes // ignore: cast_nullable_to_non_nullable
              as int?,
      latencyHistory: null == latencyHistory
          ? _value._latencyHistory
          : latencyHistory // ignore: cast_nullable_to_non_nullable
              as List<LatencyReading>,
      deviceId: freezed == deviceId
          ? _value.deviceId
          : deviceId // ignore: cast_nullable_to_non_nullable
              as String?,
      deviceType: freezed == deviceType
          ? _value.deviceType
          : deviceType // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$DeviceModelImpl extends _DeviceModel {
  const _$DeviceModelImpl(
      {required this.ip,
      this.mac,
      this.hostname,
      this.vendor,
      this.latencyMs,
      this.isOnline = true,
      this.isGateway = false,
      this.isPaired = false,
      required this.lastSeenAt,
      final List<int> openPorts = const [],
      this.rxBytes,
      this.txBytes,
      final List<LatencyReading> latencyHistory = const [],
      this.deviceId,
      this.deviceType})
      : _openPorts = openPorts,
        _latencyHistory = latencyHistory,
        super._();

  factory _$DeviceModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$DeviceModelImplFromJson(json);

  @override
  final String ip;
  @override
  final String? mac;
  @override
  final String? hostname;
  @override
  final String? vendor;
  @override
  final int? latencyMs;
  @override
  @JsonKey()
  final bool isOnline;
  @override
  @JsonKey()
  final bool isGateway;
  @override
  @JsonKey()
  final bool isPaired;
  @override
  final DateTime lastSeenAt;
  final List<int> _openPorts;
  @override
  @JsonKey()
  List<int> get openPorts {
    if (_openPorts is EqualUnmodifiableListView) return _openPorts;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_openPorts);
  }

  @override
  final int? rxBytes;
  @override
  final int? txBytes;
  final List<LatencyReading> _latencyHistory;
  @override
  @JsonKey()
  List<LatencyReading> get latencyHistory {
    if (_latencyHistory is EqualUnmodifiableListView) return _latencyHistory;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_latencyHistory);
  }

  @override
  final String? deviceId;
  @override
  final String? deviceType;

  @override
  String toString() {
    return 'DeviceModel(ip: $ip, mac: $mac, hostname: $hostname, vendor: $vendor, latencyMs: $latencyMs, isOnline: $isOnline, isGateway: $isGateway, isPaired: $isPaired, lastSeenAt: $lastSeenAt, openPorts: $openPorts, rxBytes: $rxBytes, txBytes: $txBytes, latencyHistory: $latencyHistory, deviceId: $deviceId, deviceType: $deviceType)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$DeviceModelImpl &&
            (identical(other.ip, ip) || other.ip == ip) &&
            (identical(other.mac, mac) || other.mac == mac) &&
            (identical(other.hostname, hostname) ||
                other.hostname == hostname) &&
            (identical(other.vendor, vendor) || other.vendor == vendor) &&
            (identical(other.latencyMs, latencyMs) ||
                other.latencyMs == latencyMs) &&
            (identical(other.isOnline, isOnline) ||
                other.isOnline == isOnline) &&
            (identical(other.isGateway, isGateway) ||
                other.isGateway == isGateway) &&
            (identical(other.isPaired, isPaired) ||
                other.isPaired == isPaired) &&
            (identical(other.lastSeenAt, lastSeenAt) ||
                other.lastSeenAt == lastSeenAt) &&
            const DeepCollectionEquality()
                .equals(other._openPorts, _openPorts) &&
            (identical(other.rxBytes, rxBytes) || other.rxBytes == rxBytes) &&
            (identical(other.txBytes, txBytes) || other.txBytes == txBytes) &&
            const DeepCollectionEquality()
                .equals(other._latencyHistory, _latencyHistory) &&
            (identical(other.deviceId, deviceId) ||
                other.deviceId == deviceId) &&
            (identical(other.deviceType, deviceType) ||
                other.deviceType == deviceType));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      ip,
      mac,
      hostname,
      vendor,
      latencyMs,
      isOnline,
      isGateway,
      isPaired,
      lastSeenAt,
      const DeepCollectionEquality().hash(_openPorts),
      rxBytes,
      txBytes,
      const DeepCollectionEquality().hash(_latencyHistory),
      deviceId,
      deviceType);

  /// Create a copy of DeviceModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$DeviceModelImplCopyWith<_$DeviceModelImpl> get copyWith =>
      __$$DeviceModelImplCopyWithImpl<_$DeviceModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$DeviceModelImplToJson(
      this,
    );
  }
}

abstract class _DeviceModel extends DeviceModel {
  const factory _DeviceModel(
      {required final String ip,
      final String? mac,
      final String? hostname,
      final String? vendor,
      final int? latencyMs,
      final bool isOnline,
      final bool isGateway,
      final bool isPaired,
      required final DateTime lastSeenAt,
      final List<int> openPorts,
      final int? rxBytes,
      final int? txBytes,
      final List<LatencyReading> latencyHistory,
      final String? deviceId,
      final String? deviceType}) = _$DeviceModelImpl;
  const _DeviceModel._() : super._();

  factory _DeviceModel.fromJson(Map<String, dynamic> json) =
      _$DeviceModelImpl.fromJson;

  @override
  String get ip;
  @override
  String? get mac;
  @override
  String? get hostname;
  @override
  String? get vendor;
  @override
  int? get latencyMs;
  @override
  bool get isOnline;
  @override
  bool get isGateway;
  @override
  bool get isPaired;
  @override
  DateTime get lastSeenAt;
  @override
  List<int> get openPorts;
  @override
  int? get rxBytes;
  @override
  int? get txBytes;
  @override
  List<LatencyReading> get latencyHistory;
  @override
  String? get deviceId;
  @override
  String? get deviceType;

  /// Create a copy of DeviceModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$DeviceModelImplCopyWith<_$DeviceModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

LatencyReading _$LatencyReadingFromJson(Map<String, dynamic> json) {
  return _LatencyReading.fromJson(json);
}

/// @nodoc
mixin _$LatencyReading {
  DateTime get timestamp => throw _privateConstructorUsedError;
  int get latencyMs => throw _privateConstructorUsedError;

  /// Serializes this LatencyReading to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of LatencyReading
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $LatencyReadingCopyWith<LatencyReading> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $LatencyReadingCopyWith<$Res> {
  factory $LatencyReadingCopyWith(
          LatencyReading value, $Res Function(LatencyReading) then) =
      _$LatencyReadingCopyWithImpl<$Res, LatencyReading>;
  @useResult
  $Res call({DateTime timestamp, int latencyMs});
}

/// @nodoc
class _$LatencyReadingCopyWithImpl<$Res, $Val extends LatencyReading>
    implements $LatencyReadingCopyWith<$Res> {
  _$LatencyReadingCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of LatencyReading
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? timestamp = null,
    Object? latencyMs = null,
  }) {
    return _then(_value.copyWith(
      timestamp: null == timestamp
          ? _value.timestamp
          : timestamp // ignore: cast_nullable_to_non_nullable
              as DateTime,
      latencyMs: null == latencyMs
          ? _value.latencyMs
          : latencyMs // ignore: cast_nullable_to_non_nullable
              as int,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$LatencyReadingImplCopyWith<$Res>
    implements $LatencyReadingCopyWith<$Res> {
  factory _$$LatencyReadingImplCopyWith(_$LatencyReadingImpl value,
          $Res Function(_$LatencyReadingImpl) then) =
      __$$LatencyReadingImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({DateTime timestamp, int latencyMs});
}

/// @nodoc
class __$$LatencyReadingImplCopyWithImpl<$Res>
    extends _$LatencyReadingCopyWithImpl<$Res, _$LatencyReadingImpl>
    implements _$$LatencyReadingImplCopyWith<$Res> {
  __$$LatencyReadingImplCopyWithImpl(
      _$LatencyReadingImpl _value, $Res Function(_$LatencyReadingImpl) _then)
      : super(_value, _then);

  /// Create a copy of LatencyReading
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? timestamp = null,
    Object? latencyMs = null,
  }) {
    return _then(_$LatencyReadingImpl(
      timestamp: null == timestamp
          ? _value.timestamp
          : timestamp // ignore: cast_nullable_to_non_nullable
              as DateTime,
      latencyMs: null == latencyMs
          ? _value.latencyMs
          : latencyMs // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$LatencyReadingImpl implements _LatencyReading {
  const _$LatencyReadingImpl(
      {required this.timestamp, required this.latencyMs});

  factory _$LatencyReadingImpl.fromJson(Map<String, dynamic> json) =>
      _$$LatencyReadingImplFromJson(json);

  @override
  final DateTime timestamp;
  @override
  final int latencyMs;

  @override
  String toString() {
    return 'LatencyReading(timestamp: $timestamp, latencyMs: $latencyMs)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$LatencyReadingImpl &&
            (identical(other.timestamp, timestamp) ||
                other.timestamp == timestamp) &&
            (identical(other.latencyMs, latencyMs) ||
                other.latencyMs == latencyMs));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, timestamp, latencyMs);

  /// Create a copy of LatencyReading
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$LatencyReadingImplCopyWith<_$LatencyReadingImpl> get copyWith =>
      __$$LatencyReadingImplCopyWithImpl<_$LatencyReadingImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$LatencyReadingImplToJson(
      this,
    );
  }
}

abstract class _LatencyReading implements LatencyReading {
  const factory _LatencyReading(
      {required final DateTime timestamp,
      required final int latencyMs}) = _$LatencyReadingImpl;

  factory _LatencyReading.fromJson(Map<String, dynamic> json) =
      _$LatencyReadingImpl.fromJson;

  @override
  DateTime get timestamp;
  @override
  int get latencyMs;

  /// Create a copy of LatencyReading
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$LatencyReadingImplCopyWith<_$LatencyReadingImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

RouterDevice _$RouterDeviceFromJson(Map<String, dynamic> json) {
  return _RouterDevice.fromJson(json);
}

/// @nodoc
mixin _$RouterDevice {
  String get mac => throw _privateConstructorUsedError;
  String get ip => throw _privateConstructorUsedError;
  String? get hostname => throw _privateConstructorUsedError;
  bool? get isBlocked => throw _privateConstructorUsedError;
  int? get rxBytes => throw _privateConstructorUsedError;
  int? get txBytes => throw _privateConstructorUsedError;
  DateTime? get connectedSince => throw _privateConstructorUsedError;

  /// Serializes this RouterDevice to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of RouterDevice
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $RouterDeviceCopyWith<RouterDevice> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $RouterDeviceCopyWith<$Res> {
  factory $RouterDeviceCopyWith(
          RouterDevice value, $Res Function(RouterDevice) then) =
      _$RouterDeviceCopyWithImpl<$Res, RouterDevice>;
  @useResult
  $Res call(
      {String mac,
      String ip,
      String? hostname,
      bool? isBlocked,
      int? rxBytes,
      int? txBytes,
      DateTime? connectedSince});
}

/// @nodoc
class _$RouterDeviceCopyWithImpl<$Res, $Val extends RouterDevice>
    implements $RouterDeviceCopyWith<$Res> {
  _$RouterDeviceCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of RouterDevice
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? mac = null,
    Object? ip = null,
    Object? hostname = freezed,
    Object? isBlocked = freezed,
    Object? rxBytes = freezed,
    Object? txBytes = freezed,
    Object? connectedSince = freezed,
  }) {
    return _then(_value.copyWith(
      mac: null == mac
          ? _value.mac
          : mac // ignore: cast_nullable_to_non_nullable
              as String,
      ip: null == ip
          ? _value.ip
          : ip // ignore: cast_nullable_to_non_nullable
              as String,
      hostname: freezed == hostname
          ? _value.hostname
          : hostname // ignore: cast_nullable_to_non_nullable
              as String?,
      isBlocked: freezed == isBlocked
          ? _value.isBlocked
          : isBlocked // ignore: cast_nullable_to_non_nullable
              as bool?,
      rxBytes: freezed == rxBytes
          ? _value.rxBytes
          : rxBytes // ignore: cast_nullable_to_non_nullable
              as int?,
      txBytes: freezed == txBytes
          ? _value.txBytes
          : txBytes // ignore: cast_nullable_to_non_nullable
              as int?,
      connectedSince: freezed == connectedSince
          ? _value.connectedSince
          : connectedSince // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$RouterDeviceImplCopyWith<$Res>
    implements $RouterDeviceCopyWith<$Res> {
  factory _$$RouterDeviceImplCopyWith(
          _$RouterDeviceImpl value, $Res Function(_$RouterDeviceImpl) then) =
      __$$RouterDeviceImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String mac,
      String ip,
      String? hostname,
      bool? isBlocked,
      int? rxBytes,
      int? txBytes,
      DateTime? connectedSince});
}

/// @nodoc
class __$$RouterDeviceImplCopyWithImpl<$Res>
    extends _$RouterDeviceCopyWithImpl<$Res, _$RouterDeviceImpl>
    implements _$$RouterDeviceImplCopyWith<$Res> {
  __$$RouterDeviceImplCopyWithImpl(
      _$RouterDeviceImpl _value, $Res Function(_$RouterDeviceImpl) _then)
      : super(_value, _then);

  /// Create a copy of RouterDevice
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? mac = null,
    Object? ip = null,
    Object? hostname = freezed,
    Object? isBlocked = freezed,
    Object? rxBytes = freezed,
    Object? txBytes = freezed,
    Object? connectedSince = freezed,
  }) {
    return _then(_$RouterDeviceImpl(
      mac: null == mac
          ? _value.mac
          : mac // ignore: cast_nullable_to_non_nullable
              as String,
      ip: null == ip
          ? _value.ip
          : ip // ignore: cast_nullable_to_non_nullable
              as String,
      hostname: freezed == hostname
          ? _value.hostname
          : hostname // ignore: cast_nullable_to_non_nullable
              as String?,
      isBlocked: freezed == isBlocked
          ? _value.isBlocked
          : isBlocked // ignore: cast_nullable_to_non_nullable
              as bool?,
      rxBytes: freezed == rxBytes
          ? _value.rxBytes
          : rxBytes // ignore: cast_nullable_to_non_nullable
              as int?,
      txBytes: freezed == txBytes
          ? _value.txBytes
          : txBytes // ignore: cast_nullable_to_non_nullable
              as int?,
      connectedSince: freezed == connectedSince
          ? _value.connectedSince
          : connectedSince // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$RouterDeviceImpl implements _RouterDevice {
  const _$RouterDeviceImpl(
      {required this.mac,
      required this.ip,
      this.hostname,
      this.isBlocked,
      this.rxBytes,
      this.txBytes,
      this.connectedSince});

  factory _$RouterDeviceImpl.fromJson(Map<String, dynamic> json) =>
      _$$RouterDeviceImplFromJson(json);

  @override
  final String mac;
  @override
  final String ip;
  @override
  final String? hostname;
  @override
  final bool? isBlocked;
  @override
  final int? rxBytes;
  @override
  final int? txBytes;
  @override
  final DateTime? connectedSince;

  @override
  String toString() {
    return 'RouterDevice(mac: $mac, ip: $ip, hostname: $hostname, isBlocked: $isBlocked, rxBytes: $rxBytes, txBytes: $txBytes, connectedSince: $connectedSince)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$RouterDeviceImpl &&
            (identical(other.mac, mac) || other.mac == mac) &&
            (identical(other.ip, ip) || other.ip == ip) &&
            (identical(other.hostname, hostname) ||
                other.hostname == hostname) &&
            (identical(other.isBlocked, isBlocked) ||
                other.isBlocked == isBlocked) &&
            (identical(other.rxBytes, rxBytes) || other.rxBytes == rxBytes) &&
            (identical(other.txBytes, txBytes) || other.txBytes == txBytes) &&
            (identical(other.connectedSince, connectedSince) ||
                other.connectedSince == connectedSince));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, mac, ip, hostname, isBlocked,
      rxBytes, txBytes, connectedSince);

  /// Create a copy of RouterDevice
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$RouterDeviceImplCopyWith<_$RouterDeviceImpl> get copyWith =>
      __$$RouterDeviceImplCopyWithImpl<_$RouterDeviceImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$RouterDeviceImplToJson(
      this,
    );
  }
}

abstract class _RouterDevice implements RouterDevice {
  const factory _RouterDevice(
      {required final String mac,
      required final String ip,
      final String? hostname,
      final bool? isBlocked,
      final int? rxBytes,
      final int? txBytes,
      final DateTime? connectedSince}) = _$RouterDeviceImpl;

  factory _RouterDevice.fromJson(Map<String, dynamic> json) =
      _$RouterDeviceImpl.fromJson;

  @override
  String get mac;
  @override
  String get ip;
  @override
  String? get hostname;
  @override
  bool? get isBlocked;
  @override
  int? get rxBytes;
  @override
  int? get txBytes;
  @override
  DateTime? get connectedSince;

  /// Create a copy of RouterDevice
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$RouterDeviceImplCopyWith<_$RouterDeviceImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
