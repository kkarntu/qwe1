import 'auth_datasource.dart';
import '../models/user_model.dart';

class AuthDataSourceMock implements AuthDataSource {
  UserModel? _currentUser;

  @override
  Future<UserModel> login(String email, String password) async {
    await Future.delayed(const Duration(seconds: 1));

    _currentUser = UserModel(
      id: 'mock_id_123',
      email: email,
    );

    return _currentUser!;
  }

  @override
  Future<UserModel> register(String email, String password) async {
    await Future.delayed(const Duration(seconds: 1));

    _currentUser = UserModel(
      id: 'mock_id_456',
      email: email,
    );

    return _currentUser!;
  }

  @override
  Future<void> logout() async {
    await Future.delayed(const Duration(milliseconds: 500));
    _currentUser = null;
  }

  @override
  Future<UserModel?> getCurrentUser() async {
    return _currentUser;
  }

  @override
  Future<bool> isLoggedIn() async {
    return _currentUser != null;
  }
}