import '../entities/message.dart';
import '../repositories/message_repository.dart';

class GetMessageByIdUseCase {
  final MessageRepository repository;

  GetMessageByIdUseCase(this.repository);

  Future<Message> call(int id) {
    return repository.getMessageById(id);
  }
}
