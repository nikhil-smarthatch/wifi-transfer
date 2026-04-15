import 'dart:async';
import 'dart:io';

import 'package:dio/dio.dart';
import 'package:uuid/uuid.dart';
import 'package:wifi_bridge/core/constants.dart';
import 'package:wifi_bridge/core/utils/crypto_utils.dart';
import 'package:wifi_bridge/models/transfer_model.dart';

/// HTTP Client Service for sending/receiving files to/from desktop
class HttpClientService {
  HttpClientService._();
  static final HttpClientService _instance = HttpClientService._();
  factory HttpClientService() => _instance;

  final _dio = Dio(BaseOptions(
    connectTimeout: kConnectionTimeout,
    receiveTimeout: kReceiveTimeout,
    sendTimeout: kSendTimeout,
  ));

  final _uuid = const Uuid();
  final _activeTransfers = <String, CancelToken>{};

  /// Upload a file to desktop
  Future<TransferModel> uploadFile(
    File file,
    String desktopIp,
    String token, {
    int desktopPort = kDesktopServerPort,
    String? remotePath,
    void Function(TransferProgress)? onProgress,
  }) async {
    final transferId = _uuid.v4();
    final filename = file.path.split('/').last;
    final fileSize = await file.length();

    final cancelToken = CancelToken();
    _activeTransfers[transferId] = cancelToken;

    final model = TransferModel(
      id: transferId,
      filename: filename,
      fileSize: fileSize,
      direction: TransferDirection.send,
      status: TransferStatus.active,
      localPath: file.path,
      remotePath: remotePath ?? '/received/$filename',
      startedAt: DateTime.now(),
    );

    try {
      final url = 'http://$desktopIp:$desktopPort/upload';

      // Generate authentication headers
      final now = DateTime.now().millisecondsSinceEpoch ~/ 1000;
      final signature = CryptoUtils.computeRequestSignature(
        token: token,
        method: 'POST',
        path: '/upload',
        timestamp: now,
      );

      await _dio.post(
        url,
        data: file.openRead(),
        cancelToken: cancelToken,
        options: Options(
          headers: {
            'X-Auth-Token': token,
            'X-Timestamp': now.toString(),
            'X-Signature': signature,
            'X-Filename': filename,
            'X-Filesize': fileSize.toString(),
            'Content-Type': 'application/octet-stream',
          },
        ),
        onSendProgress: (sent, total) {
          final speed = total > 0
              ? (sent * 1000) /
                  DateTime.now().difference(model.startedAt!).inMilliseconds
              : 0.0;

          onProgress?.call(TransferProgress(
            transferId: transferId,
            bytesTransferred: sent.toInt(),
            totalBytes: total.toInt(),
            speedBps: speed,
          ));
        },
      );

      _activeTransfers.remove(transferId);
      return model.copyWith(
        status: TransferStatus.done,
        completedAt: DateTime.now(),
        bytesTransferred: fileSize,
      );
    } on DioException catch (e) {
      _activeTransfers.remove(transferId);

      if (CancelToken.isCancel(e)) {
        return model.copyWith(
          status: TransferStatus.cancelled,
          error: 'Transfer cancelled by user',
        );
      }

      return model.copyWith(
        status: TransferStatus.failed,
        error: e.message ?? 'Upload failed',
      );
    } catch (e) {
      _activeTransfers.remove(transferId);
      return model.copyWith(
        status: TransferStatus.failed,
        error: e.toString(),
      );
    }
  }

  /// Download a file from desktop
  Future<TransferModel> downloadFile(
    String filename,
    String desktopIp,
    String token, {
    int desktopPort = kDesktopServerPort,
    required String savePath,
    void Function(TransferProgress)? onProgress,
  }) async {
    final transferId = _uuid.v4();

    final cancelToken = CancelToken();
    _activeTransfers[transferId] = cancelToken;

    final model = TransferModel(
      id: transferId,
      filename: filename,
      fileSize: 0, // Will be updated from Content-Length
      direction: TransferDirection.receive,
      status: TransferStatus.active,
      localPath: savePath,
      remotePath: '/files/$filename',
      startedAt: DateTime.now(),
    );

    try {
      final url = 'http://$desktopIp:$desktopPort/download/$filename';

      // Generate authentication headers
      final now = DateTime.now().millisecondsSinceEpoch ~/ 1000;
      final signature = CryptoUtils.computeRequestSignature(
        token: token,
        method: 'GET',
        path: '/download/$filename',
        timestamp: now,
      );

      await _dio.download(
        url,
        savePath,
        cancelToken: cancelToken,
        options: Options(
          responseType: ResponseType.stream,
          headers: {
            'X-Auth-Token': token,
            'X-Timestamp': now.toString(),
            'X-Signature': signature,
          },
        ),
        onReceiveProgress: (received, total) {
          final speed = received > 0 && total > 0
              ? (received * 1000) /
                  DateTime.now().difference(model.startedAt!).inMilliseconds
              : 0.0;

          onProgress?.call(TransferProgress(
            transferId: transferId,
            bytesTransferred: received.toInt(),
            totalBytes: total > 0 ? total.toInt() : 0,
            speedBps: speed,
          ));
        },
      );

      _activeTransfers.remove(transferId);
      final fileSize = File(savePath).lengthSync();

      return model.copyWith(
        status: TransferStatus.done,
        completedAt: DateTime.now(),
        bytesTransferred: fileSize,
        fileSize: fileSize,
      );
    } on DioException catch (e) {
      _activeTransfers.remove(transferId);

      if (CancelToken.isCancel(e)) {
        return model.copyWith(
          status: TransferStatus.cancelled,
          error: 'Transfer cancelled by user',
        );
      }

      return model.copyWith(
        status: TransferStatus.failed,
        error: e.message ?? 'Download failed',
      );
    } catch (e) {
      _activeTransfers.remove(transferId);
      return model.copyWith(
        status: TransferStatus.failed,
        error: e.toString(),
      );
    }
  }

  /// Cancel an active transfer
  Future<void> cancelTransfer(String transferId) async {
    final cancelToken = _activeTransfers[transferId];
    if (cancelToken != null && !cancelToken.isCancelled) {
      cancelToken.cancel('Cancelled by user');
    }
    _activeTransfers.remove(transferId);
  }

  /// Get device info from desktop
  Future<Map<String, dynamic>?> getDeviceInfo(String desktopIp,
      {int desktopPort = kDesktopServerPort}) async {
    try {
      final response = await _dio.get('http://$desktopIp:$desktopPort/info');
      return response.data as Map<String, dynamic>;
    } catch (e) {
      return null;
    }
  }

  /// List files on desktop
  Future<List<Map<String, dynamic>>> listFiles(String desktopIp,
      {int desktopPort = kDesktopServerPort}) async {
    try {
      final response = await _dio.get('http://$desktopIp:$desktopPort/files');
      final data = response.data as List<dynamic>;
      return data.cast<Map<String, dynamic>>();
    } catch (e) {
      return [];
    }
  }

  void dispose() {
    for (final token in _activeTransfers.values) {
      if (!token.isCancelled) {
        token.cancel('Service disposed');
      }
    }
    _activeTransfers.clear();
    _dio.close();
  }
}
