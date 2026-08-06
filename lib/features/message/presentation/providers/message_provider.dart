import 'package:flutter/material.dart';
import 'package:proyecto_movil/core/errors/api_exception.dart';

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

  Future<void> loadMessages({
    required int contactUserId,
    bool showLoading = true,
  }) async {
    if (showLoading) _setLoading(true);

    try {
      messages = await getMessagesUseCase(contactUserId: contactUserId);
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
    required int receiverId,
    required String content,
  }) async {
    _setLoading(true);

    try {
      await createMessageUseCase(receiverId: receiverId, content: content);

      successMessage = 'Mensaje enviado correctamente.';
      errorMessage = null;

      await loadMessages(contactUserId: receiverId, showLoading: false);

      _setLoading(false);
      return true;
    } catch (e) {
      errorMessage = _mapError(e);
      successMessage = null;

      _setLoading(false);
      return false;
    }
  }

  void reset() {
    isLoading = false;
    errorMessage = null;
    successMessage = null;
    messages = [];
    selectedMessage = null;
    notifyListeners();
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
    if (error is ApiException) {
      switch (error.statusCode) {
        case 400:
          return error.message;
        case 401:
          return 'Tu sesión expiró o no es válida. Inicia sesión nuevamente.';
        case 404:
          return 'Mensaje o conversación no encontrados.';
        case 500:
          return 'Error interno del servidor al procesar mensajes.';
        case 0:
          return 'No se pudo conectar con la API. Verifica tu conexión.';
        default:
          return 'Error del servidor: ${error.message}';
      }
    }

    if (error is FormatException) {
      return 'La respuesta de la API no tiene el formato esperado.';
    }

    return 'Ocurrió un error al procesar mensajes: $error';
  }
}
