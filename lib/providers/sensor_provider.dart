import 'package:cloud_firestore/cloud_firestore.dart';

class SensorData {
  final double temperature;
  final double moisture;
  final double gasLevel;
  final double humidity;
  final String fanStatus;
  final String waterStatus;
  final String lastActivity;

  SensorData({
    this.temperature = 0.0,
    this.moisture = 0.0,
    this.gasLevel = 0.0,
    this.humidity = 0.0,
    this.fanStatus = 'OFF',
    this.waterStatus = 'OFF',
    this.lastActivity = 'Initializing...',
  });

  factory SensorData.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>? ?? {};
    return SensorData(
      temperature: (data['temperature'] ?? 0.0).toDouble(),
      moisture: (data['moisture'] ?? 0.0).toDouble(),
      gasLevel: (data['gas_level'] ?? 0.0).toDouble(),
      humidity: (data['humidity'] ?? 0.0).toDouble(),
      fanStatus: data['fan_status'] ?? 'OFF',
      waterStatus: data['water_status'] ?? 'OFF',
      lastActivity: data['last_activity'] ?? 'No activity',
    );
  }
}

class SensorProvider {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  Stream<SensorData> get sensorStream {
    return _db
        .collection('sensor_readings')
        .doc('live_status')
        .snapshots()
        .map((snapshot) => SensorData.fromFirestore(snapshot));
  }
}
