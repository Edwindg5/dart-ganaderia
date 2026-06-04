// Inyección de dependencias manual
// Aquí se crean todas las instancias de abajo hacia arriba:
// DataSource/Repository → UseCase → ViewModel
// Esto reemplaza frameworks como get_it

import '../features/ganaderia/auth/data/repositories/auth_repository_impl.dart';
import '../features/ganaderia/auth/domain/repositories/auth_repository.dart';
import '../features/ganaderia/auth/domain/usecases/login_usecase.dart';
import '../features/ganaderia/auth/domain/usecases/register_usecase.dart';
import '../features/ganaderia/auth/presentation/viewmodels/auth_viewmodel.dart';

import '../features/ganaderia/animales/data/repositories/animales_repository_impl.dart';
import '../features/ganaderia/animales/domain/repositories/animales_repository.dart';
import '../features/ganaderia/animales/domain/usecases/get_animales_usecase.dart';
import '../features/ganaderia/animales/domain/usecases/crear_animal_usecase.dart';
import '../features/ganaderia/animales/domain/usecases/actualizar_animal_usecase.dart';
import '../features/ganaderia/animales/domain/usecases/eliminar_animal_usecase.dart';
import '../features/ganaderia/animales/presentation/viewmodels/animales_viewmodel.dart';

// Clase contenedora de todas las dependencias de la app
class InjectionContainer {

  // ── AUTH ────────────────────────────────────────────────────────
  // Capa data: implementación concreta del repositorio
  static AuthRepository get authRepository => AuthRepositoryImpl();

  // Capa domain: casos de uso dependen de la abstracción (AuthRepository)
  static LoginUseCase    get loginUseCase    => LoginUseCase(authRepository);
  static RegisterUseCase get registerUseCase => RegisterUseCase(authRepository);

  // Capa presentation: ViewModel recibe los casos de uso
  static AuthViewModel get authViewModel =>
      AuthViewModel(loginUseCase, registerUseCase);

  // ── ANIMALES ────────────────────────────────────────────────────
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
