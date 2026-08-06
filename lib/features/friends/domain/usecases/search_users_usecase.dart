import '../entities/friend_user.dart';
import '../repositories/friends_repository.dart';

class SearchUsersUseCase {
  final FriendsRepository repository;

  SearchUsersUseCase(this.repository);

  Future<List<FriendUser>> call(String username) async {
    return repository.searchUsers(username);
  }
}
