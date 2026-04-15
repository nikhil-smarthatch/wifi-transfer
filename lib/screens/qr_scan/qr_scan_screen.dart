import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import 'package:wifi_bridge/core/constants.dart';
import 'package:wifi_bridge/models/network_stats_model.dart';
import 'package:wifi_bridge/services/discovery_service.dart';

/// Screen for scanning QR codes to pair with desktop
class QrScanScreen extends StatefulWidget {
  const QrScanScreen({super.key});

  @override
  State<QrScanScreen> createState() => _QrScanScreenState();
}

class _QrScanScreenState extends State<QrScanScreen> {
  bool _isLoading = true;
  bool _cameraReady = false;
  String? _errorMessage;
  String? _lastScannedCode;
  MobileScannerController? _controller;

  @override
  void initState() {
    super.initState();
    _initializeCamera();
  }

  Future<void> _initializeCamera() async {
    try {
      _controller = MobileScannerController(
        detectionSpeed: DetectionSpeed.normal,
        facing: CameraFacing.back,
        formats: [BarcodeFormat.qrCode],
      );

      await _controller!.start();

      if (mounted) {
        setState(() {
          _cameraReady = true;
          _isLoading = false;
        });
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _errorMessage =
              'Camera error: $e\n\nPlease ensure:\n1. Camera permission is granted\n2. No other app is using the camera';
          _isLoading = false;
        });
      }
    }
  }

  @override
  void dispose() {
    _controller?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Scan QR Code'),
        actions: [
          if (_cameraReady)
            IconButton(
              icon: const Icon(Icons.flash_on),
              onPressed: () => _controller?.toggleTorch(),
            ),
        ],
      ),
      body: _buildBody(),
    );
  }

  Widget _buildBody() {
    if (_isLoading) {
      return const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircularProgressIndicator(),
            SizedBox(height: 16),
            Text('Initializing camera...'),
          ],
        ),
      );
    }

    if (_errorMessage != null) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(
                Icons.error_outline,
                size: 64,
                color: Colors.red,
              ),
              const SizedBox(height: 16),
              Text(
                _errorMessage!,
                style: Theme.of(context).textTheme.bodyMedium,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: () {
                  setState(() {
                    _isLoading = true;
                    _errorMessage = null;
                  });
                  _initializeCamera();
                },
                child: const Text('Retry'),
              ),
            ],
          ),
        ),
      );
    }

    return Column(
      children: [
        Expanded(
          flex: 5,
          child: Stack(
            children: [
              MobileScanner(
                controller: _controller,
                onDetect: _onDetect,
                errorBuilder: (context, error, child) {
                  return Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(
                          Icons.camera_alt_outlined,
                          size: 64,
                          color: Colors.grey,
                        ),
                        const SizedBox(height: 16),
                        Text(
                          'Camera error: ${error.errorCode}',
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                        const SizedBox(height: 16),
                        ElevatedButton(
                          onPressed: _initializeCamera,
                          child: const Text('Retry'),
                        ),
                      ],
                    ),
                  );
                },
              ),
              // Scan overlay
              Center(
                child: Container(
                  width: 250,
                  height: 250,
                  decoration: BoxDecoration(
                    border: Border.all(
                      color: Theme.of(context).colorScheme.primary,
                      width: 2,
                    ),
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
              // Corner markers
              Positioned(
                top: MediaQuery.of(context).size.height * 0.25 - 125,
                left: MediaQuery.of(context).size.width / 2 - 125,
                child: Container(
                  width: 30,
                  height: 30,
                  decoration: const BoxDecoration(
                    border: Border(
                      top: BorderSide(color: Colors.green, width: 3),
                      left: BorderSide(color: Colors.green, width: 3),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
        Expanded(
          flex: 1,
          child: Container(
            padding: const EdgeInsets.all(16),
            color: Colors.black87,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(
                      Icons.info_outline,
                      color: Colors.white,
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        _lastScannedCode != null
                            ? 'Last scanned: $_lastScannedCode'
                            : 'Point camera at QR code on desktop app',
                        style: const TextStyle(color: Colors.white),
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ],
                ),
                if (_lastScannedCode != null)
                  TextButton(
                    onPressed: () => _processQrCode(_lastScannedCode!),
                    child: const Text(
                      'Use this code',
                      style: TextStyle(color: Colors.greenAccent),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  void _onDetect(BarcodeCapture capture) {
    final barcodes = capture.barcodes;
    for (final barcode in barcodes) {
      final rawValue = barcode.rawValue;
      if (rawValue != null && rawValue != _lastScannedCode) {
        // Haptic feedback
        HapticFeedback.lightImpact();

        setState(() {
          _lastScannedCode = rawValue;
        });

        // Auto-process after short delay
        Future.delayed(const Duration(milliseconds: 500), () {
          if (mounted && _lastScannedCode == rawValue) {
            _processQrCode(rawValue);
          }
        });
        break;
      }
    }
  }

  void _processQrCode(String qrData) {
    // Pause scanning
    _controller?.stop();

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        icon: const Icon(Icons.qr_code_scanner, color: Colors.green, size: 48),
        title: const Text('QR Code Detected'),
        content: Text('Content: $qrData'),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.of(context).pop();
              _controller?.start();
              setState(() {
                _lastScannedCode = null;
              });
            },
            child: const Text('Scan Again'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.of(context).pop();
              _parseAndReturn(qrData);
            },
            child: const Text('Continue'),
          ),
        ],
      ),
    );
  }

  void _parseAndReturn(String qrData) async {
    String? ip;
    int? port;
    String? pin;
    String? deviceId;

    try {
      // Parse wifi-bridge:// protocol
      if (qrData.startsWith('wifi-bridge://')) {
        final uri = Uri.parse(qrData);
        ip = uri.host;
        port = uri.port;
        pin = uri.queryParameters['pin'];
        deviceId = uri.queryParameters['deviceId'];
      }
      // Parse http/https URL
      else if (qrData.startsWith('http://') || qrData.startsWith('https://')) {
        final uri = Uri.parse(qrData);
        ip = uri.host;
        port =
            uri.port != 0 ? uri.port : (qrData.startsWith('https') ? 443 : 80);
        pin = uri.queryParameters['pin'];
      }
      // Parse IP:port format
      else {
        final parts = qrData.split(':');
        if (parts.length >= 2) {
          ip = parts[0];
          port = int.tryParse(parts[1].split('/')[0]);
        } else {
          // Just IP, use default port
          ip = qrData;
          port = kDesktopServerPort;
        }
      }

      if (ip.isEmpty) {
        throw Exception('Could not extract IP address');
      }

      // Complete pairing by calling PC's /pair endpoint
      final pairingResult =
          await _completePairing(ip, port ?? kDesktopServerPort, pin, deviceId);

      if (!pairingResult) {
        throw Exception('Pairing failed - invalid PIN or connection error');
      }

      // Show success feedback
      if (mounted) {
        await _showSuccessDialog(deviceId ?? 'PC Device');
      }

      // Return pairing data with success
      if (mounted) {
        Navigator.of(context).pop({
          'ip': ip,
          'port': port ?? kDesktopServerPort,
          'pin': pin,
          'deviceId': deviceId,
          'raw': qrData,
          'success': true,
        });
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error: $e'),
            backgroundColor: Colors.red,
            action: SnackBarAction(
              label: 'Retry',
              onPressed: () {
                _controller?.start();
                setState(() {
                  _lastScannedCode = null;
                });
              },
            ),
          ),
        );
        _controller?.start();
      }
    }
  }

  Future<void> _showSuccessDialog(String deviceName) async {
    return showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 80,
              height: 80,
              decoration: BoxDecoration(
                color: Colors.green.withValues(alpha: 0.1),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.check_circle,
                color: Colors.green,
                size: 48,
              ),
            ),
            const SizedBox(height: 20),
            const Text(
              'Connection Established!',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 12),
            Text(
              'Successfully paired with $deviceName',
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey[600],
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: () => Navigator.of(context).pop(),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green,
                foregroundColor: Colors.white,
                minimumSize: const Size(200, 48),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: const Text('Continue'),
            ),
          ],
        ),
      ),
    );
  }

  Future<bool> _completePairing(
      String ip, int port, String? pin, String? deviceId) async {
    if (pin == null) {
      return false;
    }

    try {
      final dio = Dio(BaseOptions(
        connectTimeout: kConnectionTimeout,
        receiveTimeout: const Duration(seconds: 10),
      ));

      // Get local device info
      final deviceName =
          Platform.isAndroid ? 'Android Device' : 'Mobile Device';
      const localPort = kDefaultServerPort;

      // Call PC's /pair endpoint
      final response = await dio.post(
        'http://$ip:$port/pair',
        data: {
          'pin': pin,
          'phoneDeviceName': deviceName,
          'phoneIp': await _getLocalIp(),
          'phonePort': localPort,
        },
        options: Options(
          headers: {'Content-Type': 'application/json'},
        ),
      );

      if (response.statusCode == 200) {
        final data = response.data as Map<String, dynamic>;
        final token = data['token'] as String?;
        final pcDeviceName = data['pcDeviceName'] as String?;

        if (token != null) {
          // Store paired device
          final discovery = DiscoveryService();
          final pairedDevice = PairedDevice(
            deviceId: deviceId ?? pcDeviceName ?? 'pc_$ip',
            deviceName: pcDeviceName ?? 'PC',
            ip: ip,
            port: port,
            token: token,
            pairedAt: DateTime.now(),
            isConnected: true,
            lastConnectedAt: DateTime.now(),
          );
          await discovery.storePairedDevice(pairedDevice);
          return true;
        }
      }
      return false;
    } catch (e) {
      debugPrint('Pairing error: $e');
      return false;
    }
  }

  Future<String> _getLocalIp() async {
    try {
      final interfaces = await NetworkInterface.list(
        includeLinkLocal: false,
        type: InternetAddressType.IPv4,
      );
      for (final interface in interfaces) {
        for (final address in interface.addresses) {
          final ip = address.address;
          if (!ip.startsWith('127.') && !ip.startsWith('169.254.')) {
            return ip;
          }
        }
      }
    } catch (_) {}
    return '192.168.1.1';
  }
}
