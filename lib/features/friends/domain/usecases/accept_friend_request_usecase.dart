import '../entities/friendship.dart';
import '../repositories/friends_repository.dart';

class AcceptFriendRequestUseCase {
  final FriendsRepository repository;

  AcceptFriendRequestUseCase(this.repository);

  Future<Friendship> call(int friendshipId) {
    return repository.acceptFriendRequest(friendshipId);
  }
}
