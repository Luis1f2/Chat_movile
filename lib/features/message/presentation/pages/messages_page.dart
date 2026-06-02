import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/message_provider.dart';
import '../widgets/message_card.dart';

class MessagesPage extends StatefulWidget {
  static const String routeName = '/messages';

  const MessagesPage({super.key});

  @override
  State<MessagesPage> createState() => _MessagesPageState();
}

class _MessagesPageState extends State<MessagesPage> {
  final senderIdController = TextEditingController();
  final receiverIdController = TextEditingController();
  final contentController = TextEditingController();

  @override
  void initState() {
    super.initState();

    Future.microtask(() {
      context.read<MessageProvider>().loadMessages();
    });
  }

  @override
  void dispose() {
    senderIdController.dispose();
    receiverIdController.dispose();
    contentController.dispose();
    super.dispose();
  }

  Future<void> _sendMessage() async {
    final senderId = int.tryParse(senderIdController.text.trim());
    final receiverId = int.tryParse(receiverIdController.text.trim());
    final content = contentController.text.trim();

    if (senderId == null || receiverId == null || content.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Completa sender_id, receiver_id y mensaje.'),
        ),
      );
      return;
    }

    final success = await context.read<MessageProvider>().createMessage(
          senderId: senderId,
          receiverId: receiverId,
          content: content,
        );

    if (!mounted) return;

    if (success) {
      contentController.clear();

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Mensaje enviado correctamente.'),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<MessageProvider>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Mensajes'),
        actions: [
          IconButton(
            onPressed: provider.isLoading
                ? null
                : () {
                    provider.loadMessages();
                  },
            icon: const Icon(Icons.refresh),
          ),
        ],
      ),
      body: SafeArea(
        child: Column(
          children: [
            if (provider.isLoading) const LinearProgressIndicator(),

            Padding(
              padding: const EdgeInsets.all(16),
              child: Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: TextField(
                              controller: senderIdController,
                              keyboardType: TextInputType.number,
                              decoration: const InputDecoration(
                                labelText: 'Sender ID',
                                prefixIcon: Icon(Icons.person_outline),
                              ),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: TextField(
                              controller: receiverIdController,
                              keyboardType: TextInputType.number,
                              decoration: const InputDecoration(
                                labelText: 'Receiver ID',
                                prefixIcon: Icon(Icons.person_add_alt),
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      TextField(
                        controller: contentController,
                        minLines: 1,
                        maxLines: 4,
                        decoration: const InputDecoration(
                          labelText: 'Mensaje',
                          prefixIcon: Icon(Icons.message_outlined),
                        ),
                      ),
                      const SizedBox(height: 12),
                      SizedBox(
                        width: double.infinity,
                        child: FilledButton.icon(
                          onPressed: provider.isLoading ? null : _sendMessage,
                          icon: const Icon(Icons.send),
                          label: const Text('Enviar mensaje'),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),

            if (provider.errorMessage != null)
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Card(
                  color: Theme.of(context).colorScheme.errorContainer,
                  child: ListTile(
                    leading: Icon(
                      Icons.error_outline,
                      color: Theme.of(context).colorScheme.onErrorContainer,
                    ),
                    title: Text(
                      provider.errorMessage!,
                      style: TextStyle(
                        color: Theme.of(context).colorScheme.onErrorContainer,
                      ),
                    ),
                  ),
                ),
              ),

            Expanded(
              child: provider.messages.isEmpty && !provider.isLoading
                  ? const Center(
                      child: Text('No hay mensajes para mostrar.'),
                    )
                  : ListView.builder(
                      padding: const EdgeInsets.all(16),
                      itemCount: provider.messages.length,
                      itemBuilder: (context, index) {
                        final message = provider.messages[index];

                        return MessageCard(message: message);
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}