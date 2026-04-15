// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'pairing_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$pairedDevicesHash() => r'501a515f10489ec7ed4ad117f8d125c9c4464fa3';

/// Paired devices provider
///
/// Copied from [PairedDevices].
@ProviderFor(PairedDevices)
final pairedDevicesProvider = AutoDisposeAsyncNotifierProvider<PairedDevices,
    List<PairedDevice>>.internal(
  PairedDevices.new,
  name: r'pairedDevicesProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$pairedDevicesHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$PairedDevices = AutoDisposeAsyncNotifier<List<PairedDevice>>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
