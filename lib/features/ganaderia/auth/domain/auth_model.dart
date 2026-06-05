//features/ganaderia/auth/domain/auth_model.dart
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

  factory Usuario.fromJson(Map<String, dynamic> json) {
    return Usuario(
      id: json['id'],
      nombre: json['nombre'],
      email: json['email'],
      token: json['token'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'nombre': nombre,
      'email': email,
      'token': token,
    };
  }
}
