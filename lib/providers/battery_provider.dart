import 'package:flutter/foundation.dart';
import '../models/battery_model.dart';
import '../services/battery_service.dart';

class BatteryProvider with ChangeNotifier {
  final BatteryService _batteryService = BatteryService();

  Battery? _currentBattery;
  List<Battery> _batteryHistory = [];
  bool _isLoading = false;
  String? _error;

  Battery? get currentBattery => _currentBattery;
  List<Battery> get batteryHistory => _batteryHistory;
  bool get isLoading => _isLoading;
  String? get error => _error;

  Future<void> getCurrentBattery() async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      _currentBattery = await _batteryService.getCurrentBattery();
      _error = null;
    } catch (e) {
      _error = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> getBatteryHistory() async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      _batteryHistory = await _batteryService.getBatteryHistory();
      _error = null;
    } catch (e) {
      _error = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<bool> swapBattery(String stationId, String batteryId) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      final newBattery = await _batteryService.swapBattery(stationId, batteryId);
      _currentBattery = newBattery;
      _error = null;
      return true;
    } catch (e) {
      _error = e.toString();
      return false;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<bool> reserveBattery(String stationId, String batteryId) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      final reserved = await _batteryService.reserveBattery(stationId, batteryId);
      _error = null;
      return reserved;
    } catch (e) {
      _error = e.toString();
      return false;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  void resetError() {
    _error = null;
    notifyListeners();
  }
}