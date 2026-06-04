//core/theme/app_theme.dart
import 'package:flutter/material.dart';

/// Configuración del tema Material 3 para la aplicación
class AppTheme {
  /// Color primario (verde oscuro)
  static const Color primaryColor = Color(0xFF2E7D32);
  /// Color secundario (verde claro)
  static const Color secondaryColor = Color(0xFF81C784);
  /// Color de fondo (verde muy claro)
  static const Color backgroundColor = Color(0xFFF1F8E9);
  /// Color de error (rojo oscuro)
  static const Color errorColor = Color(0xFFC62828);
  /// Color de texto (verde muy oscuro)
  static const Color textColor = Color(0xFF1B5E20);

  /// Obtiene el tema claro de la aplicación
  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(
        seedColor: primaryColor,
        primary: primaryColor,
        secondary: secondaryColor,
        surface: backgroundColor,
        error: errorColor,
        onSurface: textColor,
      ),
      scaffoldBackgroundColor: backgroundColor,
      appBarTheme: const AppBarTheme(
        backgroundColor: primaryColor,
        foregroundColor: Colors.white,
        centerTitle: true,
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: primaryColor,
          foregroundColor: Colors.white,
          minimumSize: const Size(double.infinity, 50),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: Colors.white,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: primaryColor),
        ),
      ),
    );
  }
}
