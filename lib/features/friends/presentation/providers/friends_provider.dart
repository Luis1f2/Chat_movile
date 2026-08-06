import 'package:flutter/material.dart';
import 'package:proyecto_movil/core/errors/api_exception.dart';

import '../../domain/entities/contact.dart';
import '../../domain/entities/friend_user.dart';
import '../../domain/usecases/add_contact_usecase.dart';
import '../../domain/usecases/delete_contact_usecase.dart';
import '../../domain/usecases/get_contacts_usecase.dart';
import '../../domain/usecases/search_users_usecase.dart';

class FriendsProvider extends ChangeNotifier {
  final SearchUsersUseCase searchUsersUseCase;
  final GetContactsUseCase getContactsUseCase;
  final AddContactUseCase addContactUseCase;
  final DeleteContactUseCase deleteContactUseCase;

  FriendsProvider({
    required this.searchUsersUseCase,
    required this.getContactsUseCase,
    required this.addContactUseCase,
    required this.deleteContactUseCase,
  });

  bool isLoading = false;
  bool isSearching = false;
  String? errorMessage;
  String? successMessage;

  List<FriendUser> searchResults = [];
  List<Contact> contacts = [];

  void clearMessages() {
    errorMessage = null;
    successMessage = null;
    notifyListeners();
  }

  void clearSearch() {
    searchResults = [];
    isSearching = false;
    notifyListeners();
  }

  void reset() {
    isLoading = false;
    isSearching = false;
    errorMessage = null;
    successMessage = null;
    searchResults = [];
    contacts = [];
    notifyListeners();
  }

  Future<void> searchUsers(String username) async {
    isSearching = true;
    notifyListeners();

    try {
      searchResults = await searchUsersUseCase(username);
      errorMessage = null;
    } catch (e) {
      errorMessage = _mapError(e);
      searchResults = [];
    }

    isSearching = false;
    notifyListeners();
  }

  Future<void> loadContacts() async {
    _setLoading(true);

    try {
      contacts = await getContactsUseCase();
      errorMessage = null;
    } catch (e) {
      errorMessage = _mapError(e);
    }

    _setLoading(false);
  }

  Future<bool> addContact(int contactUserId) async {
    _setLoading(true);

    try {
      await addContactUseCase(contactUserId);
      successMessage = 'Contacto agregado correctamente.';
      errorMessage = null;

      // Eliminar de los resultados de búsqueda si existe o limpiar búsqueda
      searchResults.removeWhere((u) => u.id == contactUserId);

      await loadContacts(); // Recargar contactos sin limpiar estado de éxito

      _setLoading(false);
      return true;
    } catch (e) {
      errorMessage = _mapError(e);
      successMessage = null;
      _setLoading(false);
      return false;
    }
  }

  Future<bool> deleteContact(int contactId) async {
    _setLoading(true);

    try {
      await deleteContactUseCase(contactId);
      successMessage = 'Contacto eliminado.';
      errorMessage = null;

      await loadContacts();

      _setLoading(false);
      return true;
    } catch (e) {
      errorMessage = _mapError(e);
      successMessage = null;
      _setLoading(false);
      return false;
    }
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
        case 403:
          return 'No tienes permiso para realizar esta operación.';
        case 404:
          return 'No se encontró el recurso solicitado.';
        case 409:
          return error.message;
        case 500:
          return 'El servidor no pudo completar la operación.';
        case 0:
          return 'No se pudo conectar con la API. Verifica tu conexión.';
        default:
          return 'Error del servidor: ${error.message}';
      }
    }

    if (error is FormatException) {
      return 'La respuesta de la API no tiene el formato esperado.';
    }

    return 'No se pudo completar la operación: $error';
  }
}
