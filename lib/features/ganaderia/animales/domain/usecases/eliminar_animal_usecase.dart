// features/ganaderia/animales/domain/usecases/eliminar_animal_usecase.dart
import '../repositories/animales_repository.dart';

class EliminarAnimalUseCase {
  final AnimalesRepository repository;
  EliminarAnimalUseCase(this.repository);

  Future<bool> call(String token, int id) {
    return repository.eliminarAnimal(token, id);
  }
}
