import '../repositories/friends_repository.dart';

class DeleteContactUseCase {
  final FriendsRepository repository;

  DeleteContactUseCase(this.repository);

  Future<void> call(int contactId) async {
    return repository.deleteContact(contactId);
  }
}
