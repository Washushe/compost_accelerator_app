import 'package:flutter/material.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: [
        SwitchListTile(value: true, onChanged: (v) {}, title: const Text('Notifications')),
        SwitchListTile(value: false, onChanged: (v) {}, title: const Text('Dark Mode')),
        ListTile(title: const Text('Account Profile'), trailing: const Icon(Icons.chevron_right), onTap: () {}),
        ListTile(title: const Text('Sensor Calibration'), trailing: const Icon(Icons.chevron_right), onTap: () {}),
        ListTile(title: const Text('About App'), subtitle: const Text('v1.0.0'), onTap: () {}),
      ],
    );
  }
}
