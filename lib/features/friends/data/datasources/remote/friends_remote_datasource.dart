import 'package:proyecto_movil/core/constants/api_constants.dart';
import 'package:proyecto_movil/core/http_client.dart';
import '../../models/friend_user_model.dart';
import '../../models/friendship_model.dart';

class FriendsRemoteDataSource {
  final HttpClient client;

  FriendsRemoteDataSource(this.client);

  Future<List<FriendUserModel>> searchUsers(String username) async {
    final response = await client.get(
      '${ApiConstants.usersSearch}?username=$username',
    );
    final data = response['data'] as List;
    return data.map((json) => FriendUserModel.fromJson(json)).toList();
  }

  Future<List<FriendshipModel>> getFriends() async {
    final response = await client.get(ApiConstants.friendships);
    final data = response['data'] as List;
    return data.map((json) => FriendshipModel.fromJson(json)).toList();
  }

  Future<List<FriendshipModel>> getFriendRequests() async {
    final response = await client.get('${ApiConstants.friendships}/requests');
    final data = response['data'] as List;
    return data.map((json) => FriendshipModel.fromJson(json)).toList();
  }

  Future<FriendshipModel> sendFriendRequest(int receiverId) async {
    final response = await client.post(
      ApiConstants.friendships,
      body: {'receiver_id': receiverId},
    );
    return FriendshipModel.fromJson(response['data']);
  }

  Future<FriendshipModel> acceptFriendRequest(int friendshipId) async {
    final response = await client.put(
      '${ApiConstants.friendships}/$friendshipId/accept',
    );
    return FriendshipModel.fromJson(response['data']);
  }

  Future<void> deleteFriendship(int friendshipId) async {
    await client.delete('${ApiConstants.friendships}/$friendshipId');
  }
}
