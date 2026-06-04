import 'dart:convert';
import 'package:http/http.dart' as http;
import '../../../../../core/constants/api_constants.dart';
import '../../domain/entities/usuario_entity.dart';
import '../../domain/repositories/auth_repository.dart';
import '../models/usuario_model.dart';

// Implementación concreta del AuthRepository
// Hace las llamadas HTTP reales a la API
class AuthRepositoryImpl implements AuthRepository {

  @override
  Future<UsuarioEntity> login(String email, String password) async {
    final response = await http.post(
      Uri.parse(ApiConstants.login),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({'email': email, 'password': password}),
    );

    final data = jsonDecode(response.body);

    // Si la API responde con error, lanzar excepción con el mensaje
    if (response.statusCode != 200 || data['success'] != true) {
      throw Exception(data['message'] ?? 'Error al iniciar sesión');
    }

    // Convertir JSON a UsuarioModel (que extiende UsuarioEntity)
    return UsuarioModel.fromJson(data['data']);
  }

  @override
  Future<UsuarioEntity> register(String nombre, String email, String password) async {
    final response = await http.post(
      Uri.parse(ApiConstants.register),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        'nombre':   nombre,
        'email':    email,
        'password': password,
      }),
    );

    final data = jsonDecode(response.body);

    if (response.statusCode != 201 || data['success'] != true) {
      throw Exception(data['message'] ?? 'Error al registrarse');
    }

    // Después del registro hacemos login automático para obtener el token
    return await login(email, password);
  }
}
