// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'network_stats_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

NetworkStats _$NetworkStatsFromJson(Map<String, dynamic> json) {
  return _NetworkStats.fromJson(json);
}

/// @nodoc
mixin _$NetworkStats {
  DateTime get timestamp => throw _privateConstructorUsedError;
  int get totalRxBytes => throw _privateConstructorUsedError;
  int get totalTxBytes => throw _privateConstructorUsedError;
  int get mobileRxBytes => throw _privateConstructorUsedError;
  int get mobileTxBytes => throw _privateConstructorUsedError;
  int get wifiRxBytes => throw _privateConstructorUsedError;
  int get wifiTxBytes => throw _privateConstructorUsedError;
  double get wifiRxBps => throw _privateConstructorUsedError;
  double get wifiTxBps => throw _privateConstructorUsedError;
  String? get ssid => throw _privateConstructorUsedError;
  String? get gatewayIp => throw _privateConstructorUsedError;
  String? get deviceIp => throw _privateConstructorUsedError;
  int? get signalStrength => throw _privateConstructorUsedError;
  List<BandwidthHistoryPoint> get history => throw _privateConstructorUsedError;

  /// Serializes this NetworkStats to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of NetworkStats
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $NetworkStatsCopyWith<NetworkStats> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $NetworkStatsCopyWith<$Res> {
  factory $NetworkStatsCopyWith(
          NetworkStats value, $Res Function(NetworkStats) then) =
      _$NetworkStatsCopyWithImpl<$Res, NetworkStats>;
  @useResult
  $Res call(
      {DateTime timestamp,
      int totalRxBytes,
      int totalTxBytes,
      int mobileRxBytes,
      int mobileTxBytes,
      int wifiRxBytes,
      int wifiTxBytes,
      double wifiRxBps,
      double wifiTxBps,
      String? ssid,
      String? gatewayIp,
      String? deviceIp,
      int? signalStrength,
      List<BandwidthHistoryPoint> history});
}

/// @nodoc
class _$NetworkStatsCopyWithImpl<$Res, $Val extends NetworkStats>
    implements $NetworkStatsCopyWith<$Res> {
  _$NetworkStatsCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of NetworkStats
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? timestamp = null,
    Object? totalRxBytes = null,
    Object? totalTxBytes = null,
    Object? mobileRxBytes = null,
    Object? mobileTxBytes = null,
    Object? wifiRxBytes = null,
    Object? wifiTxBytes = null,
    Object? wifiRxBps = null,
    Object? wifiTxBps = null,
    Object? ssid = freezed,
    Object? gatewayIp = freezed,
    Object? deviceIp = freezed,
    Object? signalStrength = freezed,
    Object? history = null,
  }) {
    return _then(_value.copyWith(
      timestamp: null == timestamp
          ? _value.timestamp
          : timestamp // ignore: cast_nullable_to_non_nullable
              as DateTime,
      totalRxBytes: null == totalRxBytes
          ? _value.totalRxBytes
          : totalRxBytes // ignore: cast_nullable_to_non_nullable
              as int,
      totalTxBytes: null == totalTxBytes
          ? _value.totalTxBytes
          : totalTxBytes // ignore: cast_nullable_to_non_nullable
              as int,
      mobileRxBytes: null == mobileRxBytes
          ? _value.mobileRxBytes
          : mobileRxBytes // ignore: cast_nullable_to_non_nullable
              as int,
      mobileTxBytes: null == mobileTxBytes
          ? _value.mobileTxBytes
          : mobileTxBytes // ignore: cast_nullable_to_non_nullable
              as int,
      wifiRxBytes: null == wifiRxBytes
          ? _value.wifiRxBytes
          : wifiRxBytes // ignore: cast_nullable_to_non_nullable
              as int,
      wifiTxBytes: null == wifiTxBytes
          ? _value.wifiTxBytes
          : wifiTxBytes // ignore: cast_nullable_to_non_nullable
              as int,
      wifiRxBps: null == wifiRxBps
          ? _value.wifiRxBps
          : wifiRxBps // ignore: cast_nullable_to_non_nullable
              as double,
      wifiTxBps: null == wifiTxBps
          ? _value.wifiTxBps
          : wifiTxBps // ignore: cast_nullable_to_non_nullable
              as double,
      ssid: freezed == ssid
          ? _value.ssid
          : ssid // ignore: cast_nullable_to_non_nullable
              as String?,
      gatewayIp: freezed == gatewayIp
          ? _value.gatewayIp
          : gatewayIp // ignore: cast_nullable_to_non_nullable
              as String?,
      deviceIp: freezed == deviceIp
          ? _value.deviceIp
          : deviceIp // ignore: cast_nullable_to_non_nullable
              as String?,
      signalStrength: freezed == signalStrength
          ? _value.signalStrength
          : signalStrength // ignore: cast_nullable_to_non_nullable
              as int?,
      history: null == history
          ? _value.history
          : history // ignore: cast_nullable_to_non_nullable
              as List<BandwidthHistoryPoint>,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$NetworkStatsImplCopyWith<$Res>
    implements $NetworkStatsCopyWith<$Res> {
  factory _$$NetworkStatsImplCopyWith(
          _$NetworkStatsImpl value, $Res Function(_$NetworkStatsImpl) then) =
      __$$NetworkStatsImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {DateTime timestamp,
      int totalRxBytes,
      int totalTxBytes,
      int mobileRxBytes,
      int mobileTxBytes,
      int wifiRxBytes,
      int wifiTxBytes,
      double wifiRxBps,
      double wifiTxBps,
      String? ssid,
      String? gatewayIp,
      String? deviceIp,
      int? signalStrength,
      List<BandwidthHistoryPoint> history});
}

/// @nodoc
class __$$NetworkStatsImplCopyWithImpl<$Res>
    extends _$NetworkStatsCopyWithImpl<$Res, _$NetworkStatsImpl>
    implements _$$NetworkStatsImplCopyWith<$Res> {
  __$$NetworkStatsImplCopyWithImpl(
      _$NetworkStatsImpl _value, $Res Function(_$NetworkStatsImpl) _then)
      : super(_value, _then);

  /// Create a copy of NetworkStats
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? timestamp = null,
    Object? totalRxBytes = null,
    Object? totalTxBytes = null,
    Object? mobileRxBytes = null,
    Object? mobileTxBytes = null,
    Object? wifiRxBytes = null,
    Object? wifiTxBytes = null,
    Object? wifiRxBps = null,
    Object? wifiTxBps = null,
    Object? ssid = freezed,
    Object? gatewayIp = freezed,
    Object? deviceIp = freezed,
    Object? signalStrength = freezed,
    Object? history = null,
  }) {
    return _then(_$NetworkStatsImpl(
      timestamp: null == timestamp
          ? _value.timestamp
          : timestamp // ignore: cast_nullable_to_non_nullable
              as DateTime,
      totalRxBytes: null == totalRxBytes
          ? _value.totalRxBytes
          : totalRxBytes // ignore: cast_nullable_to_non_nullable
              as int,
      totalTxBytes: null == totalTxBytes
          ? _value.totalTxBytes
          : totalTxBytes // ignore: cast_nullable_to_non_nullable
              as int,
      mobileRxBytes: null == mobileRxBytes
          ? _value.mobileRxBytes
          : mobileRxBytes // ignore: cast_nullable_to_non_nullable
              as int,
      mobileTxBytes: null == mobileTxBytes
          ? _value.mobileTxBytes
          : mobileTxBytes // ignore: cast_nullable_to_non_nullable
              as int,
      wifiRxBytes: null == wifiRxBytes
          ? _value.wifiRxBytes
          : wifiRxBytes // ignore: cast_nullable_to_non_nullable
              as int,
      wifiTxBytes: null == wifiTxBytes
          ? _value.wifiTxBytes
          : wifiTxBytes // ignore: cast_nullable_to_non_nullable
              as int,
      wifiRxBps: null == wifiRxBps
          ? _value.wifiRxBps
          : wifiRxBps // ignore: cast_nullable_to_non_nullable
              as double,
      wifiTxBps: null == wifiTxBps
          ? _value.wifiTxBps
          : wifiTxBps // ignore: cast_nullable_to_non_nullable
              as double,
      ssid: freezed == ssid
          ? _value.ssid
          : ssid // ignore: cast_nullable_to_non_nullable
              as String?,
      gatewayIp: freezed == gatewayIp
          ? _value.gatewayIp
          : gatewayIp // ignore: cast_nullable_to_non_nullable
              as String?,
      deviceIp: freezed == deviceIp
          ? _value.deviceIp
          : deviceIp // ignore: cast_nullable_to_non_nullable
              as String?,
      signalStrength: freezed == signalStrength
          ? _value.signalStrength
          : signalStrength // ignore: cast_nullable_to_non_nullable
              as int?,
      history: null == history
          ? _value._history
          : history // ignore: cast_nullable_to_non_nullable
              as List<BandwidthHistoryPoint>,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$NetworkStatsImpl extends _NetworkStats {
  const _$NetworkStatsImpl(
      {required this.timestamp,
      required this.totalRxBytes,
      required this.totalTxBytes,
      required this.mobileRxBytes,
      required this.mobileTxBytes,
      required this.wifiRxBytes,
      required this.wifiTxBytes,
      required this.wifiRxBps,
      required this.wifiTxBps,
      this.ssid,
      this.gatewayIp,
      this.deviceIp,
      this.signalStrength,
      final List<BandwidthHistoryPoint> history = const []})
      : _history = history,
        super._();

  factory _$NetworkStatsImpl.fromJson(Map<String, dynamic> json) =>
      _$$NetworkStatsImplFromJson(json);

  @override
  final DateTime timestamp;
  @override
  final int totalRxBytes;
  @override
  final int totalTxBytes;
  @override
  final int mobileRxBytes;
  @override
  final int mobileTxBytes;
  @override
  final int wifiRxBytes;
  @override
  final int wifiTxBytes;
  @override
  final double wifiRxBps;
  @override
  final double wifiTxBps;
  @override
  final String? ssid;
  @override
  final String? gatewayIp;
  @override
  final String? deviceIp;
  @override
  final int? signalStrength;
  final List<BandwidthHistoryPoint> _history;
  @override
  @JsonKey()
  List<BandwidthHistoryPoint> get history {
    if (_history is EqualUnmodifiableListView) return _history;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_history);
  }

  @override
  String toString() {
    return 'NetworkStats(timestamp: $timestamp, totalRxBytes: $totalRxBytes, totalTxBytes: $totalTxBytes, mobileRxBytes: $mobileRxBytes, mobileTxBytes: $mobileTxBytes, wifiRxBytes: $wifiRxBytes, wifiTxBytes: $wifiTxBytes, wifiRxBps: $wifiRxBps, wifiTxBps: $wifiTxBps, ssid: $ssid, gatewayIp: $gatewayIp, deviceIp: $deviceIp, signalStrength: $signalStrength, history: $history)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$NetworkStatsImpl &&
            (identical(other.timestamp, timestamp) ||
                other.timestamp == timestamp) &&
            (identical(other.totalRxBytes, totalRxBytes) ||
                other.totalRxBytes == totalRxBytes) &&
            (identical(other.totalTxBytes, totalTxBytes) ||
                other.totalTxBytes == totalTxBytes) &&
            (identical(other.mobileRxBytes, mobileRxBytes) ||
                other.mobileRxBytes == mobileRxBytes) &&
            (identical(other.mobileTxBytes, mobileTxBytes) ||
                other.mobileTxBytes == mobileTxBytes) &&
            (identical(other.wifiRxBytes, wifiRxBytes) ||
                other.wifiRxBytes == wifiRxBytes) &&
            (identical(other.wifiTxBytes, wifiTxBytes) ||
                other.wifiTxBytes == wifiTxBytes) &&
            (identical(other.wifiRxBps, wifiRxBps) ||
                other.wifiRxBps == wifiRxBps) &&
            (identical(other.wifiTxBps, wifiTxBps) ||
                other.wifiTxBps == wifiTxBps) &&
            (identical(other.ssid, ssid) || other.ssid == ssid) &&
            (identical(other.gatewayIp, gatewayIp) ||
                other.gatewayIp == gatewayIp) &&
            (identical(other.deviceIp, deviceIp) ||
                other.deviceIp == deviceIp) &&
            (identical(other.signalStrength, signalStrength) ||
                other.signalStrength == signalStrength) &&
            const DeepCollectionEquality().equals(other._history, _history));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      timestamp,
      totalRxBytes,
      totalTxBytes,
      mobileRxBytes,
      mobileTxBytes,
      wifiRxBytes,
      wifiTxBytes,
      wifiRxBps,
      wifiTxBps,
      ssid,
      gatewayIp,
      deviceIp,
      signalStrength,
      const DeepCollectionEquality().hash(_history));

  /// Create a copy of NetworkStats
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$NetworkStatsImplCopyWith<_$NetworkStatsImpl> get copyWith =>
      __$$NetworkStatsImplCopyWithImpl<_$NetworkStatsImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$NetworkStatsImplToJson(
      this,
    );
  }
}

abstract class _NetworkStats extends NetworkStats {
  const factory _NetworkStats(
      {required final DateTime timestamp,
      required final int totalRxBytes,
      required final int totalTxBytes,
      required final int mobileRxBytes,
      required final int mobileTxBytes,
      required final int wifiRxBytes,
      required final int wifiTxBytes,
      required final double wifiRxBps,
      required final double wifiTxBps,
      final String? ssid,
      final String? gatewayIp,
      final String? deviceIp,
      final int? signalStrength,
      final List<BandwidthHistoryPoint> history}) = _$NetworkStatsImpl;
  const _NetworkStats._() : super._();

  factory _NetworkStats.fromJson(Map<String, dynamic> json) =
      _$NetworkStatsImpl.fromJson;

  @override
  DateTime get timestamp;
  @override
  int get totalRxBytes;
  @override
  int get totalTxBytes;
  @override
  int get mobileRxBytes;
  @override
  int get mobileTxBytes;
  @override
  int get wifiRxBytes;
  @override
  int get wifiTxBytes;
  @override
  double get wifiRxBps;
  @override
  double get wifiTxBps;
  @override
  String? get ssid;
  @override
  String? get gatewayIp;
  @override
  String? get deviceIp;
  @override
  int? get signalStrength;
  @override
  List<BandwidthHistoryPoint> get history;

  /// Create a copy of NetworkStats
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$NetworkStatsImplCopyWith<_$NetworkStatsImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

BandwidthHistoryPoint _$BandwidthHistoryPointFromJson(
    Map<String, dynamic> json) {
  return _BandwidthHistoryPoint.fromJson(json);
}

/// @nodoc
mixin _$BandwidthHistoryPoint {
  DateTime get timestamp => throw _privateConstructorUsedError;
  double get rxBps => throw _privateConstructorUsedError;
  double get txBps => throw _privateConstructorUsedError;

  /// Serializes this BandwidthHistoryPoint to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of BandwidthHistoryPoint
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $BandwidthHistoryPointCopyWith<BandwidthHistoryPoint> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $BandwidthHistoryPointCopyWith<$Res> {
  factory $BandwidthHistoryPointCopyWith(BandwidthHistoryPoint value,
          $Res Function(BandwidthHistoryPoint) then) =
      _$BandwidthHistoryPointCopyWithImpl<$Res, BandwidthHistoryPoint>;
  @useResult
  $Res call({DateTime timestamp, double rxBps, double txBps});
}

/// @nodoc
class _$BandwidthHistoryPointCopyWithImpl<$Res,
        $Val extends BandwidthHistoryPoint>
    implements $BandwidthHistoryPointCopyWith<$Res> {
  _$BandwidthHistoryPointCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of BandwidthHistoryPoint
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? timestamp = null,
    Object? rxBps = null,
    Object? txBps = null,
  }) {
    return _then(_value.copyWith(
      timestamp: null == timestamp
          ? _value.timestamp
          : timestamp // ignore: cast_nullable_to_non_nullable
              as DateTime,
      rxBps: null == rxBps
          ? _value.rxBps
          : rxBps // ignore: cast_nullable_to_non_nullable
              as double,
      txBps: null == txBps
          ? _value.txBps
          : txBps // ignore: cast_nullable_to_non_nullable
              as double,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$BandwidthHistoryPointImplCopyWith<$Res>
    implements $BandwidthHistoryPointCopyWith<$Res> {
  factory _$$BandwidthHistoryPointImplCopyWith(
          _$BandwidthHistoryPointImpl value,
          $Res Function(_$BandwidthHistoryPointImpl) then) =
      __$$BandwidthHistoryPointImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({DateTime timestamp, double rxBps, double txBps});
}

/// @nodoc
class __$$BandwidthHistoryPointImplCopyWithImpl<$Res>
    extends _$BandwidthHistoryPointCopyWithImpl<$Res,
        _$BandwidthHistoryPointImpl>
    implements _$$BandwidthHistoryPointImplCopyWith<$Res> {
  __$$BandwidthHistoryPointImplCopyWithImpl(_$BandwidthHistoryPointImpl _value,
      $Res Function(_$BandwidthHistoryPointImpl) _then)
      : super(_value, _then);

  /// Create a copy of BandwidthHistoryPoint
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? timestamp = null,
    Object? rxBps = null,
    Object? txBps = null,
  }) {
    return _then(_$BandwidthHistoryPointImpl(
      timestamp: null == timestamp
          ? _value.timestamp
          : timestamp // ignore: cast_nullable_to_non_nullable
              as DateTime,
      rxBps: null == rxBps
          ? _value.rxBps
          : rxBps // ignore: cast_nullable_to_non_nullable
              as double,
      txBps: null == txBps
          ? _value.txBps
          : txBps // ignore: cast_nullable_to_non_nullable
              as double,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$BandwidthHistoryPointImpl implements _BandwidthHistoryPoint {
  const _$BandwidthHistoryPointImpl(
      {required this.timestamp, required this.rxBps, required this.txBps});

  factory _$BandwidthHistoryPointImpl.fromJson(Map<String, dynamic> json) =>
      _$$BandwidthHistoryPointImplFromJson(json);

  @override
  final DateTime timestamp;
  @override
  final double rxBps;
  @override
  final double txBps;

  @override
  String toString() {
    return 'BandwidthHistoryPoint(timestamp: $timestamp, rxBps: $rxBps, txBps: $txBps)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$BandwidthHistoryPointImpl &&
            (identical(other.timestamp, timestamp) ||
                other.timestamp == timestamp) &&
            (identical(other.rxBps, rxBps) || other.rxBps == rxBps) &&
            (identical(other.txBps, txBps) || other.txBps == txBps));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, timestamp, rxBps, txBps);

  /// Create a copy of BandwidthHistoryPoint
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$BandwidthHistoryPointImplCopyWith<_$BandwidthHistoryPointImpl>
      get copyWith => __$$BandwidthHistoryPointImplCopyWithImpl<
          _$BandwidthHistoryPointImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$BandwidthHistoryPointImplToJson(
      this,
    );
  }
}

abstract class _BandwidthHistoryPoint implements BandwidthHistoryPoint {
  const factory _BandwidthHistoryPoint(
      {required final DateTime timestamp,
      required final double rxBps,
      required final double txBps}) = _$BandwidthHistoryPointImpl;

  factory _BandwidthHistoryPoint.fromJson(Map<String, dynamic> json) =
      _$BandwidthHistoryPointImpl.fromJson;

  @override
  DateTime get timestamp;
  @override
  double get rxBps;
  @override
  double get txBps;

  /// Create a copy of BandwidthHistoryPoint
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$BandwidthHistoryPointImplCopyWith<_$BandwidthHistoryPointImpl>
      get copyWith => throw _privateConstructorUsedError;
}

SpeedTestResult _$SpeedTestResultFromJson(Map<String, dynamic> json) {
  return _SpeedTestResult.fromJson(json);
}

/// @nodoc
mixin _$SpeedTestResult {
  DateTime get timestamp => throw _privateConstructorUsedError;
  double get downloadSpeedMbps => throw _privateConstructorUsedError;
  double get uploadSpeedMbps => throw _privateConstructorUsedError;
  int get pingMs => throw _privateConstructorUsedError;
  int get jitterMs => throw _privateConstructorUsedError;
  String? get serverLocation => throw _privateConstructorUsedError;
  String? get isp => throw _privateConstructorUsedError;

  /// Serializes this SpeedTestResult to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of SpeedTestResult
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $SpeedTestResultCopyWith<SpeedTestResult> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SpeedTestResultCopyWith<$Res> {
  factory $SpeedTestResultCopyWith(
          SpeedTestResult value, $Res Function(SpeedTestResult) then) =
      _$SpeedTestResultCopyWithImpl<$Res, SpeedTestResult>;
  @useResult
  $Res call(
      {DateTime timestamp,
      double downloadSpeedMbps,
      double uploadSpeedMbps,
      int pingMs,
      int jitterMs,
      String? serverLocation,
      String? isp});
}

/// @nodoc
class _$SpeedTestResultCopyWithImpl<$Res, $Val extends SpeedTestResult>
    implements $SpeedTestResultCopyWith<$Res> {
  _$SpeedTestResultCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of SpeedTestResult
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? timestamp = null,
    Object? downloadSpeedMbps = null,
    Object? uploadSpeedMbps = null,
    Object? pingMs = null,
    Object? jitterMs = null,
    Object? serverLocation = freezed,
    Object? isp = freezed,
  }) {
    return _then(_value.copyWith(
      timestamp: null == timestamp
          ? _value.timestamp
          : timestamp // ignore: cast_nullable_to_non_nullable
              as DateTime,
      downloadSpeedMbps: null == downloadSpeedMbps
          ? _value.downloadSpeedMbps
          : downloadSpeedMbps // ignore: cast_nullable_to_non_nullable
              as double,
      uploadSpeedMbps: null == uploadSpeedMbps
          ? _value.uploadSpeedMbps
          : uploadSpeedMbps // ignore: cast_nullable_to_non_nullable
              as double,
      pingMs: null == pingMs
          ? _value.pingMs
          : pingMs // ignore: cast_nullable_to_non_nullable
              as int,
      jitterMs: null == jitterMs
          ? _value.jitterMs
          : jitterMs // ignore: cast_nullable_to_non_nullable
              as int,
      serverLocation: freezed == serverLocation
          ? _value.serverLocation
          : serverLocation // ignore: cast_nullable_to_non_nullable
              as String?,
      isp: freezed == isp
          ? _value.isp
          : isp // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$SpeedTestResultImplCopyWith<$Res>
    implements $SpeedTestResultCopyWith<$Res> {
  factory _$$SpeedTestResultImplCopyWith(_$SpeedTestResultImpl value,
          $Res Function(_$SpeedTestResultImpl) then) =
      __$$SpeedTestResultImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {DateTime timestamp,
      double downloadSpeedMbps,
      double uploadSpeedMbps,
      int pingMs,
      int jitterMs,
      String? serverLocation,
      String? isp});
}

/// @nodoc
class __$$SpeedTestResultImplCopyWithImpl<$Res>
    extends _$SpeedTestResultCopyWithImpl<$Res, _$SpeedTestResultImpl>
    implements _$$SpeedTestResultImplCopyWith<$Res> {
  __$$SpeedTestResultImplCopyWithImpl(
      _$SpeedTestResultImpl _value, $Res Function(_$SpeedTestResultImpl) _then)
      : super(_value, _then);

  /// Create a copy of SpeedTestResult
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? timestamp = null,
    Object? downloadSpeedMbps = null,
    Object? uploadSpeedMbps = null,
    Object? pingMs = null,
    Object? jitterMs = null,
    Object? serverLocation = freezed,
    Object? isp = freezed,
  }) {
    return _then(_$SpeedTestResultImpl(
      timestamp: null == timestamp
          ? _value.timestamp
          : timestamp // ignore: cast_nullable_to_non_nullable
              as DateTime,
      downloadSpeedMbps: null == downloadSpeedMbps
          ? _value.downloadSpeedMbps
          : downloadSpeedMbps // ignore: cast_nullable_to_non_nullable
              as double,
      uploadSpeedMbps: null == uploadSpeedMbps
          ? _value.uploadSpeedMbps
          : uploadSpeedMbps // ignore: cast_nullable_to_non_nullable
              as double,
      pingMs: null == pingMs
          ? _value.pingMs
          : pingMs // ignore: cast_nullable_to_non_nullable
              as int,
      jitterMs: null == jitterMs
          ? _value.jitterMs
          : jitterMs // ignore: cast_nullable_to_non_nullable
              as int,
      serverLocation: freezed == serverLocation
          ? _value.serverLocation
          : serverLocation // ignore: cast_nullable_to_non_nullable
              as String?,
      isp: freezed == isp
          ? _value.isp
          : isp // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$SpeedTestResultImpl extends _SpeedTestResult {
  const _$SpeedTestResultImpl(
      {required this.timestamp,
      required this.downloadSpeedMbps,
      required this.uploadSpeedMbps,
      required this.pingMs,
      required this.jitterMs,
      this.serverLocation,
      this.isp})
      : super._();

  factory _$SpeedTestResultImpl.fromJson(Map<String, dynamic> json) =>
      _$$SpeedTestResultImplFromJson(json);

  @override
  final DateTime timestamp;
  @override
  final double downloadSpeedMbps;
  @override
  final double uploadSpeedMbps;
  @override
  final int pingMs;
  @override
  final int jitterMs;
  @override
  final String? serverLocation;
  @override
  final String? isp;

  @override
  String toString() {
    return 'SpeedTestResult(timestamp: $timestamp, downloadSpeedMbps: $downloadSpeedMbps, uploadSpeedMbps: $uploadSpeedMbps, pingMs: $pingMs, jitterMs: $jitterMs, serverLocation: $serverLocation, isp: $isp)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SpeedTestResultImpl &&
            (identical(other.timestamp, timestamp) ||
                other.timestamp == timestamp) &&
            (identical(other.downloadSpeedMbps, downloadSpeedMbps) ||
                other.downloadSpeedMbps == downloadSpeedMbps) &&
            (identical(other.uploadSpeedMbps, uploadSpeedMbps) ||
                other.uploadSpeedMbps == uploadSpeedMbps) &&
            (identical(other.pingMs, pingMs) || other.pingMs == pingMs) &&
            (identical(other.jitterMs, jitterMs) ||
                other.jitterMs == jitterMs) &&
            (identical(other.serverLocation, serverLocation) ||
                other.serverLocation == serverLocation) &&
            (identical(other.isp, isp) || other.isp == isp));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, timestamp, downloadSpeedMbps,
      uploadSpeedMbps, pingMs, jitterMs, serverLocation, isp);

  /// Create a copy of SpeedTestResult
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SpeedTestResultImplCopyWith<_$SpeedTestResultImpl> get copyWith =>
      __$$SpeedTestResultImplCopyWithImpl<_$SpeedTestResultImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$SpeedTestResultImplToJson(
      this,
    );
  }
}

abstract class _SpeedTestResult extends SpeedTestResult {
  const factory _SpeedTestResult(
      {required final DateTime timestamp,
      required final double downloadSpeedMbps,
      required final double uploadSpeedMbps,
      required final int pingMs,
      required final int jitterMs,
      final String? serverLocation,
      final String? isp}) = _$SpeedTestResultImpl;
  const _SpeedTestResult._() : super._();

  factory _SpeedTestResult.fromJson(Map<String, dynamic> json) =
      _$SpeedTestResultImpl.fromJson;

  @override
  DateTime get timestamp;
  @override
  double get downloadSpeedMbps;
  @override
  double get uploadSpeedMbps;
  @override
  int get pingMs;
  @override
  int get jitterMs;
  @override
  String? get serverLocation;
  @override
  String? get isp;

  /// Create a copy of SpeedTestResult
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SpeedTestResultImplCopyWith<_$SpeedTestResultImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

RouterStats _$RouterStatsFromJson(Map<String, dynamic> json) {
  return _RouterStats.fromJson(json);
}

/// @nodoc
mixin _$RouterStats {
  String get uptime => throw _privateConstructorUsedError;
  String? get wanIp => throw _privateConstructorUsedError;
  List<String>? get dnsServers => throw _privateConstructorUsedError;
  String? get firmwareVersion => throw _privateConstructorUsedError;
  int? get connectedDevices => throw _privateConstructorUsedError;
  int? get cpuUsage => throw _privateConstructorUsedError;
  int? get memoryUsage => throw _privateConstructorUsedError;

  /// Serializes this RouterStats to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of RouterStats
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $RouterStatsCopyWith<RouterStats> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $RouterStatsCopyWith<$Res> {
  factory $RouterStatsCopyWith(
          RouterStats value, $Res Function(RouterStats) then) =
      _$RouterStatsCopyWithImpl<$Res, RouterStats>;
  @useResult
  $Res call(
      {String uptime,
      String? wanIp,
      List<String>? dnsServers,
      String? firmwareVersion,
      int? connectedDevices,
      int? cpuUsage,
      int? memoryUsage});
}

/// @nodoc
class _$RouterStatsCopyWithImpl<$Res, $Val extends RouterStats>
    implements $RouterStatsCopyWith<$Res> {
  _$RouterStatsCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of RouterStats
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? uptime = null,
    Object? wanIp = freezed,
    Object? dnsServers = freezed,
    Object? firmwareVersion = freezed,
    Object? connectedDevices = freezed,
    Object? cpuUsage = freezed,
    Object? memoryUsage = freezed,
  }) {
    return _then(_value.copyWith(
      uptime: null == uptime
          ? _value.uptime
          : uptime // ignore: cast_nullable_to_non_nullable
              as String,
      wanIp: freezed == wanIp
          ? _value.wanIp
          : wanIp // ignore: cast_nullable_to_non_nullable
              as String?,
      dnsServers: freezed == dnsServers
          ? _value.dnsServers
          : dnsServers // ignore: cast_nullable_to_non_nullable
              as List<String>?,
      firmwareVersion: freezed == firmwareVersion
          ? _value.firmwareVersion
          : firmwareVersion // ignore: cast_nullable_to_non_nullable
              as String?,
      connectedDevices: freezed == connectedDevices
          ? _value.connectedDevices
          : connectedDevices // ignore: cast_nullable_to_non_nullable
              as int?,
      cpuUsage: freezed == cpuUsage
          ? _value.cpuUsage
          : cpuUsage // ignore: cast_nullable_to_non_nullable
              as int?,
      memoryUsage: freezed == memoryUsage
          ? _value.memoryUsage
          : memoryUsage // ignore: cast_nullable_to_non_nullable
              as int?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$RouterStatsImplCopyWith<$Res>
    implements $RouterStatsCopyWith<$Res> {
  factory _$$RouterStatsImplCopyWith(
          _$RouterStatsImpl value, $Res Function(_$RouterStatsImpl) then) =
      __$$RouterStatsImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String uptime,
      String? wanIp,
      List<String>? dnsServers,
      String? firmwareVersion,
      int? connectedDevices,
      int? cpuUsage,
      int? memoryUsage});
}

/// @nodoc
class __$$RouterStatsImplCopyWithImpl<$Res>
    extends _$RouterStatsCopyWithImpl<$Res, _$RouterStatsImpl>
    implements _$$RouterStatsImplCopyWith<$Res> {
  __$$RouterStatsImplCopyWithImpl(
      _$RouterStatsImpl _value, $Res Function(_$RouterStatsImpl) _then)
      : super(_value, _then);

  /// Create a copy of RouterStats
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? uptime = null,
    Object? wanIp = freezed,
    Object? dnsServers = freezed,
    Object? firmwareVersion = freezed,
    Object? connectedDevices = freezed,
    Object? cpuUsage = freezed,
    Object? memoryUsage = freezed,
  }) {
    return _then(_$RouterStatsImpl(
      uptime: null == uptime
          ? _value.uptime
          : uptime // ignore: cast_nullable_to_non_nullable
              as String,
      wanIp: freezed == wanIp
          ? _value.wanIp
          : wanIp // ignore: cast_nullable_to_non_nullable
              as String?,
      dnsServers: freezed == dnsServers
          ? _value._dnsServers
          : dnsServers // ignore: cast_nullable_to_non_nullable
              as List<String>?,
      firmwareVersion: freezed == firmwareVersion
          ? _value.firmwareVersion
          : firmwareVersion // ignore: cast_nullable_to_non_nullable
              as String?,
      connectedDevices: freezed == connectedDevices
          ? _value.connectedDevices
          : connectedDevices // ignore: cast_nullable_to_non_nullable
              as int?,
      cpuUsage: freezed == cpuUsage
          ? _value.cpuUsage
          : cpuUsage // ignore: cast_nullable_to_non_nullable
              as int?,
      memoryUsage: freezed == memoryUsage
          ? _value.memoryUsage
          : memoryUsage // ignore: cast_nullable_to_non_nullable
              as int?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$RouterStatsImpl implements _RouterStats {
  const _$RouterStatsImpl(
      {required this.uptime,
      this.wanIp,
      final List<String>? dnsServers,
      this.firmwareVersion,
      this.connectedDevices,
      this.cpuUsage,
      this.memoryUsage})
      : _dnsServers = dnsServers;

  factory _$RouterStatsImpl.fromJson(Map<String, dynamic> json) =>
      _$$RouterStatsImplFromJson(json);

  @override
  final String uptime;
  @override
  final String? wanIp;
  final List<String>? _dnsServers;
  @override
  List<String>? get dnsServers {
    final value = _dnsServers;
    if (value == null) return null;
    if (_dnsServers is EqualUnmodifiableListView) return _dnsServers;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  final String? firmwareVersion;
  @override
  final int? connectedDevices;
  @override
  final int? cpuUsage;
  @override
  final int? memoryUsage;

  @override
  String toString() {
    return 'RouterStats(uptime: $uptime, wanIp: $wanIp, dnsServers: $dnsServers, firmwareVersion: $firmwareVersion, connectedDevices: $connectedDevices, cpuUsage: $cpuUsage, memoryUsage: $memoryUsage)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$RouterStatsImpl &&
            (identical(other.uptime, uptime) || other.uptime == uptime) &&
            (identical(other.wanIp, wanIp) || other.wanIp == wanIp) &&
            const DeepCollectionEquality()
                .equals(other._dnsServers, _dnsServers) &&
            (identical(other.firmwareVersion, firmwareVersion) ||
                other.firmwareVersion == firmwareVersion) &&
            (identical(other.connectedDevices, connectedDevices) ||
                other.connectedDevices == connectedDevices) &&
            (identical(other.cpuUsage, cpuUsage) ||
                other.cpuUsage == cpuUsage) &&
            (identical(other.memoryUsage, memoryUsage) ||
                other.memoryUsage == memoryUsage));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      uptime,
      wanIp,
      const DeepCollectionEquality().hash(_dnsServers),
      firmwareVersion,
      connectedDevices,
      cpuUsage,
      memoryUsage);

  /// Create a copy of RouterStats
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$RouterStatsImplCopyWith<_$RouterStatsImpl> get copyWith =>
      __$$RouterStatsImplCopyWithImpl<_$RouterStatsImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$RouterStatsImplToJson(
      this,
    );
  }
}

abstract class _RouterStats implements RouterStats {
  const factory _RouterStats(
      {required final String uptime,
      final String? wanIp,
      final List<String>? dnsServers,
      final String? firmwareVersion,
      final int? connectedDevices,
      final int? cpuUsage,
      final int? memoryUsage}) = _$RouterStatsImpl;

  factory _RouterStats.fromJson(Map<String, dynamic> json) =
      _$RouterStatsImpl.fromJson;

  @override
  String get uptime;
  @override
  String? get wanIp;
  @override
  List<String>? get dnsServers;
  @override
  String? get firmwareVersion;
  @override
  int? get connectedDevices;
  @override
  int? get cpuUsage;
  @override
  int? get memoryUsage;

  /// Create a copy of RouterStats
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$RouterStatsImplCopyWith<_$RouterStatsImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

PairedDevice _$PairedDeviceFromJson(Map<String, dynamic> json) {
  return _PairedDevice.fromJson(json);
}

/// @nodoc
mixin _$PairedDevice {
  String get deviceId => throw _privateConstructorUsedError;
  String get deviceName => throw _privateConstructorUsedError;
  String get ip => throw _privateConstructorUsedError;
  int get port => throw _privateConstructorUsedError;
  String get token => throw _privateConstructorUsedError;
  DateTime get pairedAt => throw _privateConstructorUsedError;
  DateTime? get lastConnectedAt => throw _privateConstructorUsedError;
  bool get isConnected => throw _privateConstructorUsedError;

  /// Serializes this PairedDevice to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of PairedDevice
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $PairedDeviceCopyWith<PairedDevice> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PairedDeviceCopyWith<$Res> {
  factory $PairedDeviceCopyWith(
          PairedDevice value, $Res Function(PairedDevice) then) =
      _$PairedDeviceCopyWithImpl<$Res, PairedDevice>;
  @useResult
  $Res call(
      {String deviceId,
      String deviceName,
      String ip,
      int port,
      String token,
      DateTime pairedAt,
      DateTime? lastConnectedAt,
      bool isConnected});
}

/// @nodoc
class _$PairedDeviceCopyWithImpl<$Res, $Val extends PairedDevice>
    implements $PairedDeviceCopyWith<$Res> {
  _$PairedDeviceCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of PairedDevice
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? deviceId = null,
    Object? deviceName = null,
    Object? ip = null,
    Object? port = null,
    Object? token = null,
    Object? pairedAt = null,
    Object? lastConnectedAt = freezed,
    Object? isConnected = null,
  }) {
    return _then(_value.copyWith(
      deviceId: null == deviceId
          ? _value.deviceId
          : deviceId // ignore: cast_nullable_to_non_nullable
              as String,
      deviceName: null == deviceName
          ? _value.deviceName
          : deviceName // ignore: cast_nullable_to_non_nullable
              as String,
      ip: null == ip
          ? _value.ip
          : ip // ignore: cast_nullable_to_non_nullable
              as String,
      port: null == port
          ? _value.port
          : port // ignore: cast_nullable_to_non_nullable
              as int,
      token: null == token
          ? _value.token
          : token // ignore: cast_nullable_to_non_nullable
              as String,
      pairedAt: null == pairedAt
          ? _value.pairedAt
          : pairedAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      lastConnectedAt: freezed == lastConnectedAt
          ? _value.lastConnectedAt
          : lastConnectedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      isConnected: null == isConnected
          ? _value.isConnected
          : isConnected // ignore: cast_nullable_to_non_nullable
              as bool,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$PairedDeviceImplCopyWith<$Res>
    implements $PairedDeviceCopyWith<$Res> {
  factory _$$PairedDeviceImplCopyWith(
          _$PairedDeviceImpl value, $Res Function(_$PairedDeviceImpl) then) =
      __$$PairedDeviceImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String deviceId,
      String deviceName,
      String ip,
      int port,
      String token,
      DateTime pairedAt,
      DateTime? lastConnectedAt,
      bool isConnected});
}

/// @nodoc
class __$$PairedDeviceImplCopyWithImpl<$Res>
    extends _$PairedDeviceCopyWithImpl<$Res, _$PairedDeviceImpl>
    implements _$$PairedDeviceImplCopyWith<$Res> {
  __$$PairedDeviceImplCopyWithImpl(
      _$PairedDeviceImpl _value, $Res Function(_$PairedDeviceImpl) _then)
      : super(_value, _then);

  /// Create a copy of PairedDevice
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? deviceId = null,
    Object? deviceName = null,
    Object? ip = null,
    Object? port = null,
    Object? token = null,
    Object? pairedAt = null,
    Object? lastConnectedAt = freezed,
    Object? isConnected = null,
  }) {
    return _then(_$PairedDeviceImpl(
      deviceId: null == deviceId
          ? _value.deviceId
          : deviceId // ignore: cast_nullable_to_non_nullable
              as String,
      deviceName: null == deviceName
          ? _value.deviceName
          : deviceName // ignore: cast_nullable_to_non_nullable
              as String,
      ip: null == ip
          ? _value.ip
          : ip // ignore: cast_nullable_to_non_nullable
              as String,
      port: null == port
          ? _value.port
          : port // ignore: cast_nullable_to_non_nullable
              as int,
      token: null == token
          ? _value.token
          : token // ignore: cast_nullable_to_non_nullable
              as String,
      pairedAt: null == pairedAt
          ? _value.pairedAt
          : pairedAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      lastConnectedAt: freezed == lastConnectedAt
          ? _value.lastConnectedAt
          : lastConnectedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      isConnected: null == isConnected
          ? _value.isConnected
          : isConnected // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$PairedDeviceImpl implements _PairedDevice {
  const _$PairedDeviceImpl(
      {required this.deviceId,
      required this.deviceName,
      required this.ip,
      required this.port,
      required this.token,
      required this.pairedAt,
      this.lastConnectedAt,
      this.isConnected = false});

  factory _$PairedDeviceImpl.fromJson(Map<String, dynamic> json) =>
      _$$PairedDeviceImplFromJson(json);

  @override
  final String deviceId;
  @override
  final String deviceName;
  @override
  final String ip;
  @override
  final int port;
  @override
  final String token;
  @override
  final DateTime pairedAt;
  @override
  final DateTime? lastConnectedAt;
  @override
  @JsonKey()
  final bool isConnected;

  @override
  String toString() {
    return 'PairedDevice(deviceId: $deviceId, deviceName: $deviceName, ip: $ip, port: $port, token: $token, pairedAt: $pairedAt, lastConnectedAt: $lastConnectedAt, isConnected: $isConnected)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PairedDeviceImpl &&
            (identical(other.deviceId, deviceId) ||
                other.deviceId == deviceId) &&
            (identical(other.deviceName, deviceName) ||
                other.deviceName == deviceName) &&
            (identical(other.ip, ip) || other.ip == ip) &&
            (identical(other.port, port) || other.port == port) &&
            (identical(other.token, token) || other.token == token) &&
            (identical(other.pairedAt, pairedAt) ||
                other.pairedAt == pairedAt) &&
            (identical(other.lastConnectedAt, lastConnectedAt) ||
                other.lastConnectedAt == lastConnectedAt) &&
            (identical(other.isConnected, isConnected) ||
                other.isConnected == isConnected));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, deviceId, deviceName, ip, port,
      token, pairedAt, lastConnectedAt, isConnected);

  /// Create a copy of PairedDevice
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$PairedDeviceImplCopyWith<_$PairedDeviceImpl> get copyWith =>
      __$$PairedDeviceImplCopyWithImpl<_$PairedDeviceImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$PairedDeviceImplToJson(
      this,
    );
  }
}

abstract class _PairedDevice implements PairedDevice {
  const factory _PairedDevice(
      {required final String deviceId,
      required final String deviceName,
      required final String ip,
      required final int port,
      required final String token,
      required final DateTime pairedAt,
      final DateTime? lastConnectedAt,
      final bool isConnected}) = _$PairedDeviceImpl;

  factory _PairedDevice.fromJson(Map<String, dynamic> json) =
      _$PairedDeviceImpl.fromJson;

  @override
  String get deviceId;
  @override
  String get deviceName;
  @override
  String get ip;
  @override
  int get port;
  @override
  String get token;
  @override
  DateTime get pairedAt;
  @override
  DateTime? get lastConnectedAt;
  @override
  bool get isConnected;

  /// Create a copy of PairedDevice
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$PairedDeviceImplCopyWith<_$PairedDeviceImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

DeviceInfo _$DeviceInfoFromJson(Map<String, dynamic> json) {
  return _DeviceInfo.fromJson(json);
}

/// @nodoc
mixin _$DeviceInfo {
  String get deviceName => throw _privateConstructorUsedError;
  String get os => throw _privateConstructorUsedError;
  String get ip => throw _privateConstructorUsedError;
  int get availableStorageBytes => throw _privateConstructorUsedError;
  String get appVersion => throw _privateConstructorUsedError;
  int? get port => throw _privateConstructorUsedError;

  /// Serializes this DeviceInfo to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of DeviceInfo
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $DeviceInfoCopyWith<DeviceInfo> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $DeviceInfoCopyWith<$Res> {
  factory $DeviceInfoCopyWith(
          DeviceInfo value, $Res Function(DeviceInfo) then) =
      _$DeviceInfoCopyWithImpl<$Res, DeviceInfo>;
  @useResult
  $Res call(
      {String deviceName,
      String os,
      String ip,
      int availableStorageBytes,
      String appVersion,
      int? port});
}

/// @nodoc
class _$DeviceInfoCopyWithImpl<$Res, $Val extends DeviceInfo>
    implements $DeviceInfoCopyWith<$Res> {
  _$DeviceInfoCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of DeviceInfo
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? deviceName = null,
    Object? os = null,
    Object? ip = null,
    Object? availableStorageBytes = null,
    Object? appVersion = null,
    Object? port = freezed,
  }) {
    return _then(_value.copyWith(
      deviceName: null == deviceName
          ? _value.deviceName
          : deviceName // ignore: cast_nullable_to_non_nullable
              as String,
      os: null == os
          ? _value.os
          : os // ignore: cast_nullable_to_non_nullable
              as String,
      ip: null == ip
          ? _value.ip
          : ip // ignore: cast_nullable_to_non_nullable
              as String,
      availableStorageBytes: null == availableStorageBytes
          ? _value.availableStorageBytes
          : availableStorageBytes // ignore: cast_nullable_to_non_nullable
              as int,
      appVersion: null == appVersion
          ? _value.appVersion
          : appVersion // ignore: cast_nullable_to_non_nullable
              as String,
      port: freezed == port
          ? _value.port
          : port // ignore: cast_nullable_to_non_nullable
              as int?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$DeviceInfoImplCopyWith<$Res>
    implements $DeviceInfoCopyWith<$Res> {
  factory _$$DeviceInfoImplCopyWith(
          _$DeviceInfoImpl value, $Res Function(_$DeviceInfoImpl) then) =
      __$$DeviceInfoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String deviceName,
      String os,
      String ip,
      int availableStorageBytes,
      String appVersion,
      int? port});
}

/// @nodoc
class __$$DeviceInfoImplCopyWithImpl<$Res>
    extends _$DeviceInfoCopyWithImpl<$Res, _$DeviceInfoImpl>
    implements _$$DeviceInfoImplCopyWith<$Res> {
  __$$DeviceInfoImplCopyWithImpl(
      _$DeviceInfoImpl _value, $Res Function(_$DeviceInfoImpl) _then)
      : super(_value, _then);

  /// Create a copy of DeviceInfo
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? deviceName = null,
    Object? os = null,
    Object? ip = null,
    Object? availableStorageBytes = null,
    Object? appVersion = null,
    Object? port = freezed,
  }) {
    return _then(_$DeviceInfoImpl(
      deviceName: null == deviceName
          ? _value.deviceName
          : deviceName // ignore: cast_nullable_to_non_nullable
              as String,
      os: null == os
          ? _value.os
          : os // ignore: cast_nullable_to_non_nullable
              as String,
      ip: null == ip
          ? _value.ip
          : ip // ignore: cast_nullable_to_non_nullable
              as String,
      availableStorageBytes: null == availableStorageBytes
          ? _value.availableStorageBytes
          : availableStorageBytes // ignore: cast_nullable_to_non_nullable
              as int,
      appVersion: null == appVersion
          ? _value.appVersion
          : appVersion // ignore: cast_nullable_to_non_nullable
              as String,
      port: freezed == port
          ? _value.port
          : port // ignore: cast_nullable_to_non_nullable
              as int?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$DeviceInfoImpl implements _DeviceInfo {
  const _$DeviceInfoImpl(
      {required this.deviceName,
      required this.os,
      required this.ip,
      required this.availableStorageBytes,
      required this.appVersion,
      this.port});

  factory _$DeviceInfoImpl.fromJson(Map<String, dynamic> json) =>
      _$$DeviceInfoImplFromJson(json);

  @override
  final String deviceName;
  @override
  final String os;
  @override
  final String ip;
  @override
  final int availableStorageBytes;
  @override
  final String appVersion;
  @override
  final int? port;

  @override
  String toString() {
    return 'DeviceInfo(deviceName: $deviceName, os: $os, ip: $ip, availableStorageBytes: $availableStorageBytes, appVersion: $appVersion, port: $port)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$DeviceInfoImpl &&
            (identical(other.deviceName, deviceName) ||
                other.deviceName == deviceName) &&
            (identical(other.os, os) || other.os == os) &&
            (identical(other.ip, ip) || other.ip == ip) &&
            (identical(other.availableStorageBytes, availableStorageBytes) ||
                other.availableStorageBytes == availableStorageBytes) &&
            (identical(other.appVersion, appVersion) ||
                other.appVersion == appVersion) &&
            (identical(other.port, port) || other.port == port));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType, deviceName, os, ip, availableStorageBytes, appVersion, port);

  /// Create a copy of DeviceInfo
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$DeviceInfoImplCopyWith<_$DeviceInfoImpl> get copyWith =>
      __$$DeviceInfoImplCopyWithImpl<_$DeviceInfoImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$DeviceInfoImplToJson(
      this,
    );
  }
}

abstract class _DeviceInfo implements DeviceInfo {
  const factory _DeviceInfo(
      {required final String deviceName,
      required final String os,
      required final String ip,
      required final int availableStorageBytes,
      required final String appVersion,
      final int? port}) = _$DeviceInfoImpl;

  factory _DeviceInfo.fromJson(Map<String, dynamic> json) =
      _$DeviceInfoImpl.fromJson;

  @override
  String get deviceName;
  @override
  String get os;
  @override
  String get ip;
  @override
  int get availableStorageBytes;
  @override
  String get appVersion;
  @override
  int? get port;

  /// Create a copy of DeviceInfo
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$DeviceInfoImplCopyWith<_$DeviceInfoImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
