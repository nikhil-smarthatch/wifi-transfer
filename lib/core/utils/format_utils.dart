import 'package:intl/intl.dart';

/// Format bytes to human-readable string
String formatBytes(int bytes, {int decimals = 2}) {
  if (bytes <= 0) return '0 B';

  const suffixes = ['B', 'KB', 'MB', 'GB', 'TB', 'PB'];
  final i = bytes > 0
      ? (bytes.bitLength ~/ 10).clamp(0, suffixes.length - 1)
      : 0;

  if (i == 0) return '$bytes B';

  final value = bytes / (1 << (i * 10));
  return '${value.toStringAsFixed(decimals)} ${suffixes[i]}';
}

/// Format speed in bytes per second
String formatSpeed(double bytesPerSecond, {int decimals = 1}) {
  if (bytesPerSecond <= 0) return '0 B/s';

  const suffixes = ['B/s', 'KB/s', 'MB/s', 'GB/s'];
  final value = bytesPerSecond;
  var i = 0;
  var displayValue = value;

  while (displayValue >= 1024 && i < suffixes.length - 1) {
    displayValue /= 1024;
    i++;
  }

  return '${displayValue.toStringAsFixed(decimals)} ${suffixes[i]}';
}

/// Format duration to human-readable string
String formatDuration(int seconds) {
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

/// Format a timestamp to relative time
String formatRelativeTime(DateTime dateTime) {
  final now = DateTime.now();
  final diff = now.difference(dateTime);

  if (diff.inSeconds < 60) return 'Just now';
  if (diff.inMinutes < 60) return '${diff.inMinutes}m ago';
  if (diff.inHours < 24) return '${diff.inHours}h ago';
  if (diff.inDays < 7) return '${diff.inDays}d ago';
  if (diff.inDays < 30) return '${(diff.inDays / 7).floor()}w ago';
  if (diff.inDays < 365) return '${(diff.inDays / 30).floor()}mo ago';
  return '${(diff.inDays / 365).floor()}y ago';
}

/// Format date time to string
String formatDateTime(DateTime dateTime, {String pattern = 'MMM d, y HH:mm'}) {
  return DateFormat(pattern).format(dateTime);
}

/// Format percentage
String formatPercentage(double value, {int decimals = 1}) {
  final clamped = value.clamp(0.0, 100.0);
  return '${clamped.toStringAsFixed(decimals)}%';
}

/// Format a number with thousand separators
String formatNumber(int number) {
  return NumberFormat('#,##0').format(number);
}

/// Get file extension from filename
String getFileExtension(String filename) {
  final lastDot = filename.lastIndexOf('.');
  if (lastDot == -1) return '';
  return filename.substring(lastDot + 1).toLowerCase();
}

/// Get file name without extension
String getFileNameWithoutExtension(String filename) {
  final lastDot = filename.lastIndexOf('.');
  if (lastDot == -1) return filename;
  return filename.substring(0, lastDot);
}

/// Format latency in milliseconds with color indicator description
String formatLatency(int? latencyMs) {
  if (latencyMs == null) return '--';
  if (latencyMs < 0) return 'Error';
  return '${latencyMs}ms';
}

/// Get latency quality description
String getLatencyQuality(int? latencyMs) {
  if (latencyMs == null) return 'Unknown';
  if (latencyMs < 20) return 'Excellent';
  if (latencyMs < 100) return 'Good';
  if (latencyMs < 300) return 'Fair';
  return 'Poor';
}

/// Format IP address range for display
String formatIpRange(String subnet, int start, int end) {
  return '$subnet.$start - $subnet.$end';
}

/// Format MAC address to standard format (XX:XX:XX:XX:XX:XX)
String formatMacAddress(String? mac) {
  if (mac == null || mac.isEmpty) return 'Unknown';

  // Remove any existing separators and convert to uppercase
  final clean = mac.replaceAll(RegExp(r'[^a-fA-F0-9]'), '').toUpperCase();

  if (clean.length != 12) return mac;

  // Insert colons
  final pairs = <String>[];
  for (var i = 0; i < 12; i += 2) {
    pairs.add(clean.substring(i, i + 2));
  }

  return pairs.join(':');
}

/// Truncate text with ellipsis
String truncateText(String text, int maxLength) {
  if (text.length <= maxLength) return text;
  return '${text.substring(0, maxLength - 3)}...';
}
