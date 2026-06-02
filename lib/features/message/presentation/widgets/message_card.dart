import 'package:flutter/material.dart';

import '../../domain/entities/message.dart';

class MessageCard extends StatelessWidget {
  final Message message;

  const MessageCard({
    super.key,
    required this.message,
  });

  @override
  Widget build(BuildContext context) {
    final dateText = message.timestamp == null
        ? 'Sin fecha'
        : '${message.timestamp!.day}/${message.timestamp!.month}/${message.timestamp!.year} '
            '${message.timestamp!.hour}:${message.timestamp!.minute.toString().padLeft(2, '0')}';

    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        leading: CircleAvatar(
          child: Text(message.senderId.toString()),
        ),
        title: Text(message.content),
        subtitle: Text(
          'De: ${message.senderId}  Para: ${message.receiverId}\n$dateText',
        ),
        trailing: Text(
          message.status.isEmpty ? 'Sin estado' : message.status,
          style: Theme.of(context).textTheme.labelSmall,
        ),
        isThreeLine: true,
      ),
    );
  }
}