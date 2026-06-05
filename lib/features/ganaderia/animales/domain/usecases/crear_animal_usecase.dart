// features/ganaderia/animales/domain/usecases/crear_animal_usecase.dart
import '../entities/animal_entity.dart';
import '../repositories/animales_repository.dart';

class CrearAnimalUseCase {
  final AnimalesRepository repository;
  CrearAnimalUseCase(this.repository);

  Future<AnimalEntity> call(String token, Map<String, dynamic> datos) {
    return repository.crearAnimal(token, datos);
  }
}
