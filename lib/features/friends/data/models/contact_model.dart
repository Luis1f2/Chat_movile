import '../../domain/entities/contact.dart';

class ContactModel extends Contact {
  const ContactModel({
    required super.id,
    required super.userId,
    required super.username,
    required super.createdAt,
  });

  factory ContactModel.fromJson(Map<String, dynamic> json) {
    return ContactModel(
      id: json['id'] as int,
      userId: json['user_id'] as int,
      username: json['username'] as String,
      createdAt: DateTime.parse(json['created_at'] as String),
    );
  }
}
