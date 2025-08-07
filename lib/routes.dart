import 'package:flutter/material.dart';
import 'screens/login_screen.dart';
import 'screens/register_screen.dart';
import 'screens/vehicle_info_screen.dart';
import 'screens/home_screen.dart';
import 'screens/swap_station_screens.dart';
import 'screens/battery_details_screen.dart';

class AppRoutes {
  static const String login = '/login';
  static const String register = '/register';
  static const String vehicleInfo = '/vehicle-info';
  static const String home = '/home';
  static const String swapStations = '/swap-stations';
  static const String batteryDetails = '/battery-details';

  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case login:
        return MaterialPageRoute(builder: (_) => LoginScreen());
      case register:
        return MaterialPageRoute(builder: (_) => RegisterScreen());
      case vehicleInfo:
        return MaterialPageRoute(builder: (_) => VehicleInfoScreen());
      case home:
        return MaterialPageRoute(builder: (_) => HomeScreen());
      case swapStations:
        return MaterialPageRoute(builder: (_) => SwapStationsScreen());
      case batteryDetails:
        return MaterialPageRoute(builder: (_) => BatteryDetailsScreen());
      default:
        return MaterialPageRoute(
          builder: (_) => Scaffold(
            body: Center(
              child: Text('No route defined for ${settings.name}'),
            ),
          ),
        );
    }
  }
}
