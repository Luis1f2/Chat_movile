class ApiConstants {
  static const String baseUrl = String.fromEnvironment(
    'API_BASE_URL',
    defaultValue: 'http://10.0.2.2:8080',
  );

  static const String login = '$baseUrl/users/login';
  static const String register = '$baseUrl/users';
  static const String messages = '$baseUrl/messages';
  static const String friendships = '$baseUrl/friendships';
  static const String usersSearch = '$baseUrl/users/search';
}
