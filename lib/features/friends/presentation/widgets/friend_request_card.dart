import 'package:flutter/material.dart';
import '../../domain/entities/friendship.dart';

class FriendRequestCard extends StatelessWidget {
  final Friendship request;
  final VoidCallback onAccept;
  final VoidCallback onReject;
  final bool isLoading;

  const FriendRequestCard({
    super.key,
    required this.request,
    required this.onAccept,
    required this.onReject,
    this.isLoading = false,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        leading: const CircleAvatar(child: Icon(Icons.person_add)),
        title: Text('Solicitud #${request.id}'),
        subtitle: Text('Enviada por ID: ${request.senderId}'),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            FilledButton.tonal(
              onPressed: isLoading ? null : onAccept,
              child: const Text('Aceptar'),
            ),
            const SizedBox(width: 8),
            IconButton(
              icon: const Icon(Icons.close),
              onPressed: isLoading ? null : onReject,
              tooltip: 'Rechazar',
            ),
          ],
        ),
      ),
    );
  }
}
