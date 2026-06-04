//core/services/fake_gps_detector.dart
import 'package:location/location.dart';

// Estados posibles del GPS
enum GPSStatus { desconocido, verificando, real, falso }

// Singleton: solo existe una instancia en toda la app
class FakeGPSDetector {
  // Instancia única
  static final FakeGPSDetector _instancia = FakeGPSDetector._interno();
  factory FakeGPSDetector() => _instancia;
  FakeGPSDetector._interno();

  final Location _location = Location();

  // Verifica el GPS una sola vez al entrar a la app
  Future<GPSStatus> verificarUnaVez() async {
    try {
      // Pedir permiso de ubicación al usuario
      PermissionStatus permiso = await _location.requestPermission();
      if (permiso != PermissionStatus.granted) {
        return GPSStatus.desconocido; // No dio permiso
      }

      // Activar GPS si está apagado
      bool gpsActivo = await _location.requestService();
      if (!gpsActivo) {
        return GPSStatus.desconocido; // GPS apagado
      }

      // Obtener ubicación actual
      LocationData ubicacion = await _location.getLocation();

      // CAPA 1: bandera nativa de Android (isMock)
      bool esMock = ubicacion.isMock ?? false;

      // CAPA 2: precisión sospechosamente perfecta (menos de 1 metro)
      bool precisionRara = ubicacion.accuracy != null &&
          ubicacion.accuracy! < 1.0;

      // Si cualquier capa detecta algo raro → es falso
      if (esMock || precisionRara) {
        return GPSStatus.falso;
      }

      return GPSStatus.real;
    } catch (e) {
      // Si hay error, no bloqueamos al usuario
      return GPSStatus.desconocido;
    }
  }
}
