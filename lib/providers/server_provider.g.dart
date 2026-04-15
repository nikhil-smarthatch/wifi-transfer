// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'server_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$serverStatusHash() => r'244559d948336fc70bd803482353b87955d5a39c';

/// Server status provider
///
/// Copied from [ServerStatus].
@ProviderFor(ServerStatus)
final serverStatusProvider = AutoDisposeNotifierProvider<ServerStatus,
    ({bool isRunning, int? port, String? error})>.internal(
  ServerStatus.new,
  name: r'serverStatusProvider',
  debugGetCreateSourceHash:
      const bool.fromEnvironment('dart.vm.product') ? null : _$serverStatusHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$ServerStatus
    = AutoDisposeNotifier<({bool isRunning, int? port, String? error})>;
String _$networkStatsNotifierHash() =>
    r'49115899ebc3a27522e946b1f6b6d8565716bd33';

/// Network stats provider
///
/// Copied from [NetworkStatsNotifier].
@ProviderFor(NetworkStatsNotifier)
final networkStatsNotifierProvider = AutoDisposeNotifierProvider<
    NetworkStatsNotifier, AsyncValue<NetworkStats>>.internal(
  NetworkStatsNotifier.new,
  name: r'networkStatsNotifierProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$networkStatsNotifierHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$NetworkStatsNotifier = AutoDisposeNotifier<AsyncValue<NetworkStats>>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
