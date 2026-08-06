class ApiException implements Exception {
  final int statusCode;
  final String message;
  final String? method;
  final String? url;

  const ApiException({
    required this.statusCode,
    required this.message,
    this.method,
    this.url,
  });

  @override
  String toString() => message;
}
