import 'package:flutter/material.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool simulationMode = true;
  bool indoorMode = false;
  bool dataSharing = true;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      appBar: AppBar(
        title: const Text('Settings'),
        centerTitle: true,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              decoration: BoxDecoration(
                color: theme.cardColor,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: theme.dividerColor.withValues(alpha: 0.4),
                ),
              ),
              child: Column(
                children: [
                  _buildToggleTile(
                    title: 'Simulation Mode',
                    subtitle: 'Activate virtual environment for testing scenarios.',
                    value: simulationMode,
                    onChanged: (value) => setState(() => simulationMode = value),
                  ),
                  Divider(color: theme.dividerColor.withValues(alpha: 0.2)),
                  _buildToggleTile(
                    title: 'Indoor Mode',
                    subtitle: 'Optimize sensors for indoor navigation and mapping.',
                    value: indoorMode,
                    onChanged: (value) => setState(() => indoorMode = value),
                  ),
                  Divider(color: theme.dividerColor.withValues(alpha: 0.2)),
                  _buildToggleTile(
                    title: 'Data Sharing',
                    subtitle: 'Share anonymous navigation data to improve AI models.',
                    value: dataSharing,
                    onChanged: (value) => setState(() => dataSharing = value),
                    trailing: const Icon(Icons.chevron_right, color: Colors.grey),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: theme.cardColor,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: theme.dividerColor.withValues(alpha: 0.4),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Connected Nodes',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: theme.colorScheme.onSurface,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Wrap(
                    spacing: 20,
                    runSpacing: 8,
                    children: [
                      _nodeItem('Radar Unit'),
                      _nodeItem('Lidar Sensor'),
                      _nodeItem('Camera Feed'),
                      _nodeItem('IMU Sensor'),
                      _nodeItem('Cloud Sync'),
                      _nodeItem('Telemetry', isError: true),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 32),
            OutlinedButton.icon(
              style: OutlinedButton.styleFrom(
                side: BorderSide(color: theme.colorScheme.primary, width: 1.8),
                minimumSize: const Size.fromHeight(52),
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                foregroundColor: theme.colorScheme.primary,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                textStyle: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                ),
              ),
              icon: const Icon(Icons.tune),
              label: const Text('Calibrate GPS'),
              onPressed: () {},
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildToggleTile({
    required String title,
    required String subtitle,
    required bool value,
    required ValueChanged<bool> onChanged,
    Widget? trailing,
  }) {
    return ListTile(
      title: Text(
        title,
        style: const TextStyle(
          fontWeight: FontWeight.w600,
        ),
      ),
      subtitle: Text(
        subtitle,
        style: const TextStyle(fontSize: 11, color: Colors.grey),
      ),
      trailing: trailing ??
          Switch(
            value: value,
            activeColor: Colors.cyanAccent,
            onChanged: onChanged,
          ),
    );
  }

  Widget _nodeItem(String label, {bool isError = false}) {
    final baseColor = isError ? Colors.redAccent : Colors.greenAccent;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: baseColor.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 8,
            height: 8,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: baseColor,
            ),
          ),
          const SizedBox(width: 6),
          Text(
            label,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w500,
              color: baseColor.withValues(alpha: isError ? 0.95 : 0.85),
            ),
          ),
        ],
      ),
    );
  }
}
