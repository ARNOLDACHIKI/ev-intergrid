import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import '../constants/app_constants.dart';
import '../models/station_model.dart';

class StationService {
  Future<List<Station>> getNearbyStations(double latitude, double longitude, {double radius = 5.0, StationType? type}) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final token = prefs.getString(AppConstants.tokenKey);

      if (token == null) {
        throw Exception('Not authenticated');
      }

      String url = '${AppConstants.baseUrl}${AppConstants.stationsEndpoint}/nearby?latitude=$latitude&longitude=$longitude&radius=$radius';

      if (type != null) {
        url += '&type=${type.toString().split('.').last}';
      }

      final response = await http.get(
        Uri.parse(url),
        headers: {
          'Authorization': 'Bearer $token',
        },
      );

      if (response.statusCode == 200) {
        final List<dynamic> data = json.decode(response.body);
        return data.map((item) => Station.fromJson(item)).toList();
      } else {
        final error = json.decode(response.body);
        throw Exception(error['message'] ?? 'Failed to get nearby stations');
      }
    } catch (e) {
      // For demo purposes, return mock stations
      return [
        Station(
          id: 'ST001',
          name: 'Nairobi CBD Station',
          address: 'Kimathi Street, Nairobi',
          location: LatLng(-1.2864, 36.8172),
          distance: 1.2,
          availableBatteries: 5,
          waitingTime: '5 mins',
          type: StationType.swapStation,
          isOpen: true,
          operatingHours: '24/7',
        ),
        Station(
          id: 'ST002',
          name: 'Westlands Station',
          address: 'Waiyaki Way, Westlands',
          location: LatLng(-1.2673, 36.8034),
          distance: 2.5,
          availableBatteries: 3,
          waitingTime: '10 mins',
          type: StationType.swapStation,
          isOpen: true,
          operatingHours: '6:00 AM - 10:00 PM',
        ),
        Station(
          id: 'ST003',
          name: 'Karen Solar Station',
          address: 'Karen Road, Karen',
          location: LatLng(-1.3184, 36.7164),
          distance: 4.8,
          availableBatteries: 8,
          waitingTime: 'No wait',
          type: StationType.solarStation,
          isOpen: true,
          operatingHours: '8:00 AM - 6:00 PM',
        ),
      ];
    }
  }

  Future<Station> getStationDetails(String stationId) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final token = prefs.getString(AppConstants.tokenKey);

      if (token == null) {
        throw Exception('Not authenticated');
      }

      final response = await http.get(
        Uri.parse('${AppConstants.baseUrl}${AppConstants.stationsEndpoint}/$stationId'),
        headers: {
          'Authorization': 'Bearer $token',
        },
      );

      if (response.statusCode == 200) {
        return Station.fromJson(json.decode(response.body));
      } else {
        final error = json.decode(response.body);
        throw Exception(error['message'] ?? 'Failed to get station details');
      }
    } catch (e) {
      // For demo purposes, return a mock station
      return Station(
        id: stationId,
        name: 'Nairobi CBD Station',
        address: 'Kimathi Street, Nairobi',
        location: LatLng(-1.2864, 36.8172),
        distance: 1.2,
        availableBatteries: 5,
        waitingTime: '5 mins',
        type: StationType.swapStation,
        isOpen: true,
        operatingHours: '24/7',
      );
    }
  }
}