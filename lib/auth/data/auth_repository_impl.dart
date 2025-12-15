import '../domain/entities/user.dart';
import '../domain/repositories/auth_repository.dart';
import 'datasources/auth_datasource.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthDataSource dataSource;

  AuthRepositoryImpl(this.dataSource);

  @override
  Future<User> login(String email, String password) {
    return dataSource.login(email, password);
  }

  @override
  Future<User> register(String email, String password) {
    return dataSource.register(email, password);
  }

  @override
  Future<void> logout() {
    return dataSource.logout();
  }

  @override
  Future<User?> getCurrentUser() {
    return dataSource.getCurrentUser();
  }

  @override
  Future<bool> isLoggedIn() {
    return dataSource.isLoggedIn();
  }
}