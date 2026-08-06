import 'package:flutter/material.dart';
import '../../domain/entities/friendship.dart';

class FriendCard extends StatelessWidget {
  final Friendship friendship;
  final VoidCallback onMessage;
  final VoidCallback onDelete;
  final bool isLoading;

  const FriendCard({
    super.key,
    required this.friendship,
    required this.onMessage,
    required this.onDelete,
    this.isLoading = false,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        leading: const CircleAvatar(child: Icon(Icons.person)),
        title: Text('Amistad #${friendship.id}'),
        subtitle: Text('Estado: ${friendship.status}'),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            IconButton(
              icon: const Icon(Icons.message),
              onPressed: isLoading ? null : onMessage,
              tooltip: 'Enviar mensaje',
            ),
            IconButton(
              icon: const Icon(Icons.delete_outline),
              color: Theme.of(context).colorScheme.error,
              onPressed: isLoading ? null : onDelete,
              tooltip: 'Eliminar amistad',
            ),
          ],
        ),
      ),
    );
  }
}
