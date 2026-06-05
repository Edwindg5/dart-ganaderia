// features/ganaderia/animales/domain/entities/animal_entity.dart
class AnimalEntity {
  final int id;
  final String nombre;
  final String especie;
  final double peso;
  final String? fechaNacimiento;
  final List<String> vacunas;

  const AnimalEntity({
    required this.id,
    required this.nombre,
    required this.especie,
    required this.peso,
    this.fechaNacimiento,
    required this.vacunas,
  });
}
