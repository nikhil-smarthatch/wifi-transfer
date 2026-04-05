# WiFi Bridge

A complete, production-ready Flutter Android application for WiFi file transfer between Android devices and Windows/Mac/Linux computers, with WiFi network monitoring capabilities.

## Features

### File Transfer
- **Phone HTTP Server**: Runs on port 8766 using `shelf`
- **HTTP Client**: Connects to desktop server on port 8765 using `dio`
- **File Upload/Download**: Chunked transfers with progress tracking
- **Transfer Queue**: Max 3 concurrent transfers with persistence
- **WebSocket**: Real-time progress updates
- **File Picker**: Select multiple files for transfer

### Network Monitor
- **LAN Scanner**: Discover all devices on the network
- **Device Information**: IP, MAC, hostname, vendor, latency
- **Bandwidth Monitoring**: Real-time Rx/Tx speed using Android TrafficStats
- **Speed Test**: Internet speed test with ping, download, upload

### Security
- **Device Pairing**: QR code based pairing with 6-digit PIN
- **Session Tokens**: HMAC-SHA256 signatures
- **Rate Limiting**: Max 20 requests/second
- **Replay Protection**: 30-second timestamp tolerance

## Project Structure

```
wifi_bridge/
├── android/app/src/main/
│   ├── AndroidManifest.xml
│   └── kotlin/com/wifibridge/app/
│       ├── MainActivity.kt
│       ├── BandwidthPlugin.kt
│       └── ForegroundService.kt
├── lib/
│   ├── core/
│   │   ├── constants.dart
│   │   ├── extensions.dart
│   │   └── utils/
│   │       ├── file_utils.dart
│   │       ├── format_utils.dart
│   │       └── network_utils.dart
│   ├── models/
│   │   ├── device_model.dart
│   │   ├── network_stats_model.dart
│   │   └── transfer_model.dart
│   ├── providers/
│   │   ├── devices_provider.dart
│   │   ├── network_stats_provider.dart
│   │   ├── pairing_provider.dart
│   │   ├── server_provider.dart
│   │   └── transfer_provider.dart
│   ├── services/
│   │   ├── bandwidth_service.dart
│   │   ├── discovery_service.dart
│   │   ├── http_client_service.dart
│   │   ├── http_server_service.dart
│   │   └── lan_scanner_service.dart
│   ├── screens/
│   │   ├── home/home_screen.dart
│   │   ├── network/network_screen.dart
│   │   ├── settings/settings_screen.dart
│   │   ├── speedtest/speedtest_screen.dart
│   │   └── transfer/transfer_screen.dart
│   ├── theme/
│   │   ├── app_colors.dart
│   │   └── app_theme.dart
│   ├── app.dart
│   └── main.dart
├── pubspec.yaml
└── README.md
```

## Setup Instructions

### Prerequisites
- Flutter SDK (latest stable)
- Android Studio / VS Code
- Android device or emulator (API 26+)

### Installation

1. **Install Flutter dependencies:**
   ```bash
   flutter pub get
   ```

2. **Generate Freezed models and Riverpod providers:**
   ```bash
   dart run build_runner build --delete-conflicting-outputs
   ```

3. **Run the app:**
   ```bash
   flutter run
   ```

### Build Release APK

```bash
flutter build apk --release
```

## Architecture

### State Management
- **Riverpod**: For reactive state management
- Providers for server status, network stats, transfers, devices, and pairing

### Navigation
- **GoRouter**: Declarative routing with `StatefulShellRoute` for bottom navigation
- Routes: `/`, `/transfer`, `/network`, `/settings`, `/settings/speedtest`

### Native Code
- **BandwidthPlugin.kt**: MethodChannel for Android TrafficStats
- **ForegroundService.kt**: Keeps HTTP server running in background

### Dependencies

Key dependencies used:
- `flutter_riverpod` - State management
- `go_router` - Navigation
- `shelf`, `shelf_router` - HTTP server
- `dio` - HTTP client
- `freezed`, `json_serializable` - Code generation
- `multicast_dns` - mDNS discovery
- `permission_handler` - Android permissions
- `file_picker` - File selection
- `google_fonts` - Typography

See `pubspec.yaml` for complete dependency list.

## Permissions

The app requires the following Android permissions:
- `INTERNET` - Network communication
- `ACCESS_NETWORK_STATE` - Check connectivity
- `ACCESS_WIFI_STATE` - WiFi information
- `ACCESS_FINE_LOCATION` - Network scanning
- `READ_EXTERNAL_STORAGE` - File access
- `WRITE_EXTERNAL_STORAGE` - Save received files
- `FOREGROUND_SERVICE` - Background server
- `POST_NOTIFICATIONS` - Android 13+ notifications

## Configuration

### Server Port
Default: 8766 (configurable in Settings)

### Desktop Companion
For desktop file transfer, install the companion app on your computer which runs an HTTP server on port 8765.

## Development

### Code Generation
After modifying any Freezed models or Riverpod providers, run:
```bash
dart run build_runner build --delete-conflicting-outputs
```

### Hot Reload
During development:
```bash
flutter run --hot
```

## License

MIT License - See LICENSE file for details.

## Contributing

Contributions are welcome! Please follow the existing code style and add tests for new features.
# wifi-transfer
