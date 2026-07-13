import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

class ApiService {
  // Use 10.0.2.2 for Android Emulator to connect to localhost on the host machine
  final String baseUrl = 'http://10.0.2.2:8080/api';
  
  String? _token;

  Future<void> _loadToken() async {
    final prefs = await SharedPreferences.getInstance();
    _token = prefs.getString('sessionToken');
  }

  Future<Map<String, String>> _getHeaders() async {
    await _loadToken();
    return {
      'Content-Type': 'application/json',
      if (_token != null) 'Authorization': 'Bearer $_token',
    };
  }

  Future<Map<String, dynamic>> login(String email, String password) async {
    final response = await http.post(
      Uri.parse('$baseUrl/auth/login'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({'email': email, 'password': password}),
    );

    final data = jsonDecode(response.body);
    if (response.statusCode == 200 && data['success'] == true) {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('sessionToken', data['sessionToken']);
      _token = data['sessionToken'];
    }
    return data;
  }

  Future<Map<String, dynamic>> register(String name, String email, String password) async {
    final response = await http.post(
      Uri.parse('$baseUrl/auth/register'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({'name': name, 'email': email, 'password': password}),
    );
    return jsonDecode(response.body);
  }

  Future<void> logout() async {
    try {
      final headers = await _getHeaders();
      await http.post(Uri.parse('$baseUrl/auth/logout'), headers: headers);
    } finally {
      final prefs = await SharedPreferences.getInstance();
      await prefs.remove('sessionToken');
      _token = null;
    }
  }

  Future<Map<String, dynamic>> getLatestSensorReading() async {
    final headers = await _getHeaders();
    final response = await http.get(Uri.parse('$baseUrl/sensor-readings/latest'), headers: headers);
    
    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else if (response.statusCode == 204) {
      return {};
    } else {
      throw Exception('Failed to load sensor reading');
    }
  }

  Future<Map<String, dynamic>> getActuatorStatus() async {
    final headers = await _getHeaders();
    final response = await http.get(Uri.parse('$baseUrl/actuator-status'), headers: headers);
    
    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      throw Exception('Failed to load actuator status');
    }
  }
}
