import '../../domain/entities/user.dart';
import '../../domain/repositories/auth_repository.dart';
import '../datasources/remote/auth_remote_datasource.dart';
import '../../../../../core/session/auth_session_store.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource remoteDataSource;
  final AuthSessionStore sessionStore;

  AuthRepositoryImpl(this.remoteDataSource, this.sessionStore);

  @override
  Future<User> login({
    required String username,
    required String password,
  }) async {
    final authResponse = await remoteDataSource.login(
      username: username,
      password: password,
    );
    sessionStore.saveToken(authResponse.token);
    return authResponse.user;
  }

  @override
  Future<void> register({required String username, required String password}) {
    return remoteDataSource.register(username: username, password: password);
  }
}
