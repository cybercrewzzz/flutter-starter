import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:http/http.dart' as http;

import 'package:ccz_flutter_starter/config/app_config.dart';
import 'package:ccz_flutter_starter/data/services/token_store.dart';
import 'package:ccz_flutter_starter/utils/app_error.dart';
import 'package:ccz_flutter_starter/utils/result.dart';

/// The only place that talks HTTP. No state; repositories decide about caching and retries.
class ApiClient {
  ApiClient({
    required String baseUrl,
    required Flavor flavor,
    TokenStore? tokenStore,
    http.Client? client,
    this.timeout = const Duration(seconds: 15),
  }) : _baseUrl = baseUrl,
       _tokenStore = tokenStore,
       _client = client ?? http.Client() {
    // Android and iOS block cleartext by default, but Dart's own sockets were not covered by that
    // platform policy: refuse http:// ourselves outside dev.
    if (baseUrl.isNotEmpty && flavor != Flavor.dev && !baseUrl.startsWith('https://')) {
      throw ArgumentError.value(baseUrl, 'baseUrl', 'must use https:// outside the dev flavour');
    }
  }

  final String _baseUrl;
  final TokenStore? _tokenStore;
  final http.Client _client;
  final Duration timeout;

  Future<Result<Object?>> getJson(String path) => _send(() async => _client.get(_uri(path), headers: await _headers()));

  Future<Result<Object?>> patchJson(String path, Map<String, Object?> body) =>
      _send(() async => _client.patch(_uri(path), headers: await _headers(), body: jsonEncode(body)));

  Uri _uri(String path) => Uri.parse('$_baseUrl$path');

  Future<Map<String, String>> _headers() async {
    final token = await _tokenStore?.readAccessToken();
    return {
      'Accept': 'application/json',
      'Content-Type': 'application/json',
      if (token != null) 'Authorization': 'Bearer $token',
    };
  }

  Future<Result<Object?>> _send(Future<http.Response> Function() request) async {
    final http.Response response;
    try {
      response = await request().timeout(timeout);
    } on TimeoutException {
      return const Result.error(TimeoutError());
    } on IOException {
      // SocketException, TLS / handshake failures.
      return const Result.error(NetworkError());
    } on http.ClientException {
      return const Result.error(NetworkError());
    }

    final status = response.statusCode;
    if (status == 401 || status == 403) return const Result.error(UnauthorizedError());
    if (status >= 500) return Result.error(ServerError(status));
    if (status >= 400) return Result.error(ClientError(status));
    if (response.body.isEmpty) return const Result.ok(null);

    try {
      return Result.ok(jsonDecode(response.body));
    } on FormatException {
      return const Result.error(ParseError());
    }
  }
}
