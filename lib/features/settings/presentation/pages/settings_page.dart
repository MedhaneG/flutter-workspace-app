import 'package:flutter/material.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _buildSection('Appearance', [
            _buildTile(Icons.dark_mode, 'Theme', 'System default'),
            _buildTile(Icons.text_fields, 'Font Size', 'Medium'),
          ]),
          const SizedBox(height: 16),
          _buildSection('Data', [
            _buildTile(Icons.cloud_sync, 'Cloud Sync', 'Enabled'),
            _buildTile(Icons.backup, 'Backup', 'Last: Today'),
            _buildTile(Icons.delete_sweep, 'Clear Data', ''),
          ]),
          const SizedBox(height: 16),
          _buildSection('About', [
            _buildTile(Icons.info, 'Version', '1.0.0'),
            _buildTile(Icons.code, 'Open Source Licenses', ''),
          ]),
        ],
      ),
    );
  }

  Widget _buildSection(String title, List<Widget> tiles) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: Colors.grey)),
        const SizedBox(height: 8),
        Card(child: Column(children: tiles)),
      ],
    );
  }

  Widget _buildTile(IconData icon, String title, String subtitle) {
    return ListTile(leading: Icon(icon), title: Text(title), subtitle: subtitle.isNotEmpty ? Text(subtitle) : null, trailing: const Icon(Icons.chevron_right, size: 18));
  }
}

