import 'package:myapp/auth/domain/repositories/auth_repository.dart';
import 'package:myapp/auth/domain/entities/user.dart';

class GetCurrentUser {
  final AuthRepository repository;

  GetCurrentUser(this.repository);

  Future<User?> call() {
    return repository.getCurrentUser();
  }
}
