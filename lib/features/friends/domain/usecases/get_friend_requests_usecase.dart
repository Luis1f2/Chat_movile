import '../entities/friendship.dart';
import '../repositories/friends_repository.dart';

class GetFriendRequestsUseCase {
  final FriendsRepository repository;

  GetFriendRequestsUseCase(this.repository);

  Future<List<Friendship>> call() {
    return repository.getFriendRequests();
  }
}
