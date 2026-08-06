import '../repositories/message_repository.dart';

class CreateMessageUseCase {
  final MessageRepository repository;

  CreateMessageUseCase(this.repository);

  Future<void> call({required int receiverId, required String content}) {
    return repository.createMessage(receiverId: receiverId, content: content);
  }
}
