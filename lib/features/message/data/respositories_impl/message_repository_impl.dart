import '../../domain/entities/message.dart';
import '../../domain/repositories/message_repository.dart';
import '../datasources/remote/message_remote_datasource.dart';

class MessageRepositoryImpl implements MessageRepository {
  final MessageRemoteDataSource remoteDataSource;

  MessageRepositoryImpl(this.remoteDataSource);

  @override
  Future<void> createMessage({
    required int senderId,
    required int receiverId,
    required String content,
  }) {
    return remoteDataSource.createMessage(
      senderId: senderId,
      receiverId: receiverId,
      content: content,
    );
  }

  @override
  Future<Message> getMessageById(int id) {
    return remoteDataSource.getMessageById(id);
  }

  @override
  Future<List<Message>> getMessages({
    int? userId,
  }) {
    return remoteDataSource.getMessages(userId: userId);
  }
}