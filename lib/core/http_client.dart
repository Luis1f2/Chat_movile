import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:proyecto_movil/core/errors/api_exception.dart';
import 'package:proyecto_movil/core/session/auth_session_store.dart';

class HttpClient {
  final http.Client client;
  final AuthSessionStore sessionStore;

  HttpClient(this.client, this.sessionStore);

  Map<String, String> _buildHeaders({bool includeJsonContentType = false}) {
    final headers = {'Accept': 'application/json'};

    if (includeJsonContentType) {
      headers['Content-Type'] = 'application/json';
    }

    if (sessionStore.isAuthenticated) {
      headers['Authorization'] = 'Bearer ${sessionStore.accessToken}';
    }

    return headers;
  }

  Future<Map<String, dynamic>> get(String url) async {
    try {
      final response = await client.get(
        Uri.parse(url),
        headers: _buildHeaders(),
      );
      return _handleResponse(response, method: 'GET', url: url);
    } on http.ClientException catch (e) {
      throw ApiException(
        statusCode: 0,
        message:
            'No se pudo conectar con la API. Verifica tu conexión. Detalles: ${e.message}',
        method: 'GET',
        url: url,
      );
    }
  }

  Future<Map<String, dynamic>> post(
    String url, {
    required Map<String, dynamic> body,
  }) async {
    try {
      final response = await client.post(
        Uri.parse(url),
        headers: _buildHeaders(includeJsonContentType: true),
        body: jsonEncode(body),
      );
      return _handleResponse(response, method: 'POST', url: url);
    } on http.ClientException catch (e) {
      throw ApiException(
        statusCode: 0,
        message:
            'No se pudo conectar con la API. Verifica tu conexión. Detalles: ${e.message}',
        method: 'POST',
        url: url,
      );
    }
  }

  Future<Map<String, dynamic>> put(
    String url, {
    Map<String, dynamic>? body,
  }) async {
    try {
      final response = await client.put(
        Uri.parse(url),
        headers: _buildHeaders(includeJsonContentType: body != null),
        body: body != null ? jsonEncode(body) : null,
      );
      return _handleResponse(response, method: 'PUT', url: url);
    } on http.ClientException catch (e) {
      throw ApiException(
        statusCode: 0,
        message:
            'No se pudo conectar con la API. Verifica tu conexión. Detalles: ${e.message}',
        method: 'PUT',
        url: url,
      );
    }
  }

  Future<Map<String, dynamic>> delete(String url) async {
    try {
      final response = await client.delete(
        Uri.parse(url),
        headers: _buildHeaders(),
      );
      return _handleResponse(response, method: 'DELETE', url: url);
    } on http.ClientException catch (e) {
      throw ApiException(
        statusCode: 0,
        message:
            'No se pudo conectar con la API. Verifica tu conexión. Detalles: ${e.message}',
        method: 'DELETE',
        url: url,
      );
    }
  }

  Map<String, dynamic> _handleResponse(
    http.Response response, {
    required String method,
    required String url,
  }) {
    Map<String, dynamic> decoded = {};

    if (response.body.isNotEmpty) {
      try {
        decoded = jsonDecode(response.body) as Map<String, dynamic>;
      } catch (e) {
        if (response.statusCode >= 200 && response.statusCode < 300) {
          // It's a successful response but not JSON, or plain string, etc.
          // Handle 204 or empty successfully
          return {};
        }
        throw ApiException(
          statusCode: response.statusCode,
          message: 'La respuesta de la API no tiene el formato esperado.',
          method: method,
          url: url,
        );
      }
    }

    if (response.statusCode >= 200 && response.statusCode < 300) {
      return decoded;
    }

    String errorMessage = 'Ocurrió un error en la solicitud.';
    if (decoded.containsKey('error')) {
      errorMessage = decoded['error'];
    } else if (decoded.containsKey('message')) {
      errorMessage = decoded['message'];
    } else {
      errorMessage = 'Error HTTP ${response.statusCode}';
    }

    throw ApiException(
      statusCode: response.statusCode,
      message: errorMessage,
      method: method,
      url: url,
    );
  }
}
