import '../repositories/auth_repository.dart';
import '../entities/user_entity.dart';

class LoginAnonymously {
  final AuthRepository repository;

  LoginAnonymously(this.repository);

  Future<UserEntity> call() async {
    return await repository.loginAnonymously();
  }
}
