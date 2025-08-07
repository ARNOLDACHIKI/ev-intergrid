import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import '../constants/app_constants.dart';
import '../models/user_model.dart';

class AuthService {
  Future<Map<String, dynamic>> login(String phone, String password) async {
    try {
      final response = await http.post(
        Uri.parse('${AppConstants.baseUrl}${AppConstants.loginEndpoint}'),
        headers: {'Content-Type': 'application/json'},
        body: json.encode({
          'phone_number': phone,
          'password': password,
        }),
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        // Save token to local storage
        await _saveToken(data['token']);
        return data;
      } else {
        final error = json.decode(response.body);
        throw Exception(error['message'] ?? 'Failed to login');
      }
    } catch (e) {
      // For demo purposes, simulate a successful login
      if (phone == '1234567890' && password == 'password') {
        final mockData = _getMockUserData(phone);
        await _saveToken('mock_token');
        return mockData;
      }
      rethrow;
    }
  }

  Future<Map<String, dynamic>> register(String name, String phone, String password, {String? email}) async {
    try {
      final response = await http.post(
        Uri.parse('${AppConstants.baseUrl}${AppConstants.registerEndpoint}'),
        headers: {'Content-Type': 'application/json'},
        body: json.encode({
          'name': name,
          'phone_number': phone,
          'password': password,
          'email': email,
        }),
      );

      if (response.statusCode == 201) {
        final data = json.decode(response.body);
        // Save token to local storage
        await _saveToken(data['token']);
        return data;
      } else {
        final error = json.decode(response.body);
        throw Exception(error['message'] ?? 'Failed to register');
      }
    } catch (e) {
      // For demo purposes, simulate a successful registration
      final mockData = _getMockUserData(phone, name: name, email: email);
      await _saveToken('mock_token');
      return mockData;
    }
  }

  Future<User> updateVehicleInfo(Vehicle vehicle) async {
    try {
      final token = await _getToken();
      if (token == null) {
        throw Exception('Not authenticated');
      }

      final response = await http.put(
        Uri.parse('${AppConstants.baseUrl}/user/vehicle'),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
        body: json.encode(vehicle.toJson()),
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        return User.fromJson(data);
      } else {
        final error = json.decode(response.body);
        throw Exception(error['message'] ?? 'Failed to update vehicle info');
      }
    } catch (e) {
      // For demo purposes, return a mock user with updated vehicle
      final prefs = await SharedPreferences.getInstance();
      final userData = prefs.getString('user_data');
      if (userData != null) {
        final user = User.fromJson(json.decode(userData));
        final updatedUser = user.copyWith(vehicle: vehicle);
        await prefs.setString('user_data', json.encode(updatedUser.toJson()));
        return updatedUser;
      }
      throw Exception('Failed to update vehicle info');
    }
  }

  Future<Map<String, dynamic>> checkSession() async {
    final token = await _getToken();
    if (token == null) {
      throw Exception('No active session');
    }

    try {
      final response = await http.get(
        Uri.parse('${AppConstants.baseUrl}/user/me'),
        headers: {
          'Authorization': 'Bearer $token',
        },
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        return {'token': token, 'user': data};
      } else {
        throw Exception('Session expired');
      }
    } catch (e) {
      // For demo purposes, check if we have saved user data
      final prefs = await SharedPreferences.getInstance();
      final userData = prefs.getString('user_data');
      if (userData != null) {
        return {'token': token, 'user': json.decode(userData)};
      }
      throw Exception('No active session');
    }
  }

  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(AppConstants.tokenKey);
    await prefs.remove('user_data');
  }

  Future<void> _saveToken(String token) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(AppConstants.tokenKey, token);
  }

  Future<String?> _getToken() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(AppConstants.tokenKey);
  }

  // Helper method to generate mock user data for demo purposes
  Map<String, dynamic> _getMockUserData(String phone, {String? name, String? email}) {
    final userData = {
      'id': '12345',
      'name': name ?? 'John Doe',
      'phone_number': phone,
      'email': email,
      'vehicle': null,
      'active_rentals': [],
      'recent_transactions': [
        {
          'id': 'tx1',
          'title': 'Battery Rental',
          'location': 'Nairobi CBD Station',
          'time': DateTime.now().subtract(Duration(days: 2)).toIso8601String(),
          'amount': 350.0,
          'battery_id': 'BAT-78901',
        },
        {
          'id': 'tx2',
          'title': 'Battery Swap',
          'location': 'Westlands Station',
          'time': DateTime.now().subtract(Duration(days: 5)).toIso8601String(),
          'amount': 150.0,
          'battery_id': 'BAT-45678',
        }
      ]
    };

    // Save user data to shared preferences for demo
    SharedPreferences.getInstance().then((prefs) {
      prefs.setString('user_data', json.encode(userData));
    });

    return {'token': 'mock_token', 'user': userData};
  }
}