import 'package:flutter/material.dart';

// Tumhare banaye hue theme aur splash screen ko import kar rahe hain
import 'core/theme/app_theme.dart';
import 'features/auth/screens/splash_screen.dart';

void main() {
  runApp(const DronacharyaApp());
}

class DronacharyaApp extends StatelessWidget {
  const DronacharyaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Dronacharya Classes',
      debugShowCheckedModeBanner:
          false, // Upar right side se 'DEBUG' ka banner hatane ke liye
      theme: AppTheme.lightTheme, // Jo theme humne banaya tha wo apply kiya
      home:
          const DronacharyaSplashScreen(), // App open hote hi Splash Screen dikhegi
    );
  }
}
