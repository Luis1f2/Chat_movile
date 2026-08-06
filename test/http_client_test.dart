import 'package:flutter_test/flutter_test.dart';
import 'package:proyecto_movil/core/http_client.dart';
import 'package:http/testing.dart';
import 'package:http/http.dart' as http;

void main() {
  group('HttpClient Tests', () {
    test('GET returns data on success', () async {
      final mockClient = MockClient((request) async {
        return http.Response('{"data": "test"}', 200);
      });
      final client = HttpClient(mockClient);

      final result = await client.get('http://test.com');
      expect(result['data'], 'test');
    });

    test('POST returns data on success', () async {
      final mockClient = MockClient((request) async {
        return http.Response('{"data": "test"}', 201);
      });
      final client = HttpClient(mockClient);

      final result = await client.post('http://test.com', body: {});
      expect(result['data'], 'test');
    });

    test('PUT returns data on success', () async {
      final mockClient = MockClient((request) async {
        return http.Response('{"data": "updated"}', 200);
      });
      final client = HttpClient(mockClient);

      final result = await client.put('http://test.com', body: {});
      expect(result['data'], 'updated');
    });

    test('DELETE handles 204 No Content', () async {
      final mockClient = MockClient((request) async {
        return http.Response('', 204);
      });
      final client = HttpClient(mockClient);

      final result = await client.delete('http://test.com');
      expect(result, {});
    });
  });
}
