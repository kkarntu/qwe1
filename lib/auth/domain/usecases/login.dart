import 'package:myapp/auth/domain/repositories/auth_repository.dart';
import 'package:myapp/auth/domain/entities/user.dart';

class Login {
  final AuthRepository repository;

  Login(this.repository);

  Future<User> call(String email, String password) {
    return repository.login(email, password);
  }
}
