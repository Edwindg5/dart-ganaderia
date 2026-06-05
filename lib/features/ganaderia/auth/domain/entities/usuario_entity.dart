// features/ganaderia/auth/domain/entities/usuario_entity.dart
class UsuarioEntity {
  final int id;
  final String nombre;
  final String email;
  final String token;

  const UsuarioEntity({
    required this.id,
    required this.nombre,
    required this.email,
    required this.token,
  });
}
