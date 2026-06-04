//features/ganaderia/animales/data/animales_service.dart
import 'dart:convert';
import 'package:http/http.dart' as http;
import '../../../../core/constants/api_constants.dart';
import '../domain/animal_model.dart';

/// Servicio para gestionar las operaciones CRUD de los animales mediante HTTP
class AnimalesService {
  /// Obtiene la lista de animales del usuario
  Future<List<Animal>> getAnimales(String token) async {
    try {
      final response = await http.get(
        Uri.parse('${ApiConstants.baseUrl}/animales'),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );

      if (response.statusCode == 200) {
        final List<dynamic> data = jsonDecode(response.body);
        return data.map((json) => Animal.fromJson(json)).toList();
      } else {
        throw Exception('Error al cargar animales: ${response.body}');
      }
    } catch (e) {
      throw Exception('Error de conexión: $e');
    }
  }

  /// Crea un nuevo animal
  Future<Animal> crearAnimal(String token, Map<String, dynamic> data) async {
    try {
      final response = await http.post(
        Uri.parse('${ApiConstants.baseUrl}/animales'),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
        body: jsonEncode(data),
      );

      if (response.statusCode == 201 || response.statusCode == 200) {
        return Animal.fromJson(jsonDecode(response.body));
      } else {
        throw Exception('Error al crear animal: ${response.body}');
      }
    } catch (e) {
      throw Exception('Error de conexión: $e');
    }
  }

  /// Actualiza un animal existente
  Future<Animal> actualizarAnimal(String token, int id, Map<String, dynamic> data) async {
    try {
      final response = await http.put(
        Uri.parse('${ApiConstants.baseUrl}/animales/$id'),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
        body: jsonEncode(data),
      );

      if (response.statusCode == 200) {
        return Animal.fromJson(jsonDecode(response.body));
      } else {
        throw Exception('Error al actualizar animal: ${response.body}');
      }
    } catch (e) {
      throw Exception('Error de conexión: $e');
    }
  }

  /// Elimina un animal por su ID
  Future<bool> eliminarAnimal(String token, int id) async {
    try {
      final response = await http.delete(
        Uri.parse('${ApiConstants.baseUrl}/animales/$id'),
        headers: {
          'Authorization': 'Bearer $token',
        },
      );

      return response.statusCode == 200 || response.statusCode == 204;
    } catch (e) {
      throw Exception('Error de conexión: $e');
    }
  }
}
