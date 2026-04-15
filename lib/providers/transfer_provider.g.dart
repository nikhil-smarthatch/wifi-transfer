// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'transfer_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$transferQueueHash() => r'7bbe05e9e16acc668f12d9081fdc6905e4ef6a4c';

/// Transfer queue provider - manages file transfers
///
/// Copied from [TransferQueue].
@ProviderFor(TransferQueue)
final transferQueueProvider =
    AutoDisposeNotifierProvider<TransferQueue, List<TransferModel>>.internal(
  TransferQueue.new,
  name: r'transferQueueProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$transferQueueHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$TransferQueue = AutoDisposeNotifier<List<TransferModel>>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
