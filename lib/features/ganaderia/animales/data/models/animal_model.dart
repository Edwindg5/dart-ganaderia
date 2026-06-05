// features/ganaderia/animales/data/models/animal_model.dart
import 'dart:convert';
import '../../domain/entities/animal_entity.dart';

class AnimalModel extends AnimalEntity {
  const AnimalModel({
    required super.id,
    required super.nombre,
    required super.especie,
    required super.peso,
    super.fechaNacimiento,
    required super.vacunas,
  });

  factory AnimalModel.fromJson(Map<String, dynamic> json) {
    List<String> vacunasList = [];
    
    if (json['vacunas'] != null) {
      final rawVacunas = json['vacunas'];
      
      if (rawVacunas is List) {
        vacunasList = List<String>.from(rawVacunas.map((v) => v.toString()));
      } else if (rawVacunas is String) {
        try {
          final decoded = jsonDecode(rawVacunas);
          if (decoded is List) {
            vacunasList = List<String>.from(decoded.map((v) => v.toString()));
          }
        } catch (_) {
          vacunasList = [];
        }
      }
    }

    return AnimalModel(
      id:               int.tryParse(json['id'].toString()) ?? 0,
      nombre:           json['nombre'] ?? '',
      especie:          json['especie'] ?? '',
      peso:             double.tryParse(json['peso'].toString()) ?? 0.0,
      fechaNacimiento:  json['fecha_nacimiento'],
      vacunas:          vacunasList,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'nombre':           nombre,
      'especie':          especie,
      'peso':             peso,
      'fecha_nacimiento': fechaNacimiento,
      'vacunas':          vacunas,
    };
  }
}
