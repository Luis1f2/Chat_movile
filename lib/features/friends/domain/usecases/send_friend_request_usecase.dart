import '../entities/friendship.dart';
import '../repositories/friends_repository.dart';

class SendFriendRequestUseCase {
  final FriendsRepository repository;

  SendFriendRequestUseCase(this.repository);

  Future<Friendship> call(int receiverId) {
    return repository.sendFriendRequest(receiverId);
  }
}
