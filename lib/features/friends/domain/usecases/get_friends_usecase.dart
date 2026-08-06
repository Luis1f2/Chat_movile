import '../entities/friendship.dart';
import '../repositories/friends_repository.dart';

class GetFriendsUseCase {
  final FriendsRepository repository;

  GetFriendsUseCase(this.repository);

  Future<List<Friendship>> call() {
    return repository.getFriends();
  }
}
