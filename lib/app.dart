// app.dart
import 'package:flutter/material.dart';
import 'core/theme/app_theme.dart';
import 'core/screens/gps_check_screen.dart';
import 'features/ganaderia/auth/presentation/views/login_view.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'GanaderíaApp',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      home: const GpsCheckScreen(
        siguientePantalla: LoginView(),
      ),
    );
  }
}
