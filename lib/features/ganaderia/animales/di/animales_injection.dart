// Inyección de dependencias manual — feature Animales

import '../data/repositories/animales_repository_impl.dart';
import '../domain/repositories/animales_repository.dart';
import '../domain/usecases/get_animales_usecase.dart';
import '../domain/usecases/crear_animal_usecase.dart';
import '../domain/usecases/actualizar_animal_usecase.dart';
import '../domain/usecases/eliminar_animal_usecase.dart';
import '../presentation/viewmodels/animales_viewmodel.dart';

class AnimalesInjection {
  static AnimalesRepository get animalesRepository => AnimalesRepositoryImpl();

  static GetAnimalesUseCase      get getAnimalesUseCase      => GetAnimalesUseCase(animalesRepository);
  static CrearAnimalUseCase      get crearAnimalUseCase      => CrearAnimalUseCase(animalesRepository);
  static ActualizarAnimalUseCase get actualizarAnimalUseCase => ActualizarAnimalUseCase(animalesRepository);
  static EliminarAnimalUseCase   get eliminarAnimalUseCase   => EliminarAnimalUseCase(animalesRepository);

  static AnimalesViewModel get animalesViewModel => AnimalesViewModel(
    getAnimalesUseCase,
    crearAnimalUseCase,
    actualizarAnimalUseCase,
    eliminarAnimalUseCase,
  );
}
