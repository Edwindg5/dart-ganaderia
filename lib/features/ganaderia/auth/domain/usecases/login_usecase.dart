import '../entities/usuario_entity.dart';
import '../repositories/auth_repository.dart';

// Caso de uso: iniciar sesión
// Una clase = una sola acción del negocio
class LoginUseCase {
  final AuthRepository repository;
  LoginUseCase(this.repository);

  Future<UsuarioEntity> call(String email, String password) {
    return repository.login(email, password);
  }
}
