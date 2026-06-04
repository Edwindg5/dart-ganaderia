import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../domain/entities/animal_entity.dart';
import '../../domain/usecases/get_animales_usecase.dart';
import '../../domain/usecases/crear_animal_usecase.dart';
import '../../domain/usecases/actualizar_animal_usecase.dart';
import '../../domain/usecases/eliminar_animal_usecase.dart';

// ViewModel de animales — recibe UseCases por inyección de dependencias
class AnimalesViewModel extends ChangeNotifier {
  final GetAnimalesUseCase      _getAnimalesUseCase;
  final CrearAnimalUseCase      _crearAnimalUseCase;
  final ActualizarAnimalUseCase _actualizarAnimalUseCase;
  final EliminarAnimalUseCase   _eliminarAnimalUseCase;

  AnimalesViewModel(
    this._getAnimalesUseCase,
    this._crearAnimalUseCase,
    this._actualizarAnimalUseCase,
    this._eliminarAnimalUseCase,
  );

  // ── Estado observable ─────────────────────────────────────────────
  bool _isLoading            = false;
  String? _errorMessage;
  List<AnimalEntity> _animales = [];

  // ── Getters ───────────────────────────────────────────────────────
  bool get isLoading              => _isLoading;
  String? get errorMessage        => _errorMessage;
  List<AnimalEntity> get animales => _animales;

  // ── Obtener token guardado ────────────────────────────────────────
  Future<String> _obtenerToken() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString('token') ?? '';
  }

  // ── Métodos del CRUD ──────────────────────────────────────────────

  Future<void> cargarAnimales() async {
    _setLoading(true);
    try {
      final token  = await _obtenerToken();
      _animales    = await _getAnimalesUseCase(token);
    } catch (e) {
      _errorMessage = e.toString().replaceAll('Exception: ', '');
    }
    _setLoading(false);
  }

  Future<bool> crearAnimal(Map<String, dynamic> datos) async {
    _setLoading(true);
    try {
      final token       = await _obtenerToken();
      final nuevoAnimal = await _crearAnimalUseCase(token, datos);
      _animales.add(nuevoAnimal);
      _setLoading(false);
      return true;
    } catch (e) {
      _errorMessage = e.toString().replaceAll('Exception: ', '');
      _setLoading(false);
      return false;
    }
  }

  Future<bool> actualizarAnimal(int id, Map<String, dynamic> datos) async {
    _setLoading(true);
    try {
      final token            = await _obtenerToken();
      final animalActualizado = await _actualizarAnimalUseCase(token, id, datos);
      final index            = _animales.indexWhere((a) => a.id == id);
      if (index != -1) _animales[index] = animalActualizado;
      _setLoading(false);
      return true;
    } catch (e) {
      _errorMessage = e.toString().replaceAll('Exception: ', '');
      _setLoading(false);
      return false;
    }
  }

  Future<bool> eliminarAnimal(int id) async {
    _setLoading(true);
    try {
      final token = await _obtenerToken();
      await _eliminarAnimalUseCase(token, id);
      _animales.removeWhere((a) => a.id == id);
      _setLoading(false);
      return true;
    } catch (e) {
      _errorMessage = e.toString().replaceAll('Exception: ', '');
      _setLoading(false);
      return false;
    }
  }

  void _setLoading(bool valor) {
    _isLoading    = valor;
    _errorMessage = null;
    notifyListeners();
  }
}
