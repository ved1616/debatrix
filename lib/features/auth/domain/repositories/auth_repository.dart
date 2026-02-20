import '../entities/user_entity.dart';

abstract class AuthRepository {
  Future<UserEntity> loginAnonymously();
  Future<void> logout();
}
