import 'package:flutter/material.dart';

import '../../domain/entities/friend_user.dart';
import '../../domain/entities/friendship.dart';
import '../../domain/usecases/accept_friend_request_usecase.dart';
import '../../domain/usecases/delete_friendship_usecase.dart';
import '../../domain/usecases/get_friend_requests_usecase.dart';
import '../../domain/usecases/get_friends_usecase.dart';
import '../../domain/usecases/search_users_usecase.dart';
import '../../domain/usecases/send_friend_request_usecase.dart';

class FriendsProvider extends ChangeNotifier {
  final SearchUsersUseCase searchUsersUseCase;
  final GetFriendsUseCase getFriendsUseCase;
  final GetFriendRequestsUseCase getFriendRequestsUseCase;
  final SendFriendRequestUseCase sendFriendRequestUseCase;
  final AcceptFriendRequestUseCase acceptFriendRequestUseCase;
  final DeleteFriendshipUseCase deleteFriendshipUseCase;

  FriendsProvider({
    required this.searchUsersUseCase,
    required this.getFriendsUseCase,
    required this.getFriendRequestsUseCase,
    required this.sendFriendRequestUseCase,
    required this.acceptFriendRequestUseCase,
    required this.deleteFriendshipUseCase,
  });

  bool isLoading = false;
  bool isSearching = false;
  String? errorMessage;
  String? successMessage;

  List<FriendUser> searchResults = [];
  List<Friendship> friends = [];
  List<Friendship> requests = [];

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

  Future<void> loadFriends() async {
    _setLoading(true);

    try {
      friends = await getFriendsUseCase();
      errorMessage = null;
    } catch (e) {
      errorMessage = _mapError(e);
    }

    _setLoading(false);
  }

  Future<void> loadRequests() async {
    _setLoading(true);

    try {
      requests = await getFriendRequestsUseCase();
      errorMessage = null;
    } catch (e) {
      errorMessage = _mapError(e);
    }

    _setLoading(false);
  }

  Future<bool> sendRequest(int receiverId) async {
    _setLoading(true);

    try {
      await sendFriendRequestUseCase(receiverId);
      successMessage = 'Solicitud de amistad enviada correctamente.';
      errorMessage = null;
      _setLoading(false);
      return true;
    } catch (e) {
      errorMessage = _mapError(e);
      successMessage = null;
      _setLoading(false);
      return false;
    }
  }

  Future<bool> acceptRequest(int friendshipId) async {
    _setLoading(true);

    try {
      await acceptFriendRequestUseCase(friendshipId);
      successMessage = 'Solicitud aceptada.';
      errorMessage = null;

      // Recargar listas para actualizar el UI
      await loadRequests();
      await loadFriends();

      _setLoading(false);
      return true;
    } catch (e) {
      errorMessage = _mapError(e);
      successMessage = null;
      _setLoading(false);
      return false;
    }
  }

  Future<bool> deleteFriendship(int friendshipId) async {
    _setLoading(true);

    try {
      await deleteFriendshipUseCase(friendshipId);
      successMessage = 'Amistad / Solicitud eliminada.';
      errorMessage = null;

      // Recargar listas para actualizar el UI
      await loadRequests();
      await loadFriends();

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
    final message = error.toString().toLowerCase();

    if (message.contains('xmlhttprequest') ||
        message.contains('failed to fetch') ||
        message.contains('connection') ||
        message.contains('network')) {
      return 'No se pudo conectar con la API. Verifica tu conexión.';
    }

    if (message.contains('401')) {
      return 'La sesión no es válida. Por favor, inicia sesión nuevamente.';
    }

    if (message.contains('404')) {
      return 'No se encontró el recurso solicitado.';
    }

    if (message.contains('409') || message.contains('conflict')) {
      return 'La solicitud de amistad ya existe o hay un conflicto.';
    }

    if (message.contains('500')) {
      return 'El servidor no pudo completar la operación.';
    }

    return 'Ocurrió un error inesperado.';
  }
}
