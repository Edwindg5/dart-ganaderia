// Inyección de dependencias manual — feature Auth

import '../data/repositories/auth_repository_impl.dart';
import '../domain/repositories/auth_repository.dart';
import '../domain/usecases/login_usecase.dart';
import '../domain/usecases/register_usecase.dart';
import '../presentation/viewmodels/auth_viewmodel.dart';

class AuthInjection {
  static AuthRepository get authRepository => AuthRepositoryImpl();

  static LoginUseCase    get loginUseCase    => LoginUseCase(authRepository);
  static RegisterUseCase get registerUseCase => RegisterUseCase(authRepository);

  static AuthViewModel get authViewModel =>
      AuthViewModel(loginUseCase, registerUseCase);
}
