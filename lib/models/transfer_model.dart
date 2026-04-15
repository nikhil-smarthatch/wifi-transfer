import 'package:freezed_annotation/freezed_annotation.dart';

part 'transfer_model.freezed.dart';
part 'transfer_model.g.dart';

enum TransferDirection {
  send,
  receive,
}

enum TransferStatus {
  queued,
  active,
  paused,
  done,
  failed,
  cancelled,
}

@freezed
class TransferModel with _$TransferModel {
  const factory TransferModel({
    required String id,
    required String filename,
    required int fileSize,
    required TransferDirection direction,
    @Default(TransferStatus.queued) TransferStatus status,
    @Default(0) int bytesTransferred,
    @Default(0.0) double speedBps,
    @Default(-1) int etaSeconds,
    DateTime? startedAt,
    DateTime? completedAt,
    required String localPath,
    required String remotePath,
    String? error,
    String? remoteDeviceId,
    String? remoteDeviceName,
    @Default(0) int retryCount,
    int? resumeFromByte,
  }) = _TransferModel;

  factory TransferModel.fromJson(Map<String, dynamic> json) =>
      _$TransferModelFromJson(json);

  const TransferModel._();

  /// Calculate progress percentage (0-1)
  double get progress {
    if (fileSize <= 0) return 0.0;
    return (bytesTransferred / fileSize).clamp(0.0, 1.0);
  }

  /// Check if transfer is complete
  bool get isComplete => status == TransferStatus.done;

  /// Check if transfer is active
  bool get isActive => status == TransferStatus.active;

  /// Check if transfer failed
  bool get hasFailed => status == TransferStatus.failed;

  /// Check if transfer can be retried
  bool get canRetry => status == TransferStatus.failed || status == TransferStatus.cancelled;

  /// Get formatted file size
  String get formattedSize {
    return _formatBytes(fileSize);
  }

  /// Get formatted transferred bytes
  String get formattedTransferred {
    return _formatBytes(bytesTransferred);
  }

  /// Get formatted speed
  String get formattedSpeed {
    return _formatSpeed(speedBps);
  }

  /// Get formatted ETA
  String get formattedETA {
    return _formatDuration(etaSeconds);
  }

  static String _formatBytes(int bytes) {
    if (bytes <= 0) return '0 B';
    const suffixes = ['B', 'KB', 'MB', 'GB'];
    var i = 0;
    var value = bytes.toDouble();
    while (value >= 1024 && i < suffixes.length - 1) {
      value /= 1024;
      i++;
    }
    return '${value.toStringAsFixed(1)} ${suffixes[i]}';
  }

  static String _formatSpeed(double bps) {
    if (bps <= 0) return '0 B/s';
    const suffixes = ['B/s', 'KB/s', 'MB/s'];
    var i = 0;
    var value = bps;
    while (value >= 1024 && i < suffixes.length - 1) {
      value /= 1024;
      i++;
    }
    return '${value.toStringAsFixed(1)} ${suffixes[i]}';
  }

  static String _formatDuration(int seconds) {
    if (seconds < 0) return 'Calculating...';
    if (seconds == 0) return 'Done';
    if (seconds < 60) return '${seconds}s';
    if (seconds < 3600) {
      final mins = seconds ~/ 60;
      final secs = seconds % 60;
      return secs > 0 ? '${mins}m ${secs}s' : '${mins}m';
    }
    final hours = seconds ~/ 3600;
    final mins = (seconds % 3600) ~/ 60;
    return mins > 0 ? '${hours}h ${mins}m' : '${hours}h';
  }
}

@freezed
class TransferQueue with _$TransferQueue {
  const factory TransferQueue({
    required List<TransferModel> transfers,
    @Default(0) int activeCount,
    @Default(0) int completedCount,
    @Default(0) int failedCount,
  }) = _TransferQueue;

  factory TransferQueue.fromJson(Map<String, dynamic> json) =>
      _$TransferQueueFromJson(json);
}

@freezed
class TransferProgress with _$TransferProgress {
  const factory TransferProgress({
    required String transferId,
    required int bytesTransferred,
    required int totalBytes,
    required double speedBps,
  }) = _TransferProgress;

  factory TransferProgress.fromJson(Map<String, dynamic> json) =>
      _$TransferProgressFromJson(json);
}
