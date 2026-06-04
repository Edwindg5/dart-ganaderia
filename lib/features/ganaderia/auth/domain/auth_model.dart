//features/ganaderia/auth/domain/auth_model.dart
/// Modelo que representa a un Usuario en el sistema
class Usuario {
  final int id;
  final String nombre;
  final String email;
  final String token;

  Usuario({
    required this.id,
    required this.nombre,
    required this.email,
    required this.token,
  });

  /// Crea una instancia de Usuario desde un mapa JSON
  factory Usuario.fromJson(Map<String, dynamic> json) {
    return Usuario(
      id: json['id'],
      nombre: json['nombre'],
      email: json['email'],
      token: json['token'],
    );
  }

  /// Convierte la instancia de Usuario a un mapa JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'nombre': nombre,
      'email': email,
      'token': token,
    };
  }
}
