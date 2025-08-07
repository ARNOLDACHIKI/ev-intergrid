import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import '../constants/app_constants.dart';
import '../models/battery_model.dart';

class BatteryService {
  Future<Battery> getCurrentBattery() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final token = prefs.getString(AppConstants.tokenKey);

      if (token == null) {
        throw Exception('Not authenticated');
      }

      final response = await http.get(
        Uri.parse('${AppConstants.baseUrl}${AppConstants.batteryEndpoint}/current'),
        headers: {
          'Authorization': 'Bearer $token',
        },
      );

      if (response.statusCode == 200) {
        return Battery.fromJson(json.decode(response.body));
      } else {
        final error = json.decode(response.body);
        throw Exception(error['message'] ?? 'Failed to get current battery');
      }
    } catch (e) {
      // For demo purposes, return a mock battery
      return Battery(
        id: 'BAT-78901',
        chargePercentage: 78,
        type: 'Lithium-ion 60V',
        health: 'Good',
        remainingKm: 45,
        rentalStart: DateTime.now().subtract(Duration(days: 2)),
        rentalFee: 350.0,
        avgConsumption: 0.6,
        co2Saved: 4.5,
        moneySaved: 450.0,
        status: 'active',
      );
    }
  }

  Future<List<Battery>> getBatteryHistory() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final token = prefs.getString(AppConstants.tokenKey);

      if (token == null) {
        throw Exception('Not authenticated');
      }

      final response = await http.get(
        Uri.parse('${AppConstants.baseUrl}${AppConstants.batteryEndpoint}/history'),
        headers: {
          'Authorization': 'Bearer $token',
        },
      );

      if (response.statusCode == 200) {
        final List<dynamic> data = json.decode(response.body);
        return data.map((item) => Battery.fromJson(item)).toList();
      } else {
        final error = json.decode(response.body);
        throw Exception(error['message'] ?? 'Failed to get battery history');
      }
    } catch (e) {
      // For demo purposes, return mock battery history
      return [
        Battery(
          id: 'BAT-78901',
          chargePercentage: 78,
          type: 'Lithium-ion 60V',
          health: 'Good',
          remainingKm: 45,
          rentalStart: DateTime.now().subtract(Duration(days: 2)),
          rentalFee: 350.0,
          avgConsumption: 0.6,
          co2Saved: 4.5,
          moneySaved: 450.0,
          status: 'active',
        ),
        Battery(
          id: 'BAT-45678',
          chargePercentage: 92,
          type: 'Lithium-ion 48V',
          health: 'Excellent',
          remainingKm: 55,
          rentalStart: DateTime.now().subtract(Duration(days: 8)),
          rentalFee: 300.0,
          avgConsumption: 0.5,
          co2Saved: 3.2,
          moneySaved: 350.0,
          status: 'returned',
        ),
      ];
    }
  }

  Future<Battery> swapBattery(String stationId, String batteryId) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final token = prefs.getString(AppConstants.tokenKey);

      if (token == null) {
        throw Exception('Not authenticated');
      }

      final response = await http.post(
        Uri.parse('${AppConstants.baseUrl}${AppConstants.batteryEndpoint}/swap'),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
        body: json.encode({
          'station_id': stationId,
          'battery_id': batteryId,
        }),
      );

      if (response.statusCode == 200) {
        return Battery.fromJson(json.decode(response.body));
      } else {
        final error = json.decode(response.body);
        throw Exception(error['message'] ?? 'Failed to swap battery');
      }
    } catch (e) {
      // For demo purposes, return a mock new battery
      return Battery(
        id: 'BAT-12345',
        chargePercentage: 100,
        type: 'Lithium-ion 60V',
        health: 'Excellent',
        remainingKm: 60,
        rentalStart: DateTime.now(),
        rentalFee: 350.0,
        avgConsumption: 0.0,
        co2Saved: 0.0,
        moneySaved: 0.0,
        status: 'active',
      );
    }
  }

  Future<bool> reserveBattery(String stationId, String batteryId) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final token = prefs.getString(AppConstants.tokenKey);

      if (token == null) {
        throw Exception('Not authenticated');
      }

      final response = await http.post(
        Uri.parse('${AppConstants.baseUrl}${AppConstants.batteryEndpoint}/reserve'),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
        body: json.encode({
          'station_id': stationId,
          'battery_id': batteryId,
        }),
      );

      if (response.statusCode == 200) {
        return true;
      } else {
        final error = json.decode(response.body);
        throw Exception(error['message'] ?? 'Failed to reserve battery');
      }
    } catch (e) {
      // For demo purposes, return success
      return true;
    }
  }
}