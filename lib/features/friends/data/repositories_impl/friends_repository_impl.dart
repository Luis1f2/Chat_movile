import '../../domain/entities/contact.dart';
import '../../domain/entities/friend_user.dart';
import '../../domain/repositories/friends_repository.dart';
import '../datasources/remote/friends_remote_datasource.dart';

class FriendsRepositoryImpl implements FriendsRepository {
  final FriendsRemoteDataSource remoteDataSource;

  FriendsRepositoryImpl(this.remoteDataSource);

  @override
  Future<List<FriendUser>> searchUsers(String username) {
    return remoteDataSource.searchUsers(username);
  }

  @override
  Future<List<Contact>> getContacts() {
    return remoteDataSource.getContacts();
  }

  @override
  Future<Contact> addContact(int contactUserId) {
    return remoteDataSource.addContact(contactUserId);
  }

  @override
  Future<void> deleteContact(int contactId) {
    return remoteDataSource.deleteContact(contactId);
  }
}
