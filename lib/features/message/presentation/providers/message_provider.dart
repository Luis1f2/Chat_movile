import 'package:flutter/material.dart';

import '../../domain/entities/message.dart';
import '../../domain/usecase/create_message_usecase.dart';
import '../../domain/usecase/get_message_by_id_usecase.dart';
import '../../domain/usecase/get_messages_usecase.dart';

class MessageProvider extends ChangeNotifier {
  final CreateMessageUseCase createMessageUseCase;
  final GetMessageByIdUseCase getMessageByIdUseCase;
  final GetMessagesUseCase getMessagesUseCase;

  MessageProvider({
    required this.createMessageUseCase,
    required this.getMessageByIdUseCase,
    required this.getMessagesUseCase,
  });

  bool isLoading = false;
  String? errorMessage;
  String? successMessage;

  List<Message> messages = [];
  Message? selectedMessage;

  Future<void> loadMessages({int? userId, bool showLoading = true}) async {
    if (showLoading) _setLoading(true);

    try {
      messages = await getMessagesUseCase(userId: userId);
      errorMessage = null;
    } catch (e) {
      errorMessage = _mapError(e);
    }

    if (showLoading) _setLoading(false);
  }

  Future<void> getMessageById(int id) async {
    _setLoading(true);

    try {
      selectedMessage = await getMessageByIdUseCase(id);
      errorMessage = null;
    } catch (e) {
      errorMessage = _mapError(e);
    }

    _setLoading(false);
  }

  Future<bool> createMessage({
    required int senderId,
    required int receiverId,
    required String content,
  }) async {
    _setLoading(true);

    try {
      await createMessageUseCase(
        senderId: senderId,
        receiverId: receiverId,
        content: content,
      );

      successMessage = 'Mensaje enviado correctamente.';
      errorMessage = null;

      await loadMessages(userId: senderId, showLoading: false);

      _setLoading(false);
      return true;
    } catch (e) {
      errorMessage = _mapError(e);
      successMessage = null;

      _setLoading(false);
      return false;
    }
  }

  void clearMessages() {
    errorMessage = null;
    successMessage = null;
    notifyListeners();
  }

  void _setLoading(bool value) {
    isLoading = value;
    notifyListeners();
  }

  String _mapError(Object error) {
    final message = error.toString().toLowerCase();

    if (message.contains('xmlhttprequest') ||
        message.contains('failed to fetch') ||
        message.contains('connection') ||
        message.contains('network')) {
      return 'No se pudo conectar con la API. Verifica que el backend esté encendido.';
    }

    if (message.contains('400')) {
      return 'Datos inválidos. Revisa los IDs y el contenido del mensaje.';
    }

    if (message.contains('404')) {
      return 'Mensaje no encontrado.';
    }

    if (message.contains('500')) {
      return 'Error interno del servidor al procesar mensajes.';
    }

    return 'Ocurrió un error al procesar mensajes.';
  }
}
