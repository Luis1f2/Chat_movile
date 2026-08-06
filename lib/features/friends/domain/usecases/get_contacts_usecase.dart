import '../entities/contact.dart';
import '../repositories/friends_repository.dart';

class GetContactsUseCase {
  final FriendsRepository repository;

  GetContactsUseCase(this.repository);

  Future<List<Contact>> call() async {
    return repository.getContacts();
  }
}
