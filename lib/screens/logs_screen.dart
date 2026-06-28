import 'package:flutter/material.dart';

class LogsScreen extends StatelessWidget {
  const LogsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: const [
        ListTile(
          leading: Icon(Icons.warning, color: Colors.orange),
          title: Text('High Gas Level Detected'),
          subtitle: Text('10:08 AM - Fan has been activated.'),
        ),
        ListTile(
          leading: Icon(Icons.info, color: Colors.blue),
          title: Text('System Update Successful'),
          subtitle: Text('Yesterday - Version 1.0.1 is now live.'),
        ),
        ListTile(
          leading: Icon(Icons.water_drop, color: Colors.blue),
          title: Text('Moisture Below Threshold'),
          subtitle: Text('Yesterday - Water spray initiated.'),
        ),
        ListTile(
          leading: Icon(Icons.history, color: Colors.grey),
          title: Text('Periodic Sensor Sync'),
          subtitle: Text('2 hours ago - Data successfully synced to cloud.'),
        ),
      ],
    );
  }
}
