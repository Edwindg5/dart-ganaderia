// features/ganaderia/auth/domain/repositories/auth_repository.dart
import '../entities/usuario_entity.dart';

abstract class AuthRepository {
  Future<UsuarioEntity> login(String email, String password);
  Future<UsuarioEntity> register(String nombre, String email, String password);
}
