import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'theme/app_theme.dart';
import 'routes.dart';
import 'providers/auth_provider.dart';
import 'providers/battery_provider.dart';
import 'providers/station_provider.dart';


void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthProvider()),
        ChangeNotifierProvider(create: (_) => BatteryProvider()),
        ChangeNotifierProvider(create: (_) => StationProvider()),
      ],
      child: const EVIntelligridApp(), // Wrap your app with EVIntelligridApp
    ),
  );
}

class EVIntelligridApp extends StatelessWidget {
  const EVIntelligridApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'EV IntelliGrid',
      theme: AppTheme.lightTheme,
      initialRoute: AppRoutes.login, // You can change this to AppRoutes.home, etc.
      onGenerateRoute: AppRoutes.generateRoute,
      debugShowCheckedModeBanner: false,
    );
  }
}
