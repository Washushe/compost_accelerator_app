import 'package:flutter/material.dart';
import '../services/api_service.dart';

class AppNotification {
  final String title;
  final String message;
  final String time;
  final String type; // 'WARNING', 'INFO', etc.

  AppNotification({
    required this.title,
    required this.message,
    required this.time,
    required this.type,
  });

  factory AppNotification.fromApi(Map<String, dynamic> json) {
    return AppNotification(
      title: json['actionName'] ?? 'Threshold Alert',
      message: json['message'] ?? '',
      time: json['createdAt'] ?? 'Recently',
      type: (json['message']?.toString().toLowerCase().contains('activated') ?? false) ? 'WARNING' : 'INFO',
    );
  }
}

class NotificationProvider extends ChangeNotifier {
  final ApiService _apiService;
  List<AppNotification> _notifications = [];
  bool _isLoading = false;

  NotificationProvider(this._apiService) {
    fetchNotifications();
  }

  List<AppNotification> get notifications => _notifications;
  bool get isLoading => _isLoading;

  Future<void> fetchNotifications() async {
    _isLoading = true;
    notifyListeners();

    try {
      final List<dynamic> logs = await _apiService.getActuatorLogs();
      _notifications = logs.map((log) => AppNotification.fromApi(log)).toList();
    } catch (e) {
      debugPrint('Error fetching notifications: $e');
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}
