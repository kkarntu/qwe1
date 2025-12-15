import 'package:myapp/auth/domain/repositories/auth_repository.dart';
import 'package:myapp/auth/domain/entities/user.dart';

class Register {
  final AuthRepository repository;

  Register(this.repository);

  Future<User> call(String email, String password) {
    return repository.register(email, password);
  }
}
