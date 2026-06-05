// Inyección de dependencias manual — feature Auth
// Crea las instancias de abajo hacia arriba: Repository → UseCase → ViewModel

import '../data/repositories/auth_repository_impl.dart';
import '../domain/repositories/auth_repository.dart';
import '../domain/usecases/login_usecase.dart';
import '../domain/usecases/register_usecase.dart';
import '../presentation/viewmodels/auth_viewmodel.dart';

class AuthInjection {
  // Capa data: repositorio concreto
  static AuthRepository get authRepository => AuthRepositoryImpl();

  // Capa domain: casos de uso reciben la abstracción
  static LoginUseCase    get loginUseCase    => LoginUseCase(authRepository);
  static RegisterUseCase get registerUseCase => RegisterUseCase(authRepository);

  // Capa presentation: ViewModel recibe los UseCases
  static AuthViewModel get authViewModel =>
      AuthViewModel(loginUseCase, registerUseCase);
}
