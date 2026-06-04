import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'app.dart';
import 'di/injection_container.dart';

// Punto de entrada de la aplicación
void main() {
  WidgetsFlutterBinding.ensureInitialized();

  runApp(
    // MultiProvider registra todos los ViewModels
    // Las instancias vienen del InjectionContainer (inyección manual)
    MultiProvider(
      providers: [
        // context.watch<AuthViewModel>() y context.read<AuthViewModel>()
        // ya funcionan en cualquier widget debajo de este árbol
        ChangeNotifierProvider(
          create: (_) => InjectionContainer.authViewModel,
        ),
        ChangeNotifierProvider(
          create: (_) => InjectionContainer.animalesViewModel,
        ),
      ],
      child: const MyApp(),
    ),
  );
}
