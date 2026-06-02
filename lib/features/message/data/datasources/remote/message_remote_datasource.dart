import '../../../../../core/constants/api_constants.dart';
import '../../../../../core/http_client.dart';
import '../../models/message_model.dart';

class MessageRemoteDataSource {
  final HttpClient httpClient;

  MessageRemoteDataSource(this.httpClient);

  Future<void> createMessage({
    required int senderId,
    required int receiverId,
    required String content,
  }) async {
    await httpClient.post(
      ApiConstants.messages,
      body: {
        'sender_id': senderId,
        'receiver_id': receiverId,
        'content': content,
      },
    );
  }

  Future<MessageModel> getMessageById(int id) async {
    final response = await httpClient.get(
      '${ApiConstants.messages}/$id',
    );

    return MessageModel.fromJson(response['message']);
  }

  Future<List<MessageModel>> getMessages({
    int? userId,
  }) async {
    final url = userId == null
        ? '${ApiConstants.messages}/poll'
        : '${ApiConstants.messages}/poll?user_id=$userId';

    final response = await httpClient.get(url);

    final list = response['messages'] as List<dynamic>? ?? [];

    return list
        .map((item) => MessageModel.fromJson(item as Map<String, dynamic>))
        .toList();
  }
}