import '../entities/friend_user.dart';
import '../entities/friendship.dart';

abstract class FriendsRepository {
  Future<List<FriendUser>> searchUsers(String username);
  Future<List<Friendship>> getFriends();
  Future<List<Friendship>> getFriendRequests();
  Future<Friendship> sendFriendRequest(int receiverId);
  Future<Friendship> acceptFriendRequest(int friendshipId);
  Future<void> deleteFriendship(int friendshipId);
}
