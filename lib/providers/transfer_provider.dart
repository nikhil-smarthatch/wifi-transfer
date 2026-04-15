import 'dart:async';
import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:wifi_bridge/models/transfer_model.dart';
import 'package:wifi_bridge/services/http_client_service.dart';

part 'transfer_provider.g.dart';

/// Transfer queue provider - manages file transfers
@riverpod
class TransferQueue extends _$TransferQueue {
  final _client = HttpClientService();
  // ignore: unused_field
  final _activeTransfers = <String, TransferModel>{};
  Timer? _queueTimer;

  @override
  List<TransferModel> build() => [];

  /// Add files to send queue
  Future<void> addFilesToSend(
      List<String> filePaths, String desktopIp, String token) async {
    for (final path in filePaths) {
      final file = File(path);
      if (!await file.exists()) continue;

      final size = await file.length();
      final transfer = TransferModel(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        filename: path.split('/').last,
        fileSize: size,
        direction: TransferDirection.send,
        status: TransferStatus.queued,
        localPath: path,
        remotePath: '/received/${path.split('/').last}',
      );

      state = [...state, transfer];
    }

    _processQueue(desktopIp, token);
  }

  /// Pick files and add to queue
  Future<void> pickAndQueueFiles(String desktopIp, String token) async {
    final result = await FilePicker.platform.pickFiles(
      allowMultiple: true,
      type: FileType.any,
    );

    if (result != null && result.files.isNotEmpty) {
      final paths = result.files
          .where((f) => f.path != null)
          .map((f) => f.path!)
          .toList();
      await addFilesToSend(paths, desktopIp, token);
    }
  }

  /// Process the transfer queue
  void _processQueue(String desktopIp, String token) async {
    if (_queueTimer?.isActive ?? false) return;

    _queueTimer = Timer.periodic(const Duration(seconds: 1), (_) async {
      final activeCount =
          state.where((t) => t.status == TransferStatus.active).length;
      if (activeCount >= 3) return;

      final queued =
          state.where((t) => t.status == TransferStatus.queued).toList();
      if (queued.isEmpty) {
        _queueTimer?.cancel();
        return;
      }

      // Start next transfer
      final next = queued.first;
      _startTransfer(next, desktopIp, token);
    });
  }

  Future<void> _startTransfer(
      TransferModel transfer, String desktopIp, String token) async {
    if (transfer.status == TransferStatus.active) return;

    state = [
      for (final t in state)
        if (t.id == transfer.id)
          t.copyWith(status: TransferStatus.active, startedAt: DateTime.now())
        else
          t,
    ];

    final result = await _client.uploadFile(
      File(transfer.localPath),
      desktopIp,
      token,
      onProgress: (progress) {
        state = [
          for (final t in state)
            if (t.id == transfer.id)
              t.copyWith(
                bytesTransferred: progress.bytesTransferred,
                speedBps: progress.speedBps,
                etaSeconds: progress.totalBytes > 0
                    ? ((progress.totalBytes - progress.bytesTransferred) /
                            progress.speedBps)
                        .ceil()
                    : -1,
              )
            else
              t,
        ];
      },
    );

    state = [
      for (final t in state)
        if (t.id == transfer.id) result else t,
    ];
  }

  /// Cancel a transfer
  Future<void> cancelTransfer(String transferId) async {
    await _client.cancelTransfer(transferId);
    state = [
      for (final t in state)
        if (t.id == transferId)
          t.copyWith(status: TransferStatus.cancelled)
        else
          t,
    ];
  }

  /// Retry a failed transfer
  Future<void> retryTransfer(
      String transferId, String desktopIp, String token) async {
    final _ = state.firstWhere((t) => t.id == transferId);
    state = [
      for (final t in state)
        if (t.id == transferId)
          t.copyWith(status: TransferStatus.queued, error: null)
        else
          t,
    ];
    _processQueue(desktopIp, token);
  }

  /// Clear completed transfers
  void clearCompleted() {
    state = state
        .where((t) =>
            !t.isComplete &&
            !t.hasFailed &&
            t.status != TransferStatus.cancelled)
        .toList();
  }

  /// Get active transfers count
  int get activeCount =>
      state.where((t) => t.status == TransferStatus.active).length;

  /// Get pending transfers count
  int get pendingCount =>
      state.where((t) => t.status == TransferStatus.queued).length;

  /// Get completed transfers count
  int get completedCount => state.where((t) => t.isComplete).length;
}

/// Transfer filter provider
final transferFilterProvider = StateProvider<TransferDirection?>((ref) => null);

/// Filtered transfers provider
final filteredTransfersProvider = Provider<List<TransferModel>>((ref) {
  final transfers = ref.watch(transferQueueProvider);
  final filter = ref.watch(transferFilterProvider);

  if (filter == null) return transfers;
  return transfers.where((t) => t.direction == filter).toList();
});
