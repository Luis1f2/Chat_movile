import '../../domain/entities/user.dart';
import '../../domain/repositories/auth_repository.dart';
import '../datasources/remote/auth_remote_datasource.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource remoteDataSource;

  AuthRepositoryImpl(this.remoteDataSource);

  @override
  Future<User> login({
    required String username,
    required String password,
  }) {
    return remoteDataSource.login(
      username: username,
      password: password,
    );
  }

  @override
  Future<void> register({
    required String username,
    required String password,
  }) {
    return remoteDataSource.register(
      username: username,
      password: password,
    );
  }
}