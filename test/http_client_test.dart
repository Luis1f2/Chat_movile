import 'package:flutter_test/flutter_test.dart';
import 'package:proyecto_movil/core/http_client.dart';
import 'package:proyecto_movil/core/session/auth_session_store.dart';
import 'package:proyecto_movil/core/errors/api_exception.dart';
import 'package:http/testing.dart';
import 'package:http/http.dart' as http;

void main() {
  group('HttpClient Tests', () {
    late AuthSessionStore sessionStore;

    setUp(() {
      sessionStore = AuthSessionStore();
    });

    test('agrega Authorization después del login', () async {
      sessionStore.saveToken('TEST_TOKEN');

      final mockClient = MockClient((request) async {
        expect(request.headers['Authorization'], 'Bearer TEST_TOKEN');
        return http.Response('{"data": "test"}', 200);
      });
      final client = HttpClient(mockClient, sessionStore);

      await client.get('http://test.com');
    });

    test('no agrega Authorization antes del login', () async {
      final mockClient = MockClient((request) async {
        expect(request.headers.containsKey('Authorization'), false);
        return http.Response('{"data": "test"}', 200);
      });
      final client = HttpClient(mockClient, sessionStore);

      await client.get('http://test.com');
    });

    test('GET returns data on success', () async {
      final mockClient = MockClient((request) async {
        return http.Response('{"data": "test"}', 200);
      });
      final client = HttpClient(mockClient, sessionStore);

      final result = await client.get('http://test.com');
      expect(result['data'], 'test');
    });

    test('lanza ApiException con statusCode y mensaje', () async {
      final mockClient = MockClient((request) async {
        return http.Response('{"message": "Error personalizado"}', 400);
      });
      final client = HttpClient(mockClient, sessionStore);

      try {
        await client.get('http://test.com');
        fail('Debería haber lanzado ApiException');
      } on ApiException catch (e) {
        expect(e.statusCode, 400);
        expect(e.message, 'Error personalizado');
      }
    });

    test('DELETE handles 204 No Content', () async {
      final mockClient = MockClient((request) async {
        return http.Response('', 204);
      });
      final client = HttpClient(mockClient, sessionStore);

      final result = await client.delete('http://test.com');
      expect(result, {});
    });
  });
}
