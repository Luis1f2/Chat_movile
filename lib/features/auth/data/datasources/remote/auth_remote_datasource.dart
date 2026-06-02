import '../../../../../core/constants/api_constants.dart';
import '../../../../../core/http_client.dart';
import '../../models/user_model.dart';

class AuthRemoteDataSource {
  final HttpClient httpClient;

  AuthRemoteDataSource(this.httpClient);

  Future<UserModel> login({
    required String username,
    required String password,
  }) async {
    final response = await httpClient.post(
      ApiConstants.login,
      body: {
        'username': username,
        'password': password,
      },
    );

    return UserModel.fromJson(response['user']);
  }

  Future<void> register({
    required String username,
    required String password,
  }) async {
    await httpClient.post(
      ApiConstants.register,
      body: {
        'username': username,
        'password': password,
      },
    );
  }
}