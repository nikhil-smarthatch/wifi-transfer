import 'dart:convert';
import 'dart:math';
import 'dart:typed_data';

import 'package:crypto/crypto.dart';
import 'package:uuid/uuid.dart';

/// Cryptographic utilities for HMAC-SHA256 signing and verification
class CryptoUtils {
  CryptoUtils._();

  static const _uuid = Uuid();
  static final _secureRandom = Random.secure();

  /// Generate a cryptographically secure random token
  static String generateSecureToken(int lengthBytes) {
    final bytes = Uint8List(lengthBytes);
    for (var i = 0; i < lengthBytes; i++) {
      bytes[i] = _secureRandom.nextInt(256);
    }
    return bytesToHex(bytes);
  }

  /// Generate a UUID v4
  static String generateUuid() {
    return _uuid.v4();
  }

  /// Convert bytes to hex string
  static String bytesToHex(Uint8List bytes) {
    return bytes.map((b) => b.toRadixString(16).padLeft(2, '0')).join();
  }

  /// Compute HMAC-SHA256 signature
  static String computeHmacSha256({
    required String key,
    required String message,
  }) {
    final keyBytes = utf8.encode(key);
    final messageBytes = utf8.encode(message);

    final hmac = Hmac(sha256, keyBytes);
    final digest = hmac.convert(messageBytes);

    return bytesToHex(Uint8List.fromList(digest.bytes));
  }

  /// Compute signature for HTTP request
  /// Format: HMAC-SHA256(token, METHOD + path + timestamp)
  static String computeRequestSignature({
    required String token,
    required String method,
    required String path,
    required int timestamp,
  }) {
    final message = '${method.toUpperCase()}$path$timestamp';
    return computeHmacSha256(key: token, message: message);
  }
}
