import 'package:flutter_test/flutter_test.dart';
import 'package:proyecto_movil/features/friends/data/models/friendship_model.dart';
import 'package:proyecto_movil/features/friends/data/models/friend_user_model.dart';

void main() {
  group('Models Test', () {
    test('FriendshipModel.fromJson parses correctly', () {
      final json = {
        'id': 1,
        'sender_id': 2,
        'receiver_id': 3,
        'status': 'pending',
        'created_at': '2023-01-01T00:00:00Z',
        'updated_at': '2023-01-01T00:00:00Z',
      };

      final model = FriendshipModel.fromJson(json);

      expect(model.id, 1);
      expect(model.senderId, 2);
      expect(model.receiverId, 3);
      expect(model.status, 'pending');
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
  });
}
