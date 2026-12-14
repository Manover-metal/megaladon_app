import 'dart:async';
import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:megaladon/core/dio/index.dart';
import 'package:megaladon/core/locale_storage/locale_storage.dart';

class MemStorage extends LocaleStorage {
  final Map<String, String> values = {};

  @override
  Future<String?> getString(String key) async => values[key];

  @override
  Future<void> setString(String key, String value) async => values[key] = value;

  @override
  Future<bool?> getBool(String key) async => null;

  @override
  Future<void> setBool(String key, bool value) async {}

  @override
  Future<void> remove(String key) async => values.remove(key);

  void session(String token, [String? refresh]) =>
      values['auth'] = jsonEncode({'token': token, 'refresh_token': refresh});
}

class R {
  R(this.status, this.body);
  final int status;
  final Object body;
}

typedef Reply = FutureOr<R> Function(RequestOptions o);

/// Сервер в памяти: маршрут по пути, запросы записываются.
class FakeNet implements HttpClientAdapter {
  final Map<String, Reply> routes = {};
  final List<RequestOptions> calls = [];

  void on(String path, int status, [Object body = const {}]) =>
      routes[path] = (_) => R(status, body);

  int count(String path) => calls.where((c) => c.path == path).length;

  @override
  Future<ResponseBody> fetch(RequestOptions options,
      Stream<Uint8List>? requestStream, Future<void>? cancelFuture) async {
    calls.add(options);
    final r = routes[options.path];
    final res = r == null ? R(404, <String, Object>{}) : await r(options);
    return ResponseBody.fromString(jsonEncode(res.body), res.status, headers: {
      Headers.contentTypeHeader: [Headers.jsonContentType]
    });
  }

  @override
  void close({bool force = false}) {}
}

/// Инициализирует ApiService один раз и ставит свежий FakeNet.
FakeNet setupNet() {
  dotenv.loadFromString(
      isOptional: true, mergeWith: {'BASE_URL': 'https://example.test/api'});
  ApiService.initialize();
  final net = FakeNet();
  ApiService.I.httpClientAdapter = net;
  ApiService.auth.token = null;
  return net;
}

Map<String, Object> pair(String n) =>
    {'token': 'a$n', 'refresh_token': 'r$n', 'expires_in': 3600};
