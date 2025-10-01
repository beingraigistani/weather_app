import 'package:flutter/material.dart';
import '../widgets/setting_tile.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade50,
      appBar: AppBar(
        title: const Text('Settings'),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          SettingTile(
            icon: Icons.dark_mode_outlined,
            title: 'Theme',
            subtitle: 'Light mode',
            trailing: Switch(
              value: false,
              onChanged: (value) {},
            ),
          ),
          SettingTile(
            icon: Icons.thermostat_outlined,
            title: 'Temperature Unit',
            subtitle: 'Celsius (°C)',
            trailing: Switch(
              value: true,
              onChanged: (value) {},
            ),
          ),
          SettingTile(
            icon: Icons.language_outlined,
            title: 'Language',
            subtitle: 'English',
          ),
          SettingTile(
            icon: Icons.notifications_outlined,
            title: 'Notifications',
            subtitle: 'Weather alerts',
            trailing: Switch(
              value: true,
              onChanged: (value) {},
            ),
          ),
          SettingTile(
            icon: Icons.location_on_outlined,
            title: 'Location Services',
            subtitle: 'Allow access',
            trailing: Switch(
              value: true,
              onChanged: (value) {},
            ),
          ),
          const SizedBox(height: 16),
          const SettingTile(
            icon: Icons.info_outline,
            title: 'About App',
            subtitle: 'Version 1.0.0',
          ),
          const SettingTile(
            icon: Icons.privacy_tip_outlined,
            title: 'Privacy Policy',
          ),
          const SettingTile(
            icon: Icons.description_outlined,
            title: 'Terms of Service',
          ),
        ],
      ),
    );
  }
}