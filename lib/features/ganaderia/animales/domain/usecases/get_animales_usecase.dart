// features/ganaderia/animales/domain/usecases/get_animales_usecase.dart
import '../entities/animal_entity.dart';
import '../repositories/animales_repository.dart';

class GetAnimalesUseCase {
  final AnimalesRepository repository;
  GetAnimalesUseCase(this.repository);

  Future<List<AnimalEntity>> call(String token) {
    return repository.getAnimales(token);
  }
}
