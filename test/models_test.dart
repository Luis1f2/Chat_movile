import 'package:flutter_test/flutter_test.dart';
import 'package:proyecto_movil/features/friends/data/models/contact_model.dart';
import 'package:proyecto_movil/features/friends/data/models/friend_user_model.dart';
import 'package:proyecto_movil/features/auth/data/models/auth_response_model.dart';

void main() {
  group('Models Test', () {
    test('ContactModel.fromJson parses correctly', () {
      final json = {
        'id': 1,
        'user_id': 2,
        'username': 'ana',
        'created_at': '2023-01-01T00:00:00Z',
      };

      final model = ContactModel.fromJson(json);

      expect(model.id, 1);
      expect(model.userId, 2);
      expect(model.username, 'ana');
      expect(model.createdAt, isNotNull);
    });

    test('FriendUserModel.fromJson parses correctly', () {
      final json = {
        'id': '10',
        'username': 'luis',
        'created_at': '2023-01-01T00:00:00Z',
      };

      final model = FriendUserModel.fromJson(json);

      expect(model.id, 10);
      expect(model.username, 'luis');
      expect(model.createdAt, isNotNull);
    });

    test('AuthResponseModel guarda token', () {
      final json = {
        'message': 'OK',
        'user': {'id': 1, 'username': 'luis'},
        'token': 'JWT_TOKEN',
      };

      final model = AuthResponseModel.fromJson(json);

      expect(model.token, 'JWT_TOKEN');
      expect(model.user.username, 'luis');
    });

    test('AuthResponseModel falla si falta token', () {
      final json = {
        'message': 'OK',
        'user': {'id': 1, 'username': 'luis'},
      };

      expect(() => AuthResponseModel.fromJson(json), throwsFormatException);
    });
  });
}
