// core/services/fake_gps_detector.dart
import 'package:location/location.dart';

enum GPSStatus { desconocido, verificando, real, falso }

class FakeGPSDetector {
  static final FakeGPSDetector _instancia = FakeGPSDetector._interno();
  factory FakeGPSDetector() => _instancia;
  FakeGPSDetector._interno();

  final Location _location = Location();

  Future<GPSStatus> verificarUnaVez() async {
    try {
      PermissionStatus permiso = await _location.requestPermission();
      if (permiso != PermissionStatus.granted) {
        return GPSStatus.desconocido;
      }

      bool gpsActivo = await _location.requestService();
      if (!gpsActivo) {
        return GPSStatus.desconocido;
      }

      LocationData ubicacion = await _location.getLocation();

      bool esMock = ubicacion.isMock ?? false;

      bool precisionRara = ubicacion.accuracy != null &&
          ubicacion.accuracy! < 1.0;

      if (esMock || precisionRara) {
        return GPSStatus.falso;
      }

      return GPSStatus.real;
    } catch (e) {
      return GPSStatus.desconocido;
    }
  }
}
