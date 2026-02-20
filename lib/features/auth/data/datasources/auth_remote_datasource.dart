import 'package:firebase_auth/firebase_auth.dart';

abstract class AuthRemoteDataSource {
  Future<UserCredential> loginAnonymously();
  Future<void> logout();
}

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  final FirebaseAuth auth;

  AuthRemoteDataSourceImpl(this.auth);

  @override
  Future<UserCredential> loginAnonymously() async {
    return await auth.signInAnonymously();
  }

  @override
  Future<void> logout() async {
    await auth.signOut();
  }
}
