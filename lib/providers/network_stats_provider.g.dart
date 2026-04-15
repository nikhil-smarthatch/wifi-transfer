// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'network_stats_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$speedTestHistoryHash() => r'18550d7d5318a66f1dea56860d14e035690bd652';

/// Speed test history provider
///
/// Copied from [SpeedTestHistory].
@ProviderFor(SpeedTestHistory)
final speedTestHistoryProvider = AutoDisposeAsyncNotifierProvider<
    SpeedTestHistory, List<SpeedTestResult>>.internal(
  SpeedTestHistory.new,
  name: r'speedTestHistoryProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$speedTestHistoryHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$SpeedTestHistory = AutoDisposeAsyncNotifier<List<SpeedTestResult>>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
