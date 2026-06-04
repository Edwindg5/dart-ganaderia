import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../domain/entities/usuario_entity.dart';
import '../../domain/usecases/login_usecase.dart';
import '../../domain/usecases/register_usecase.dart';

// ViewModel de autenticación — recibe UseCases por inyección de dependencias
// Extiende ChangeNotifier para notificar cambios a la UI con Provider
class AuthViewModel extends ChangeNotifier {
  // Los UseCases se inyectan desde InjectionContainer, no se crean aquí
  final LoginUseCase _loginUseCase;
  final RegisterUseCase _registerUseCase;

  AuthViewModel(this._loginUseCase, this._registerUseCase);

  // ── Estado observable ────────────────────────────────────────────
  bool _isLoading       = false;
  String? _errorMessage;
  UsuarioEntity? _usuario;

  // ── Getters que la UI lee con context.watch ──────────────────────
  bool get isLoading         => _isLoading;
  String? get errorMessage   => _errorMessage;
  UsuarioEntity? get usuario => _usuario;

  // ── Métodos públicos ─────────────────────────────────────────────

  // Inicia sesión — guarda token en SharedPreferences al tener éxito
  Future<bool> login(String email, String password) async {
    _setLoading(true);
    try {
      // Llama al UseCase, que llama al Repository, que llama al DataSource
      _usuario = await _loginUseCase(email, password);
      await _guardarSesion(_usuario!);
      _setLoading(false);
      return true;
    } catch (e) {
      _errorMessage = e.toString().replaceAll('Exception: ', '');
      _setLoading(false);
      return false;
    }
  }

  // Registra nuevo usuario
  Future<bool> register(String nombre, String email, String password) async {
    _setLoading(true);
    try {
      _usuario = await _registerUseCase(nombre, email, password);
      await _guardarSesion(_usuario!);
      _setLoading(false);
      return true;
    } catch (e) {
      _errorMessage = e.toString().replaceAll('Exception: ', '');
      _setLoading(false);
      return false;
    }
  }

  // Cierra sesión y limpia datos locales
  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear();
    _usuario = null;
    notifyListeners();
  }

  // Devuelve el token guardado (lo usa AnimalesViewModel)
  Future<String?> getToken() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString('token');
  }

  // ── Métodos privados ─────────────────────────────────────────────

  Future<void> _guardarSesion(UsuarioEntity usuario) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('token',  usuario.token);
    await prefs.setString('nombre', usuario.nombre);
  }

  // Actualiza isLoading y notifica a todos los widgets que escuchan
  void _setLoading(bool valor) {
    _isLoading    = valor;
    _errorMessage = null;
    notifyListeners();
  }
}
