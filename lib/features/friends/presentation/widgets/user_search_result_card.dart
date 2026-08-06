import 'package:flutter/material.dart';
import '../../domain/entities/friend_user.dart';

class UserSearchResultCard extends StatelessWidget {
  final FriendUser user;
  final VoidCallback onAddFriend;
  final bool isLoading;

  const UserSearchResultCard({
    super.key,
    required this.user,
    required this.onAddFriend,
    this.isLoading = false,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        leading: const CircleAvatar(child: Icon(Icons.person_outline)),
        title: Text(user.username),
        subtitle: Text('ID: ${user.id}'),
        trailing: IconButton(
          icon: const Icon(Icons.person_add),
          onPressed: isLoading ? null : onAddFriend,
          tooltip: 'Añadir amigo',
        ),
      ),
    );
  }
}
