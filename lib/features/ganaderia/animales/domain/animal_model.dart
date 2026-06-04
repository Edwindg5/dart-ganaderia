//feature/ganaderia/animales/domain/animal_model.dart
/// Modelo que representa a un Animal en el sistema
class Animal {
  final int id;
  final String nombre;
  final String especie;
  final double peso;
  final String? fechaNacimiento;
  final List<String> vacunas;

  Animal({
    required this.id,
    required this.nombre,
    required this.especie,
    required this.peso,
    this.fechaNacimiento,
    required this.vacunas,
  });

  /// Crea una instancia de Animal desde un mapa JSON
  factory Animal.fromJson(Map<String, dynamic> json) {
    return Animal(
      id: json['id'],
      nombre: json['nombre'],
      especie: json['especie'],
      peso: (json['peso'] as num).toDouble(),
      fechaNacimiento: json['fechaNacimiento'],
      vacunas: List<String>.from(json['vacunas'] ?? []),
    );
  }

  /// Convierte la instancia de Animal a un mapa JSON para enviar a la API
  Map<String, dynamic> toJson() {
    return {
      'nombre': nombre,
      'especie': especie,
      'peso': peso,
      'fechaNacimiento': fechaNacimiento,
      'vacunas': vacunas,
    };
  }
}
