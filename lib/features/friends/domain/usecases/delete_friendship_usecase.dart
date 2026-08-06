import '../repositories/friends_repository.dart';

class DeleteFriendshipUseCase {
  final FriendsRepository repository;

  DeleteFriendshipUseCase(this.repository);

  Future<void> call(int friendshipId) {
    return repository.deleteFriendship(friendshipId);
  }
}
