class ApiConstants {
  static const String baseUrl = String.fromEnvironment(
    'API_BASE_URL',
    defaultValue: 'https://api-chat-h1dr.onrender.com',
  );

  static const String login = '$baseUrl/users/login';
  static const String register = '$baseUrl/users';
  static const String messages = '$baseUrl/messages';
  static const String contacts = '$baseUrl/contacts';
  static const String usersSearch = '$baseUrl/users/search';
}
