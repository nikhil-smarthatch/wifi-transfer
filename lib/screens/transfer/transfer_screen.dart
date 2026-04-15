import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wifi_bridge/models/transfer_model.dart';
import 'package:wifi_bridge/providers/pairing_provider.dart';
import 'package:wifi_bridge/providers/transfer_provider.dart';

class TransferScreen extends StatelessWidget {
  const TransferScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('File Transfer'),
          bottom: const TabBar(
            tabs: [
              Tab(text: 'Send', icon: Icon(Icons.upload)),
              Tab(text: 'Receive', icon: Icon(Icons.download)),
            ],
          ),
        ),
        body: const TabBarView(
          children: [
            _SendTab(),
            _ReceiveTab(),
          ],
        ),
      ),
    );
  }
}

class _SendTab extends ConsumerWidget {
  const _SendTab();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final transferQueue = ref.watch(transferQueueProvider);
    final pairedDevices = ref.watch(pairedDevicesProvider);

    // Get first connected device
    final connectedDevice = pairedDevices.when(
      data: (devices) => devices.where((d) => d.isConnected).firstOrNull,
      loading: () => null,
      error: (_, __) => null,
    );

    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Device Status Card
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  Row(
                    children: [
                      Icon(
                        connectedDevice != null
                            ? Icons.check_circle
                            : Icons.error,
                        color:
                            connectedDevice != null ? Colors.green : Colors.red,
                        size: 24,
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          connectedDevice != null
                              ? 'Sending to: ${connectedDevice.deviceName}'
                              : 'No connected device',
                          style: Theme.of(context).textTheme.titleSmall,
                        ),
                      ),
                    ],
                  ),
                  if (connectedDevice != null) ...[
                    const SizedBox(height: 4),
                    Text(
                      '${connectedDevice.ip}:${connectedDevice.port}',
                      style: TextStyle(
                        color: Colors.grey[600],
                        fontSize: 12,
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          // File Pick Area
          GestureDetector(
            onTap: connectedDevice == null
                ? () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Please pair a device first'),
                        backgroundColor: Colors.orange,
                      ),
                    );
                  }
                : () async {
                    await ref
                        .read(transferQueueProvider.notifier)
                        .pickAndQueueFiles(
                          connectedDevice.ip,
                          connectedDevice.token,
                        );
                  },
            child: Container(
              height: 120,
              decoration: BoxDecoration(
                border: Border.all(
                  color: connectedDevice != null
                      ? Theme.of(context)
                          .colorScheme
                          .primary
                          .withValues(alpha: 0.5)
                      : Colors.grey.withValues(alpha: 0.5),
                  style: BorderStyle.solid,
                ),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.add_circle_outline,
                      size: 48,
                      color: connectedDevice != null
                          ? Theme.of(context).colorScheme.primary
                          : Colors.grey,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      connectedDevice != null
                          ? 'Tap to select files'
                          : 'Pair a device first',
                      style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                            color: connectedDevice != null ? null : Colors.grey,
                          ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(height: 16),

          // Transfer List Header
          if (transferQueue.isNotEmpty)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Transfers (${transferQueue.length})',
                    style: Theme.of(context).textTheme.titleSmall,
                  ),
                  TextButton.icon(
                    onPressed: () {
                      ref.read(transferQueueProvider.notifier).clearCompleted();
                    },
                    icon: const Icon(Icons.clear_all, size: 18),
                    label: const Text('Clear completed'),
                  ),
                ],
              ),
            ),

          // Transfer List
          Expanded(
            child: transferQueue.isEmpty
                ? Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.folder_open,
                          size: 64,
                          color: Colors.grey[400],
                        ),
                        const SizedBox(height: 16),
                        Text(
                          'No files selected',
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'Select files to send to your paired device',
                          style: TextStyle(color: Colors.grey[600]),
                        ),
                      ],
                    ),
                  )
                : ListView.builder(
                    itemCount: transferQueue.length,
                    itemBuilder: (context, index) {
                      final transfer = transferQueue[index];
                      return _TransferItem(transfer: transfer);
                    },
                  ),
          ),
        ],
      ),
    );
  }
}

class _TransferItem extends StatelessWidget {
  final TransferModel transfer;

  const _TransferItem({required this.transfer});

