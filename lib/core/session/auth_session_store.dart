class AuthSessionStore {
  String? _accessToken;

  String? get accessToken => _accessToken;
  bool get isAuthenticated => _accessToken != null && _accessToken!.isNotEmpty;

  void saveToken(String token) {
    _accessToken = token;
  }

  void clear() {
    _accessToken = null;
  }
}
