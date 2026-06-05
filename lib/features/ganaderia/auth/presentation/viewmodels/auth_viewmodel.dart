// features/ganaderia/auth/presentation/viewmodels/auth_viewmodel.dart
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../domain/entities/usuario_entity.dart';
import '../../domain/usecases/login_usecase.dart';
import '../../domain/usecases/register_usecase.dart';

class AuthViewModel extends ChangeNotifier {
  final LoginUseCase _loginUseCase;
  final RegisterUseCase _registerUseCase;

  AuthViewModel(this._loginUseCase, this._registerUseCase);

  bool _isLoading       = false;
  String? _errorMessage;
  UsuarioEntity? _usuario;

  bool get isLoading         => _isLoading;
  String? get errorMessage   => _errorMessage;
  UsuarioEntity? get usuario => _usuario;

  Future<bool> login(String email, String password) async {
    _setLoading(true);
    try {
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

  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear();
    _usuario = null;
    notifyListeners();
  }

  Future<String?> getToken() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString('token');
  }

  Future<void> _guardarSesion(UsuarioEntity usuario) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('token',  usuario.token);
    await prefs.setString('nombre', usuario.nombre);
    await prefs.setString('email',  usuario.email);
  }

  void _setLoading(bool valor) {
    _isLoading    = valor;
    _errorMessage = null;
    notifyListeners();
  }
}
