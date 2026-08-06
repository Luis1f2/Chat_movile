import '../../domain/entities/contact.dart';
import '../../domain/entities/friend_user.dart';

abstract class FriendsRepository {
  Future<List<FriendUser>> searchUsers(String username);
  Future<List<Contact>> getContacts();
  Future<Contact> addContact(int contactUserId);
  Future<void> deleteContact(int contactId);
}
