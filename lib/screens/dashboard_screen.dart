import 'package:flutter/material.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Sensor Monitoring and Live System Status', style: TextStyle(color: Colors.grey)),
                  Text('Dashboard', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
                ],
              ),
              Chip(
                label: const Text('Online'),
                backgroundColor: Colors.green.withValues(alpha: 0.2),
                avatar: const CircleAvatar(backgroundColor: Colors.green, radius: 4),
              ),
            ],
          ),
          const SizedBox(height: 20),
          GridView.count(
            crossAxisCount: MediaQuery.of(context).size.width > 600 ? 4 : 2,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            crossAxisSpacing: 16,
            mainAxisSpacing: 16,
            children: [
              _buildSensorCard('Temp', 'Temperature', '29.2 °C', 'Low', Colors.blue),
              _buildSensorCard('H2O', 'Moisture', '37.7 %', 'Low', Colors.blue),
              _buildSensorCard('Gas', 'Gas Level', '1447.9 index', 'High', Colors.red),
              _buildSensorCard('RH', 'Humidity', '69.5 %', 'Optimal', Colors.green),
            ],
          ),
          const SizedBox(height: 20),
          _buildActuatorSection(),
        ],
      ),
    );
  }

  Widget _buildSensorCard(String short, String name, String value, String status, Color statusColor) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(short, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            Text(name, style: const TextStyle(color: Colors.grey, fontSize: 12)),
            const Spacer(),
            Text(value, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(color: statusColor.withValues(alpha: 0.2), borderRadius: BorderRadius.circular(4)),
              child: Text(status, style: TextStyle(color: statusColor, fontWeight: FontWeight.bold, fontSize: 10)),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildActuatorSection() {
    return Column(
      children: [
        Row(
          children: [
            Expanded(child: _buildSimpleCard('Fan', 'OFF', 'Triggered when gas > 1199')),
            const SizedBox(width: 16),
            Expanded(child: _buildSimpleCard('Water Spray', 'Cooldown', 'Triggered when moisture < 50%')),
          ],
        ),
        const SizedBox(height: 16),
        _buildSimpleCard('Latest Actuator Activity', 'WATER_SPRAY', 'MOISTURE value 37.7 crossed threshold 50'),
      ],
    );
  }

  Widget _buildSimpleCard(String title, String status, String sub) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 4),
            Text(status, style: const TextStyle(fontSize: 18, color: Colors.blueAccent)),
            const SizedBox(height: 8),
            Text(sub, style: const TextStyle(color: Colors.grey, fontSize: 12)),
          ],
        ),
      ),
    );
  }
}
