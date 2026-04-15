import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:device_info_plus/device_info_plus.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:path_provider/path_provider.dart';
import 'package:shelf/shelf.dart';
import 'package:shelf/shelf_io.dart' as shelf_io;
import 'package:shelf_router/shelf_router.dart';
import 'package:shelf_web_socket/shelf_web_socket.dart';
import 'package:uuid/uuid.dart';
import 'package:web_socket_channel/web_socket_channel.dart';

import '../core/constants.dart';
import '../core/utils/file_utils.dart';
import '../core/utils/network_utils.dart';
import '../models/network_stats_model.dart';
import '../models/transfer_model.dart';

/// HTTP Server Service - Embedded shelf server for file transfer
class HttpServerService {
  HttpServerService._();
  static final HttpServerService _instance = HttpServerService._();
  factory HttpServerService() => _instance;

  HttpServer? _server;
  final _portController = StreamController<int>.broadcast();
  final _statusController = StreamController<bool>.broadcast();
  final _webSocketClients = <WebSocketChannel>[];
  final _activeUploads = <String, IOSink>{};
  final _uuid = const Uuid();

  // Progress streams for local UI updates
  final _progressController = StreamController<TransferProgress>.broadcast();
  final _completionController = StreamController<String>.broadcast();
  final _errorController = StreamController<_TransferErrorEvent>.broadcast();

  Stream<TransferProgress> get progressStream => _progressController.stream;
  Stream<String> get completionStream => _completionController.stream;
  Stream<_TransferErrorEvent> get errorStream => _errorController.stream;

  Stream<int> get portStream => _portController.stream;
  Stream<bool> get statusStream => _statusController.stream;
  bool get isRunning => _server != null;
  int? get currentPort => _server?.port;

  /// Start the HTTP server
  Future<int> start({int preferredPort = kDefaultServerPort}) async {
    if (_server != null) {
      return _server!.port;
    }

    // Find available port
    int port = preferredPort;
    while (port <= kMaxPortRange) {
      if (await NetworkUtils.isPortAvailable(port)) {
        break;
      }
      port++;
    }

    if (port > kMaxPortRange) {
      throw Exception('No available ports in range');
    }

    final router = Router()
      ..get('/info', _handleInfo)
      ..get('/files', _handleFiles)
      ..get('/download/<filename>', _handleDownload)
      ..post('/upload', _handleUpload)
      ..get('/ws', _handleWebSocket)
      ..delete('/upload/<transferId>', _handleCancelUpload)
      ..post('/pair', _handlePair);

    final handler = const Pipeline()
        .addMiddleware(logRequests())
        .addMiddleware(_corsMiddleware())
        .addHandler(router.call);

    _server = await shelf_io.serve(handler, InternetAddress.anyIPv4, port);
    _portController.add(port);
    _statusController.add(true);

    return port;
  }

  /// Stop the HTTP server
  Future<void> stop() async {
    if (_server != null) {
      // Close all WebSocket connections
      for (final client in _activeUploads.values) {
        await client.close();
      }
      _activeUploads.clear();

      for (final client in _webSocketClients) {
        await client.sink.close();
      }
      _webSocketClients.clear();

      await _server!.close(force: true);
      _server = null;
      _statusController.add(false);
    }
  }

  /// Broadcast progress to all connected WebSocket clients
  void broadcastProgress(TransferProgress progress) {
    final message = jsonEncode({
      'type': 'progress',
      'transferId': progress.transferId,
      'bytesTransferred': progress.bytesTransferred,
      'totalBytes': progress.totalBytes,
      'speedBps': progress.speedBps,
    });

    for (final client in _webSocketClients) {
      try {
        client.sink.add(message);
      } catch (e) {
        // Client disconnected
      }
    }
    _progressController.add(progress);
  }