  @override
  Widget build(BuildContext context) {
    final percent = transfer.fileSize > 0
        ? (transfer.bytesTransferred / transfer.fileSize * 100).toInt()
        : 0;
    final speedText = transfer.speedBps > 0
        ? '${(transfer.speedBps / 1024).toStringAsFixed(1)} KB/s'
        : '';

    return Card(
      margin: const EdgeInsets.symmetric(vertical: 4),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: _getStatusColor().withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Icon(
                    _getStatusIcon(),
                    color: _getStatusColor(),
                    size: 20,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        transfer.filename,
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 2),
                      Text(
                        '${_formatFileSize(transfer.fileSize)} • ${_getStatusText()}',
                        style: TextStyle(
                          color: Colors.grey[600],
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ),
                _buildTrailingAction(),
              ],
            ),
            // Progress Bar
            if (transfer.status == TransferStatus.active) ...[
              const SizedBox(height: 12),
              ClipRRect(
                borderRadius: BorderRadius.circular(4),
                child: LinearProgressIndicator(
                  value: transfer.fileSize > 0
                      ? transfer.bytesTransferred / transfer.fileSize
                      : 0,
                  minHeight: 8,
                  backgroundColor: Colors.grey[200],
                  valueColor: AlwaysStoppedAnimation<Color>(
                    Theme.of(context).colorScheme.primary,
                  ),
                ),
              ),
              const SizedBox(height: 8),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    '$percent%',
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 12,
                    ),
                  ),
                  Text(
                    speedText,
                    style: TextStyle(
                      color: Colors.grey[600],
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ],
            // Error message
            if (transfer.status == TransferStatus.failed &&
                transfer.error != null) ...[
              const SizedBox(height: 8),
              Text(
                transfer.error!,
                style: TextStyle(
                  color: Colors.red[700],
                  fontSize: 12,
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildTrailingAction() {
    if (transfer.status == TransferStatus.active) {
      return SizedBox(
        width: 40,
        height: 40,
        child: Stack(
          alignment: Alignment.center,
          children: [
            CircularProgressIndicator(
              value: transfer.fileSize > 0
                  ? transfer.bytesTransferred / transfer.fileSize
                  : null,
              strokeWidth: 3,
            ),
            IconButton(
              icon: const Icon(Icons.close, size: 16),
              onPressed: () {
                // Cancel transfer - TODO
              },
            ),
          ],
        ),
      );
    } else if (transfer.status == TransferStatus.failed) {
      return IconButton(
        icon: const Icon(Icons.refresh, color: Colors.orange),
        onPressed: () {
          // Retry - TODO
        },
      );
    } else if (transfer.status == TransferStatus.done) {
      return const Icon(Icons.check_circle, color: Colors.green);
    }
    return const Icon(Icons.schedule, color: Colors.grey);
  }

  Color _getStatusColor() {
    switch (transfer.status) {
      case TransferStatus.active:
        return Colors.blue;
      case TransferStatus.done:
        return Colors.green;
      case TransferStatus.failed:
        return Colors.red;
      case TransferStatus.cancelled:
        return Colors.grey;
      case TransferStatus.paused:
        return Colors.orange;
      default:
        return Colors.orange;
    }
  }

  IconData _getStatusIcon() {
    switch (transfer.status) {
      case TransferStatus.active:
        return Icons.upload;
      case TransferStatus.done:
        return Icons.check;
      case TransferStatus.failed:
        return Icons.error_outline;
      case TransferStatus.cancelled:
        return Icons.cancel;
      case TransferStatus.paused:
        return Icons.pause;
      default:
        return Icons.schedule;
    }
  }

  String _getStatusText() {
    switch (transfer.status) {
      case TransferStatus.active:
        return 'Sending...';
      case TransferStatus.done:
        return 'Completed';
      case TransferStatus.failed:
        return 'Failed';
      case TransferStatus.cancelled:
        return 'Cancelled';
      case TransferStatus.queued:
        return 'Queued';
      case TransferStatus.paused:
        return 'Paused';
    }
  }

  String _formatFileSize(int bytes) {
    if (bytes >= 1024 * 1024 * 1024) {
      return '${(bytes / (1024 * 1024 * 1024)).toStringAsFixed(2)} GB';
    } else if (bytes >= 1024 * 1024) {
      return '${(bytes / (1024 * 1024)).toStringAsFixed(2)} MB';
    } else if (bytes >= 1024) {
      return '${(bytes / 1024).toStringAsFixed(2)} KB';
    } else {
      return '$bytes B';
    }
  }
}

class _ReceiveTab extends ConsumerWidget {
  const _ReceiveTab();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // TODO: Show incoming transfers from server provider
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.download_done,
            size: 64,
            color: Colors.grey[400],
          ),
          const SizedBox(height: 16),
          Text(
            'Waiting for files...',
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 8),
          Text(
            'Files sent from your PC will appear here',
            style: TextStyle(color: Colors.grey[600]),
          ),
          const SizedBox(height: 24),
          ElevatedButton.icon(
            onPressed: () {
              // Open received files folder - TODO
            },
            icon: const Icon(Icons.folder_open),
            label: const Text('Open Downloads'),
          ),
        ],
      ),
    );
  }
}
