//core/screens/gps_check_screen.dart
import 'package:flutter/material.dart';
import '../../core/services/fake_gps_detector.dart';

// Pantalla guardia que verifica el GPS antes de entrar al Login
class GpsCheckScreen extends StatefulWidget {
  final Widget siguientePantalla; // A dónde ir si el GPS es real

  const GpsCheckScreen({super.key, required this.siguientePantalla});

  @override
  State<GpsCheckScreen> createState() => _GpsCheckScreenState();
}

class _GpsCheckScreenState extends State<GpsCheckScreen> {
  bool _verificando = true;

  @override
  void initState() {
    super.initState();
    // Verificar GPS al iniciar la pantalla
    _verificarGPS();
  }

  // Método principal de verificación
  Future<void> _verificarGPS() async {
    setState(() => _verificando = true);

    // Pequeña pausa para mostrar la animación
    await Future.delayed(const Duration(milliseconds: 800));

    // Verificar GPS
    final estado = await FakeGPSDetector().verificarUnaVez();

    if (!mounted) return;

    setState(() => _verificando = false);

    // Mostrar resultado según el estado
    if (estado == GPSStatus.real) {
      _mostrarDialogoReal();
    } else if (estado == GPSStatus.falso) {
      _mostrarDialogoFalso();
    } else {
      _mostrarDialogoDesconocido();
    }
  }

  // GPS verificado → permitir acceso
  void _mostrarDialogoReal() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => AlertDialog(
        title: const Text('✅ GPS Verificado'),
        content: const Text('Ubicación real detectada. Acceso permitido.'),
        actions: [
          ElevatedButton(
            style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF2E7D32)),
            onPressed: () {
              Navigator.of(context).pop();
              // Navegar al Login
              Navigator.of(context).pushReplacement(
                MaterialPageRoute(
                    builder: (_) => widget.siguientePantalla),
              );
            },
            child: const Text('Continuar',
                style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }

  // GPS falso → bloquear acceso
  void _mostrarDialogoFalso() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => AlertDialog(
        title: const Text('🚫 GPS Falso Detectado'),
        content: const Text(
            'Se detectó una aplicación de GPS falso activa.\n'
            'Desactívala e intenta de nuevo.'),
        actions: [
          ElevatedButton(
            style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFFC62828)),
            onPressed: () {
              Navigator.of(context).pop();
              // Volver a verificar
              _verificarGPS();
            },
            child: const Text('Reintentar',
                style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }

  // GPS no disponible → pedir activar
  void _mostrarDialogoDesconocido() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => AlertDialog(
        title: const Text('📍 GPS No Disponible'),
        content: const Text(
            'Activa el GPS y acepta los permisos de ubicación para continuar.'),
        actions: [
          ElevatedButton(
            style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF2E7D32)),
            onPressed: () {
              Navigator.of(context).pop();
              _verificarGPS();
            },
            child: const Text('Reintentar',
                style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF1F8E9),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Ícono de ganado
            const Text('🐄', style: TextStyle(fontSize: 80)),
            const SizedBox(height: 24),
            const Text(
              'GanaderíaApp',
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: Color(0xFF2E7D32),
              ),
            ),
            const SizedBox(height: 40),
            if (_verificando) ...[
              // Mostrar carga mientras verifica
              const CircularProgressIndicator(
                color: Color(0xFF2E7D32),
              ),
              const SizedBox(height: 16),
              const Text(
                'Verificando seguridad del dispositivo...',
                style: TextStyle(color: Color(0xFF1B5E20)),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
