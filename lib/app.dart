import 'package:flutter/material.dart';
import 'core/theme/app_theme.dart';
import 'core/screens/gps_check_screen.dart';
import 'features/ganaderia/auth/presentation/views/login_view.dart';

// Widget raíz de la aplicación
// Solo configura el tema y la primera pantalla
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'GanaderíaApp',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      // Primera pantalla: verificación de GPS, luego Login
      // La navegación hacia AnimalesListView la maneja login_view.dart
      // cuando el login es exitoso con Navigator.pushReplacement
      home: const GpsCheckScreen(
        siguientePantalla: LoginView(),
      ),
    );
  }
}
