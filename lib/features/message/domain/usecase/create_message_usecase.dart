import '../repositories/message_repository.dart';

class CreateMessageUseCase {
  final MessageRepository repository;

  CreateMessageUseCase(this.repository);

  Future<void> call({
    required int senderId,
    required int receiverId,
    required String content,
  }) {
    return repository.createMessage(
      senderId: senderId,
      receiverId: receiverId,
      content: content,
    );
  }
}
