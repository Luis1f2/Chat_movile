import '../../domain/entities/user.dart';

class UserModel extends User {
    const UserModel({
    required super.id,
    required super.username,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'] ?? 0,
      username: json['username'] ?? '',
    );
  }
}