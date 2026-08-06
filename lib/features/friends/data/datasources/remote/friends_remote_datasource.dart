import 'package:proyecto_movil/core/constants/api_constants.dart';
import 'package:proyecto_movil/core/http_client.dart';
import '../../models/friend_user_model.dart';
import '../../models/contact_model.dart';

class FriendsRemoteDataSource {
  final HttpClient client;

  FriendsRemoteDataSource(this.client);

  Future<List<FriendUserModel>> searchUsers(String username) async {
    final uri = Uri.parse(
      ApiConstants.usersSearch,
    ).replace(queryParameters: {'username': username.trim()});
    final response = await client.get(uri.toString());

    if (response['users'] == null) {
      throw const FormatException('La respuesta no contiene la clave users.');
    }

    final data = response['users'] as List;
    return data.map((json) => FriendUserModel.fromJson(json)).toList();
  }

  Future<List<ContactModel>> getContacts() async {
    final response = await client.get(ApiConstants.contacts);

    if (response['contacts'] == null) {
      throw const FormatException(
        'La respuesta no contiene la clave contacts.',
      );
    }

    final data = response['contacts'] as List;
    return data.map((json) => ContactModel.fromJson(json)).toList();
  }

  Future<ContactModel> addContact(int contactUserId) async {
    final response = await client.post(
      ApiConstants.contacts,
      body: {'contact_user_id': contactUserId},
    );

    if (response['contact'] == null) {
      throw const FormatException('La respuesta no contiene la clave contact.');
    }

    return ContactModel.fromJson(response['contact']);
  }

  Future<void> deleteContact(int contactId) async {
    await client.delete('${ApiConstants.contacts}/$contactId');
  }
}
