import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';

import 'package:ccz_flutter_starter/config/app_config.dart';
import 'package:ccz_flutter_starter/data/services/api_client.dart';
import 'package:ccz_flutter_starter/data/services/token_store.dart';
import 'package:ccz_flutter_starter/utils/app_error.dart';
import 'package:ccz_flutter_starter/utils/result.dart';

class _MemoryTokenStore implements TokenStore {
  String? token;

  @override
  Future<String?> readAccessToken() async => token;

  @override
  Future<void> saveAccessToken(String token) async {
    this.token = token;
  }

  @override
  Future<void> clear() async {
    token = null;
  }
}

ApiClient _client(MockClient mock, {Duration timeout = const Duration(seconds: 5), TokenStore? tokens}) => ApiClient(
  baseUrl: 'https://api.example.com',
  flavor: Flavor.prod,
  client: mock,
  timeout: timeout,
  tokenStore: tokens,
);

Matcher _errorOf<T extends AppError>() => isA<Error<Object?>>().having((e) => e.error, 'error', isA<T>());

void main() {
  test('decodes a JSON answer', () async {
    final api = _client(MockClient((_) async => http.Response('{"ok":true}', 200)));
    final result = await api.getJson('/x');
    expect((result as Ok<Object?>).value, {'ok': true});
  });

  test('maps status codes to error types', () async {
    for (final (status, matcher) in [
      (401, _errorOf<UnauthorizedError>()),
      (403, _errorOf<UnauthorizedError>()),
      (404, _errorOf<ClientError>()),
      (500, _errorOf<ServerError>()),
    ]) {
      final api = _client(MockClient((_) async => http.Response('', status)));
      expect(await api.getJson('/x'), matcher, reason: 'status $status');
    }
  });

  test('maps connection problems and bad JSON', () async {
    final offline = _client(MockClient((_) async => throw http.ClientException('offline')));
    expect(await offline.getJson('/x'), _errorOf<NetworkError>());

    final socket = _client(MockClient((_) async => throw const SocketException('reset')));
    expect(await socket.getJson('/x'), _errorOf<NetworkError>());

    final slow = _client(
      MockClient((_) => Future.delayed(const Duration(milliseconds: 200), () => http.Response('{}', 200))),
      timeout: const Duration(milliseconds: 20),
    );
    expect(await slow.getJson('/x'), _errorOf<TimeoutError>());

    final garbled = _client(MockClient((_) async => http.Response('not json', 200)));
    expect(await garbled.getJson('/x'), _errorOf<ParseError>());
  });

  test('sends the access token when there is one', () async {
    final tokens = _MemoryTokenStore()..token = 'abc';
    String? header;
    final api = _client(
      MockClient((request) async {
        header = request.headers['Authorization'];
        return http.Response('{}', 200);
      }),
      tokens: tokens,
    );
    await api.getJson('/x');
    expect(header, 'Bearer abc');
  });

  test('refuses http:// outside the dev flavour', () {
    expect(() => ApiClient(baseUrl: 'http://api.example.com', flavor: Flavor.prod), throwsArgumentError);
    expect(() => ApiClient(baseUrl: 'http://api.example.com', flavor: Flavor.uat), throwsArgumentError);
    expect(() => ApiClient(baseUrl: 'http://10.0.2.2:8080', flavor: Flavor.dev), returnsNormally);
  });
}
