/// Core constants for WiFi Bridge app
library;

// Server configuration
const int kDefaultServerPort = 8766;
const int kDesktopServerPort = 8765;
const int kMinPortRange = 8766;
const int kMaxPortRange = 8780;

// Network configuration
const Duration kConnectionTimeout = Duration(seconds: 10);
const Duration kReceiveTimeout = Duration(seconds: 30);
const Duration kSendTimeout = Duration(seconds: 30);
const int kMaxRetries = 3;

// File transfer configuration
const int kChunkSize = 512 * 1024; // 512KB chunks
const int kMaxConcurrentTransfers = 3;
const int kMinStorageBuffer = 50 * 1024 * 1024; // 50MB buffer

// Timing configuration
const Duration kProgressUpdateInterval = Duration(milliseconds: 100);
const Duration kBandwidthPollInterval = Duration(seconds: 1);
const Duration kLanScanInterval = Duration(seconds: 30);
const Duration kDiscoveryInterval = Duration(seconds: 5);
const Duration kPairingTimeout = Duration(seconds: 60);

// Security configuration
const int kPinLength = 6;
const int kTokenLength = 32;
const int kMaxRequestRate = 20; // requests per second per IP
const int kTimestampToleranceSeconds = 30; // replay protection

// mDNS configuration
const String kMdnsServiceType = '_wifibridge._tcp';
const String kMdnsServiceName = 'WiFi Bridge';

// Storage keys
const String kKeyPrefixPairedDevice = 'paired_';
const String kKeyServerPort = 'server_port';
const String kKeyReceiveFolder = 'receive_folder';
const String kKeyAutoStartServer = 'auto_start_server';
const String kKeyRequireApproval = 'require_approval';
const String kKeyRouterType = 'router_type';
const String kKeyRouterUrl = 'router_url';
const String kKeyRouterUsername = 'router_username';
const String kKeyRouterPassword = 'router_password';
const String kKeyNotificationsEnabled = 'notifications_enabled';
const String kKeyTransferCompleteNotification = 'transfer_complete_notification';
const String kKeyFileReceivedNotification = 'file_received_notification';
const String kKeySpeedTestHistory = 'speed_test_history';

// Database configuration
const String kDatabaseName = 'wifi_bridge.db';
const int kDatabaseVersion = 1;

// HTTP headers
const String kHeaderAuthToken = 'X-Auth-Token';
const String kHeaderSignature = 'X-Signature';
const String kHeaderTimestamp = 'X-Timestamp';
const String kHeaderContentLength = 'Content-Length';
const String kHeaderContentRange = 'Content-Range';
const String kHeaderAcceptRanges = 'Accept-Ranges';

// Notification channels
const String kNotificationChannelServer = 'wifi_bridge_server';
const String kNotificationChannelTransfers = 'wifi_bridge_transfers';
const String kNotificationChannelGeneral = 'wifi_bridge_general';

// Router types
const String kRouterTypeOpenWrt = 'openwrt';
const String kRouterTypeTpLink = 'tplink';
const String kRouterTypeDDWrt = 'ddwrt';

// Speed test configuration
const int kSpeedTestDownloadSize = 10 * 1024 * 1024; // 10MB
const int kSpeedTestUploadSize = 5 * 1024 * 1024; // 5MB
const String kSpeedTestDownloadUrl = 'https://speed.cloudflare.com/__down?bytes=10000000';
const String kSpeedTestUploadUrl = 'https://speed.cloudflare.com/__up';
const int kSpeedTestPingCount = 5;

// UI configuration
const double kDefaultPadding = 16.0;
const double kSmallPadding = 8.0;
const double kLargePadding = 24.0;
const double kCardBorderRadius = 12.0;
const double kButtonBorderRadius = 8.0;
const Duration kAnimationDuration = Duration(milliseconds: 300);