  /// Broadcast completion event
  void broadcastCompletion(String transferId, String filename) {
    final message = jsonEncode({
      'type': 'done',
      'transferId': transferId,
      'filename': filename,
    });

    for (final client in _webSocketClients) {
      try {
        client.sink.add(message);
      } catch (e) {
        // Client disconnected
      }
    }
    _completionController.add(transferId);
  }

  /// Broadcast error event
  void broadcastError(String transferId, String error) {
    final message = jsonEncode({
      'type': 'error',
      'transferId': transferId,
      'message': error,
    });

    for (final client in _webSocketClients) {
      try {
        client.sink.add(message);
      } catch (e) {
        // Client disconnected
      }
    }
    _errorController.add(_TransferErrorEvent(transferId, error));
  }

  // Handlers

  Future<Response> _handleInfo(Request request) async {
    final deviceInfo = await _getDeviceInfo();
    return Response.ok(
      jsonEncode(deviceInfo.toJson()),
      headers: {'Content-Type': 'application/json'},
    );
  }

  Future<Response> _handleFiles(Request request) async {
    try {
      final receiveDir = await FileUtils.getReceiveFolder();
      if (!await receiveDir.exists()) {
        return Response.ok(
          jsonEncode([]),
          headers: {'Content-Type': 'application/json'},
        );
      }

      final files = <Map<String, dynamic>>[];
      await for (final entity in receiveDir.list()) {
        if (entity is File) {
          final stat = await entity.stat();
          files.add({
            'name': entity.path.split('/').last,
            'size': stat.size,
            'modified': stat.modified.millisecondsSinceEpoch,
          });
        }
      }

      // Sort by modified date descending
      files.sort(
          (a, b) => (b['modified'] as int).compareTo(a['modified'] as int));

      return Response.ok(
        jsonEncode(files),
        headers: {'Content-Type': 'application/json'},
      );
    } catch (e) {
      return Response.internalServerError(
        body: jsonEncode({'error': e.toString()}),
        headers: {'Content-Type': 'application/json'},
      );
    }
  }

  Future<Response> _handleDownload(Request request, String filename) async {
    try {
      final receiveDir = await FileUtils.getReceiveFolder();
      final filePath = '${receiveDir.path}/$filename';
      final file = File(filePath);

      if (!await file.exists()) {
        return Response.notFound(
          jsonEncode({'error': 'File not found'}),
          headers: {'Content-Type': 'application/json'},
        );
      }

      final stat = await file.stat();
      final contentType = _getContentType(filename);

      // Handle range requests for resume support
      final rangeHeader = request.headers['range'];
      if (rangeHeader != null) {
        final range = _parseRangeHeader(rangeHeader, stat.size);
        if (range != null) {
          final (start, end) = range;
          final length = end - start + 1;

          final stream = file.openRead(start, end + 1);
          return Response(
            206,
            body: stream,
            headers: {
              'Content-Type': contentType,
              'Content-Length': length.toString(),
              'Content-Range': 'bytes $start-$end/${stat.size}',
              'Accept-Ranges': 'bytes',
              'Content-Disposition': 'attachment; filename="$filename"',
            },
          );
        }
      }

      // Full file download
      final stream = file.openRead();
      return Response.ok(
        stream,
        headers: {
          'Content-Type': contentType,
          'Content-Length': stat.size.toString(),
          'Accept-Ranges': 'bytes',
          'Content-Disposition': 'attachment; filename="$filename"',
        },
      );
    } catch (e) {
      return Response.internalServerError(
        body: jsonEncode({'error': e.toString()}),
        headers: {'Content-Type': 'application/json'},
      );
    }
  }

