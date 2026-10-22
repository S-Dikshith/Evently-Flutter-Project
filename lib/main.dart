import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'models/venue.dart';
import 'models/booking.dart';
import 'services/app_storage.dart';
import 'screens/splash_screen.dart';
import 'theme/app_theme.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final storage = AppStorage(await SharedPreferences.getInstance());
  runApp(EventlyApp(storage: storage));
}

class EventlyApp extends StatelessWidget {
  final AppStorage storage;
  const EventlyApp({super.key, required this.storage});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Evently',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      home: SplashScreen(storage: storage),
    );
  }
}
