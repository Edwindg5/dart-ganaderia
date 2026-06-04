import '../entities/animal_entity.dart';

// Contrato abstracto — define QUÉ puede hacer el repositorio de animales
abstract class AnimalesRepository {
  Future<List<AnimalEntity>> getAnimales(String token);
  Future<AnimalEntity> crearAnimal(String token, Map<String, dynamic> datos);
  Future<AnimalEntity> actualizarAnimal(String token, int id, Map<String, dynamic> datos);
  Future<bool> eliminarAnimal(String token, int id);
}
