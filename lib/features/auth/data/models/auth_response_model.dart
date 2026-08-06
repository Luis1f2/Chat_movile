import 'user_model.dart';

class AuthResponseModel {
  final UserModel user;
  final String token;

  const AuthResponseModel({required this.user, required this.token});

  factory AuthResponseModel.fromJson(Map<String, dynamic> json) {
    if (!json.containsKey('user') || !json.containsKey('token')) {
      throw const FormatException('La respuesta no contiene user o token.');
    }

    final token = json['token'] as String;
    if (token.isEmpty) {
      throw const FormatException('El token recibido está vacío.');
    }

    return AuthResponseModel(
      user: UserModel.fromJson(json['user']),
      token: token,
    );
  }
}
