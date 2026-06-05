// main.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'app.dart';
import 'features/ganaderia/auth/di/auth_injection.dart';
import 'features/ganaderia/animales/di/animales_injection.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) => AuthInjection.authViewModel,
        ),
        ChangeNotifierProvider(
          create: (_) => AnimalesInjection.animalesViewModel,
        ),
      ],
      child: const MyApp(),
    ),
  );
}
