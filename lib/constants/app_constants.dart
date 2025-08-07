class AppConstants {
  // API URLs
  static const String baseUrl = 'https://api.ev-intelligrid.com';
  static const String loginEndpoint = '/auth/login';
  static const String registerEndpoint = '/auth/register';
  static const String batteryEndpoint = '/batteries';
  static const String stationsEndpoint = '/stations';

  // Local Storage Keys
  static const String tokenKey = 'auth_token';
  static const String userKey = 'user_data';

  // Map Constants
  static const double initialLatitude = -1.2921;
  static const double initialLongitude = 36.8219;
  static const double initialZoom = 12.0;

  // Battery Types
  static const List<String> batteryTypes = [
    'Lithium-ion 60V',
    'Lithium-ion 48V',
    'LiFePO4 72V'
  ];

  // Vehicle Types
  static const List<String> vehicleTypes = [
    'Boda Boda',
    'Car',
    'Matatu'
  ];
}