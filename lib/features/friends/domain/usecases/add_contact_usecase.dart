import '../entities/contact.dart';
import '../repositories/friends_repository.dart';

class AddContactUseCase {
  final FriendsRepository repository;

  AddContactUseCase(this.repository);

  Future<Contact> call(int contactUserId) async {
    return repository.addContact(contactUserId);
  }
}
