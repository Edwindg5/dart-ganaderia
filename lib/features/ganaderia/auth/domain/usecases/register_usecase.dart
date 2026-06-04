import '../entities/usuario_entity.dart';
import '../repositories/auth_repository.dart';

// Caso de uso: registrar nuevo usuario
class RegisterUseCase {
  final AuthRepository repository;
  RegisterUseCase(this.repository);

  Future<UsuarioEntity> call(String nombre, String email, String password) {
    return repository.register(nombre, email, password);
  }
}
