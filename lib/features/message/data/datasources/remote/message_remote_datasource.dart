import '../../../../../core/constants/api_constants.dart';
import '../../../../../core/http_client.dart';
import '../../models/message_model.dart';

class MessageRemoteDataSource {
  final HttpClient httpClient;

  MessageRemoteDataSource(this.httpClient);

  Future<void> createMessage({
    required int receiverId,
    required String content,
  }) async {
    await httpClient.post(
      ApiConstants.messages,
      body: {'receiver_id': receiverId, 'content': content},
    );
  }

  Future<MessageModel> getMessageById(int id) async {
    final response = await httpClient.get('${ApiConstants.messages}/$id');
    return MessageModel.fromJson(response['message']);
  }

  Future<List<MessageModel>> getMessages({required int contactUserId}) async {
    final response = await httpClient.get(
      '${ApiConstants.messages}/conversation/$contactUserId',
    );

    if (response['messages'] == null) {
      return [];
    }

    final list = response['messages'] as List<dynamic>;

    return list
        .map((item) => MessageModel.fromJson(item as Map<String, dynamic>))
        .toList();
  }
}
