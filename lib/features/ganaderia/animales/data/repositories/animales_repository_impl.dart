// features/ganaderia/animales/data/repositories/animales_repository_impl.dart
import 'dart:convert';
import 'package:http/http.dart' as http;
import '../../../../../core/constants/api_constants.dart';
import '../../domain/entities/animal_entity.dart';
import '../../domain/repositories/animales_repository.dart';
import '../models/animal_model.dart';

class AnimalesRepositoryImpl implements AnimalesRepository {

  @override
  Future<List<AnimalEntity>> getAnimales(String token) async {
    final response = await http.get(
      Uri.parse(ApiConstants.animales),
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $token',
      },
    );

    final data = jsonDecode(response.body);
    if (response.statusCode != 200 || data['success'] != true) {
      throw Exception(data['message'] ?? 'Error al cargar animales');
    }

    final List lista = data['data'];
    return lista.map((json) => AnimalModel.fromJson(json)).toList();
  }

  @override
  Future<AnimalEntity> crearAnimal(String token, Map<String, dynamic> datos) async {
    final response = await http.post(
      Uri.parse(ApiConstants.animales),
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $token',
      },
      body: jsonEncode(datos),
    );

    final data = jsonDecode(response.body);
    if (response.statusCode != 201 || data['success'] != true) {
      throw Exception(data['message'] ?? 'Error al crear animal');
    }

    return AnimalModel.fromJson(data['data']);
  }

  @override
  Future<AnimalEntity> actualizarAnimal(String token, int id, Map<String, dynamic> datos) async {
    final response = await http.put(
      Uri.parse('${ApiConstants.animales}/$id'),
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $token',
      },
      body: jsonEncode(datos),
    );

    final data = jsonDecode(response.body);
    if (response.statusCode != 200 || data['success'] != true) {
      throw Exception(data['message'] ?? 'Error al actualizar animal');
    }

    return AnimalModel.fromJson(data['data']);
  }

  @override
  Future<bool> eliminarAnimal(String token, int id) async {
    final response = await http.delete(
      Uri.parse('${ApiConstants.animales}/$id'),
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $token',
      },
    );

    final data = jsonDecode(response.body);
    if (response.statusCode != 200 || data['success'] != true) {
      throw Exception(data['message'] ?? 'Error al eliminar animal');
    }

    return true;
  }
}
