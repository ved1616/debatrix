import '../../domain/repositories/auth_repository.dart';
import '../../domain/entities/user_entity.dart';
import '../datasources/auth_remote_datasource.dart';
import '../models/user_model.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource remote;

  AuthRepositoryImpl(this.remote);

  @override
  Future<UserEntity> loginAnonymously() async {
    final result = await remote.loginAnonymously();
    return UserModel.fromFirebase(result.user);
  }

  @override
  Future<void> logout() async {
    await remote.logout();
  }
}
