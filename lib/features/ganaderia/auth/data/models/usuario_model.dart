// features/ganaderia/auth/data/models/usuario_model.dart
import '../../domain/entities/usuario_entity.dart';

class UsuarioModel extends UsuarioEntity {
  const UsuarioModel({
    required super.id,
    required super.nombre,
    required super.email,
    required super.token,
  });

  factory UsuarioModel.fromJson(Map<String, dynamic> json) {
    return UsuarioModel(
      id:     json['id']     ?? 0,
      nombre: json['nombre'] ?? '',
      email:  json['email']  ?? '',
      token:  json['token']  ?? '',
    );
  }
}
