import '../entities/usuario_entity.dart';

// Contrato abstracto — define QUÉ puede hacer el repositorio de auth
// La implementación concreta está en la capa data
abstract class AuthRepository {
  Future<UsuarioEntity> login(String email, String password);
  Future<UsuarioEntity> register(String nombre, String email, String password);
}
