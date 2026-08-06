import 'package:flutter/material.dart';
import '../../domain/entities/contact.dart';

class FriendCard extends StatelessWidget {
  final Contact contact;
  final VoidCallback onMessage;
  final VoidCallback onDelete;
  final bool isLoading;

  const FriendCard({
    super.key,
    required this.contact,
    required this.onMessage,
    required this.onDelete,
    this.isLoading = false,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        leading: const CircleAvatar(child: Icon(Icons.person)),
        title: Text(contact.username),
        subtitle: Text('ID de contacto: ${contact.id}'),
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
              tooltip: 'Eliminar',
            ),
          ],
        ),
      ),
    );
  }
}
