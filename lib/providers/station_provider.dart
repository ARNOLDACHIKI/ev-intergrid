import 'package:flutter/foundation.dart';
import '../models/station_model.dart';
import '../services/station_service.dart';

class StationProvider with ChangeNotifier {
  final StationService _stationService = StationService();

  List<Station> _nearbyStations = [];
  Station? _selectedStation;
  bool _isLoading = false;
  String? _error;
  StationType _selectedFilter = StationType.swapStation;

  List<Station> get nearbyStations => _nearbyStations;
  Station? get selectedStation => _selectedStation;
  bool get isLoading => _isLoading;
  String? get error => _error;
  StationType get selectedFilter => _selectedFilter;

  Future<void> getNearbyStations(double latitude, double longitude, {double radius = 5.0}) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      _nearbyStations = await _stationService.getNearbyStations(
        latitude,
        longitude,
        radius: radius,
        type: _selectedFilter != StationType.swapStation ? _selectedFilter : null,
      );
      _error = null;
    } catch (e) {
      _error = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> getStationDetails(String stationId) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      _selectedStation = await _stationService.getStationDetails(stationId);
      _error = null;
    } catch (e) {
      _error = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}