  Future<Response> _handleUpload(Request request) async {
    final transferId = _uuid.v4();

    try {
      // Get headers
      final filename = request.headers['x-filename'] ??
          request.headers['X-Filename'] ??
          'unknown';
      final totalSize = int.tryParse(
            request.headers['x-filesize'] ??
                request.headers['X-Filesize'] ??
                '0',
          ) ??
          0;

      if (filename == 'unknown' || totalSize == 0) {
        return Response.badRequest(
          body: jsonEncode({'error': 'Missing filename or filesize header'}),
          headers: {'Content-Type': 'application/json'},
        );
      }

      // Check storage
      if (!await FileUtils.hasEnoughStorage(totalSize + kMinStorageBuffer)) {
        return Response(
          507, // Insufficient Storage
          body: jsonEncode({'error': 'Insufficient storage space'}),
          headers: {'Content-Type': 'application/json'},
        );
      }

      // Get receive folder and create temp file
      final receiveDir = await FileUtils.getReceiveFolder();
      final tempPath = '${receiveDir.path}/.temp_$transferId';
      final tempFile = File(tempPath);
      final sink = tempFile.openWrite();
      _activeUploads[transferId] = sink;

      var bytesReceived = 0;
      final stopwatch = Stopwatch()..start();
      var lastUpdate = 0;

      // Write chunks
      await for (final chunk in request.read()) {
        sink.add(chunk);
        bytesReceived += chunk.length;

        // Broadcast progress every 100ms
        final elapsed = stopwatch.elapsedMilliseconds;
        if (elapsed - lastUpdate >= 100) {
          final speed = elapsed > 0 ? (bytesReceived * 1000) / elapsed : 0.0;
          broadcastProgress(TransferProgress(
            transferId: transferId,
            bytesTransferred: bytesReceived,
            totalBytes: totalSize,
            speedBps: speed,
          ));
          lastUpdate = elapsed;
        }
      }

      await sink.close();
      _activeUploads.remove(transferId);

      // Check if upload was cancelled
      if (!isRunning) {
        await tempFile.delete();
        return Response.badRequest(
          body: jsonEncode({'error': 'Upload cancelled'}),
          headers: {'Content-Type': 'application/json'},
        );
      }

      // Rename temp file to final name
      final uniqueFilename = await FileUtils.generateUniqueFilename(
        receiveDir.path,
        filename,
      );
      final finalPath = '${receiveDir.path}/$uniqueFilename';
      await tempFile.rename(finalPath);

      broadcastCompletion(transferId, uniqueFilename);

      return Response.ok(
        jsonEncode({
          'success': true,
          'savedPath': finalPath,
          'filename': uniqueFilename,
        }),
        headers: {'Content-Type': 'application/json'},
      );
    } catch (e) {
      _activeUploads.remove(transferId);
      broadcastError(transferId, e.toString());
      return Response.internalServerError(
        body: jsonEncode({'error': e.toString()}),
        headers: {'Content-Type': 'application/json'},
      );
    }
  }

  Future<Response> _handleWebSocket(Request request) async {
    final handler = webSocketHandler((WebSocketChannel webSocket) {
      _webSocketClients.add(webSocket);

      webSocket.stream.listen(
        (message) {
          // Handle incoming messages if needed
        },
        onDone: () {
          _webSocketClients.remove(webSocket);
        },
        onError: (error) {
          _webSocketClients.remove(webSocket);
        },
      );
    });

    return handler(request);
  }

  Future<Response> _handleCancelUpload(
      Request request, String transferId) async {
    final sink = _activeUploads.remove(transferId);
    if (sink != null) {
      await sink.close();

      // Delete temp file
      final receiveDir = await FileUtils.getReceiveFolder();
      final tempPath = '${receiveDir.path}/.temp_$transferId';
      final tempFile = File(tempPath);
      if (await tempFile.exists()) {
        await tempFile.delete();
      }
    }

    return Response.ok(
      jsonEncode({'success': true}),
      headers: {'Content-Type': 'application/json'},
    );
  }

