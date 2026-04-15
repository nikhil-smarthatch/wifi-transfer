import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:wifi_bridge/providers/settings_provider.dart';

class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final settings = ref.watch(settingsProvider);
    return Scaffold(
      appBar: AppBar(
        title: const Text('Settings'),
      ),
      body: ListView(
        children: [
          // Server Section
          _buildSectionHeader(context, 'Server'),
          ListTile(
            leading: const Icon(Icons.settings_ethernet),
            title: const Text('Server Port'),
            subtitle: const Text('8766'),
            onTap: () {},
          ),
          ListTile(
            leading: const Icon(Icons.folder),
            title: const Text('Receive Folder'),
            subtitle: settings.isLoading
                ? const Text('Loading...')
                : Text(settings.downloadPath ?? 'Not set'),
            trailing: IconButton(
              icon: const Icon(Icons.edit),
              onPressed: () => _showFolderPicker(context, ref),
            ),
            onTap: () => _showFolderPicker(context, ref),
          ),
          SwitchListTile(
            secondary: const Icon(Icons.play_circle),
            title: const Text('Auto-start Server'),
            subtitle: const Text('Start server when app launches'),
            value: false,
            onChanged: (value) {},
          ),

          // Tools Section
          _buildSectionHeader(context, 'Tools'),
          ListTile(
            leading: const Icon(Icons.speed),
            title: const Text('Speed Test'),
            subtitle: const Text('Test your internet speed'),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => context.push('/settings/speedtest'),
          ),

          // About Section
          _buildSectionHeader(context, 'About'),
          const ListTile(
            leading: Icon(Icons.info),
            title: Text('Version'),
            subtitle: Text('1.0.0'),
          ),
          ListTile(
            leading: const Icon(Icons.code),
            title: const Text('Source Code'),
            subtitle: const Text('github.com/wifibridge'),
            onTap: () {},
          ),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(BuildContext context, String title) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 24, 16, 8),
      child: Text(
        title.toUpperCase(),
        style: Theme.of(context).textTheme.labelMedium?.copyWith(
              color: Theme.of(context).colorScheme.primary,
              fontWeight: FontWeight.bold,
            ),
      ),
    );
  }

  Future<void> _showFolderPicker(BuildContext context, WidgetRef ref) async {
    final settings = ref.read(settingsProvider);

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Download Location'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Current:',
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: Colors.grey[600],
                  ),
            ),
            const SizedBox(height: 4),
            Text(
              settings.downloadPath ?? 'Not set',
              style: const TextStyle(fontWeight: FontWeight.w500),
            ),
            const SizedBox(height: 16),
            const Text(
              'Files will be saved to this location when received.',
              style: TextStyle(fontSize: 12),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Close'),
          ),
          TextButton(
            onPressed: () async {
              await ref.read(settingsProvider.notifier).resetToDefault();
              if (context.mounted) {
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Reset to default location')),
                );
              }
            },
            child: const Text('Reset to Default'),
          ),
        ],
      ),
    );
  }
}
