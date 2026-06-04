// Constantes de conexión con la API desplegada en AWS
class ApiConstants {
  // IP pública del servidor en AWS — puerto 3000
  // IMPORTANTE: para emulador Android usar 10.0.2.2, para dispositivo físico o AWS usar la IP real
  static const String baseUrl = 'http://32.192.149.204:3000/api';

  // Endpoints de autenticación
  static const String login    = '$baseUrl/auth/login';
  static const String register = '$baseUrl/auth/register';

  // Endpoint de animales
  static const String animales = '$baseUrl/animales';
}
