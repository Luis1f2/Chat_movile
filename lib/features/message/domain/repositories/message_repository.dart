import '../entities/message.dart';

abstract class MessageRepository {
  Future<void> createMessage({
    required int senderId,
    required int receiverId,
    required String content,
  });

  Future<Message> getMessageById(int id);

  Future<List<Message>> getMessages({
    int? userId,
  });
}