// features/ganaderia/auth/domain/usecases/register_usecase.dart
import '../entities/usuario_entity.dart';
import '../repositories/auth_repository.dart';

class RegisterUseCase {
  final AuthRepository repository;
  RegisterUseCase(this.repository);

  Future<UsuarioEntity> call(String nombre, String email, String password) {
    return repository.register(nombre, email, password);
  }
}