  Future<Response> _handlePair(Request request) async {
    // Handle pairing request with PIN validation
    try {
      final body = await request.readAsString();
      final data = jsonDecode(body) as Map<String, dynamic>;
      final pin = data['pin'] as String?;

      // TODO: Validate PIN against generated PIN
      // For now, accept any 6-digit PIN
      if (pin == null || pin.length != 6) {
        return Response.unauthorized(
          jsonEncode({'error': 'Invalid PIN'}),
          headers: {'Content-Type': 'application/json'},
        );
      }

      // Generate and return session token
      final token = _uuid.v4().replaceAll('-', '');

      return Response.ok(
        jsonEncode({
          'success': true,
          'token': token,
          'deviceId': await _getDeviceId(),
        }),
        headers: {'Content-Type': 'application/json'},
      );
    } catch (e) {
      return Response.internalServerError(
        body: jsonEncode({'error': e.toString()}),
        headers: {'Content-Type': 'application/json'},
      );
    }
  }

  // Helpers

  Future<DeviceInfo> _getDeviceInfo() async {
    final deviceInfo = DeviceInfoPlugin();
    final androidInfo = await deviceInfo.androidInfo;
    final packageInfo = await PackageInfo.fromPlatform();
    final ip = await NetworkUtils.getDeviceIP();

    // Get available storage
    final appDir = await getApplicationDocumentsDirectory();
    await appDir.stat();

    return DeviceInfo(
      deviceName: androidInfo.model,
      os: 'Android ${androidInfo.version.release}',
      ip: ip ?? 'Unknown',
      availableStorageBytes: 1024 * 1024 * 1024 * 10, // Placeholder
      appVersion: packageInfo.version,
      port: _server?.port,
    );
  }

  Future<String> _getDeviceId() async {
    final deviceInfo = DeviceInfoPlugin();
    final androidInfo = await deviceInfo.androidInfo;
    return androidInfo.id;
  }

  Middleware _corsMiddleware() {
    return (Handler innerHandler) {
      return (Request request) async {
        if (request.method == 'OPTIONS') {
          return Response.ok('', headers: {
            'Access-Control-Allow-Origin': '*',
            'Access-Control-Allow-Methods': 'GET, POST, DELETE, OPTIONS',
            'Access-Control-Allow-Headers': '*',
          });
        }

        final response = await innerHandler(request);
        return response.change(headers: {
          'Access-Control-Allow-Origin': '*',
          'Access-Control-Allow-Methods': 'GET, POST, DELETE, OPTIONS',
          'Access-Control-Allow-Headers': '*',
        });
      };
    };
  }

  String _getContentType(String filename) {
    final ext = filename.split('.').last.toLowerCase();
    const contentTypes = {
      'jpg': 'image/jpeg',
      'jpeg': 'image/jpeg',
      'png': 'image/png',
      'gif': 'image/gif',
      'webp': 'image/webp',
      'mp4': 'video/mp4',
      'mp3': 'audio/mpeg',
      'pdf': 'application/pdf',
      'txt': 'text/plain',
      'json': 'application/json',
      'zip': 'application/zip',
    };
    return contentTypes[ext] ?? 'application/octet-stream';
  }

  (int, int)? _parseRangeHeader(String header, int fileSize) {
    final match = RegExp(r'bytes=(\d+)-(\d*)').firstMatch(header);
    if (match == null) return null;

    final start = int.tryParse(match.group(1)!) ?? 0;
    final endStr = match.group(2);
    final end = endStr != null && endStr.isNotEmpty
        ? int.tryParse(endStr) ?? fileSize - 1
        : fileSize - 1;

    if (start < 0 || start >= fileSize || end >= fileSize || start > end) {
      return null;
    }

    return (start, end);
  }

  void dispose() {
    _portController.close();
    _statusController.close();
    _progressController.close();
    _completionController.close();
    _errorController.close();
  }
}

/// Helper class for error events
class _TransferErrorEvent {
  final String transferId;
  final String message;

  _TransferErrorEvent(this.transferId, this.message);
}
