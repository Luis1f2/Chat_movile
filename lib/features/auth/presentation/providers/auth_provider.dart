import 'package:flutter/material.dart';

import '../../domain/entities/user.dart';
import '../../domain/usecases/login_usecase.dart';
import '../../domain/usecases/register_usecase.dart';
import '../../../../core/session/auth_session_store.dart';

class AuthProvider extends ChangeNotifier {
  final LoginUseCase loginUseCase;
  final RegisterUseCase registerUseCase;
  final AuthSessionStore sessionStore;

  AuthProvider({
    required this.loginUseCase,
    required this.registerUseCase,
    required this.sessionStore,
  });

  bool isLoading = false;
  String? errorMessage;
  String? successMessage;
  User? user;

  void clearMessages() {
    errorMessage = null;
    successMessage = null;
    notifyListeners();
  }

  void logout() {
    user = null;
    sessionStore.clear();
    clearMessages();
  }

  Future<bool> login({
    required String username,
    required String password,
  }) async {
    _setLoading(true);

    try {
      user = await loginUseCase(username: username, password: password);

      errorMessage = null;
      successMessage = 'Inicio de sesión correcto.';

      _setLoading(false);
      return true;
    } catch (e) {
      errorMessage = _mapErrorMessage(e);
      successMessage = null;

      _setLoading(false);
      return false;
    }
  }

  Future<bool> register({
    required String username,
    required String password,
  }) async {
    _setLoading(true);

    try {
      await registerUseCase(username: username, password: password);

      errorMessage = null;
      successMessage = 'Usuario registrado correctamente.';

      _setLoading(false);
      return true;
    } catch (e) {
      errorMessage = _mapErrorMessage(e);
      successMessage = null;

      _setLoading(false);
      return false;
    }
  }

  void _setLoading(bool value) {
    isLoading = value;
    notifyListeners();
  }

  String _mapErrorMessage(Object error) {
    final message = error.toString().toLowerCase();

    if (message.contains('xmlhttprequest') ||
        message.contains('failed to fetch') ||
        message.contains('socket') ||
        message.contains('connection') ||
        message.contains('network')) {
      return 'No se pudo conectar con la API. Verifica que el backend esté encendido.';
    }

    if (message.contains('cors')) {
      return 'Error de CORS. La API no permite peticiones desde el navegador.';
    }

    if (message.contains('timeout') || message.contains('timed out')) {
      return 'El servidor tardó demasiado en responder. Intenta nuevamente.';
    }

    if (message.contains('401') ||
        message.contains('credenciales') ||
        message.contains('incorrect')) {
      return 'Usuario o contraseña incorrectos.';
    }

    if (message.contains('400')) {
      return 'Datos inválidos. Revisa el usuario y la contraseña.';
    }

    if (message.contains('404')) {
      return 'No se encontró la ruta solicitada en la API.';
    }

    if (message.contains('409') ||
        message.contains('ya existe') ||
        message.contains('existe')) {
      return 'Ese nombre de usuario ya está registrado.';
    }

    if (message.contains('500')) {
      return 'Error interno del servidor.';
    }

    if (error is Exception && error.toString().contains('ApiException')) {
      return error.toString();
    }

    return 'Ocurrió un error inesperado. Intenta nuevamente.';
  }
}
