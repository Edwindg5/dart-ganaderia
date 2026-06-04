import '../entities/animal_entity.dart';
import '../repositories/animales_repository.dart';

// Caso de uso: obtener lista de animales
class GetAnimalesUseCase {
  final AnimalesRepository repository;
  GetAnimalesUseCase(this.repository);

  Future<List<AnimalEntity>> call(String token) {
    return repository.getAnimales(token);
  }
}
