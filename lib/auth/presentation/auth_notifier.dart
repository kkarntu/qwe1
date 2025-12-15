import 'package:flutter/material.dart';
import '../domain/usecases/login.dart';
import '../domain/usecases/register.dart';
import '../domain/usecases/logout.dart';
import '../domain/usecases/get_current_user.dart';
import '../domain/usecases/is_logged_in.dart';
import 'auth_state.dart';

class AuthNotifier extends ChangeNotifier {
  final Login loginUseCase;
  final Register registerUseCase;
  final Logout logoutUseCase;
  final GetCurrentUser getCurrentUserUseCase;
  final IsLoggedIn isLoggedInUseCase;

  AuthState _state = const AuthState();
  AuthState get state => _state;

  AuthNotifier({
    required this.loginUseCase,
    required this.registerUseCase,
    required this.logoutUseCase,
    required this.getCurrentUserUseCase,
    required this.isLoggedInUseCase,
  });

  Future<void> login(String email, String password) async {
    _state = _state.copyWith(isLoading: true, error: null);
    notifyListeners();

    try {
      final user = await loginUseCase(email, password);
      _state = _state.copyWith(user: user, isLoading: false);
    } catch (e) {
      _state = _state.copyWith(error: e.toString(), isLoading: false);
    }

    notifyListeners();
  }

  Future<void> register(String email, String password) async {
    _state = _state.copyWith(isLoading: true, error: null);
    notifyListeners();

    try {
      final user = await registerUseCase(email, password);
      _state = _state.copyWith(user: user, isLoading: false);
    } catch (e) {
      _state = _state.copyWith(error: e.toString(), isLoading: false);
    }

    notifyListeners();
  }

  Future<void> logout() async {
    await logoutUseCase();
    _state = const AuthState();
    notifyListeners();
  }

  Future<void> checkAuthStatus() async {
    _state = _state.copyWith(isLoading: true);
    notifyListeners();

    final isLoggedIn = await isLoggedInUseCase();
    if (isLoggedIn) {
      final user = await getCurrentUserUseCase();
      _state = _state.copyWith(user: user, isLoading: false);
    } else {
      _state = const AuthState();
    }
    notifyListeners();
  }
}