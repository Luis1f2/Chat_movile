import '../../domain/entities/friend_user.dart';
import '../../domain/entities/friendship.dart';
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
  Future<List<Friendship>> getFriends() {
    return remoteDataSource.getFriends();
  }

  @override
  Future<List<Friendship>> getFriendRequests() {
    return remoteDataSource.getFriendRequests();
  }

  @override
  Future<Friendship> sendFriendRequest(int receiverId) {
    return remoteDataSource.sendFriendRequest(receiverId);
  }

  @override
  Future<Friendship> acceptFriendRequest(int friendshipId) {
    return remoteDataSource.acceptFriendRequest(friendshipId);
  }

  @override
  Future<void> deleteFriendship(int friendshipId) {
    return remoteDataSource.deleteFriendship(friendshipId);
  }
}
