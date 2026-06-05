// features/ganaderia/animales/domain/usecases/actualizar_animal_usecase.dart
import '../entities/animal_entity.dart';
import '../repositories/animales_repository.dart';

class ActualizarAnimalUseCase {
  final AnimalesRepository repository;
  ActualizarAnimalUseCase(this.repository);

  Future<AnimalEntity> call(String token, int id, Map<String, dynamic> datos) {
    return repository.actualizarAnimal(token, id, datos);
  }
}
