import 'dart:async';
import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:megaladon/core/dio/index.dart';

class Reply {
  const Reply(this.status, this.body);
  final int status;
  final Object? body;
}

Reply ok(Object? body) => Reply(200, body);
Reply err(int status, String message) =>
    Reply(status, {'message': message, 'success': false});

/// Подмена сети: ответы по ключу `METHOD /path`, все вызовы пишутся в [calls].
class FakeNet implements HttpClientAdapter {
  final routes = <String, FutureOr<Reply> Function(RequestOptions)>{};
  final calls = <RequestOptions>[];

  void on(String key, FutureOr<Reply> Function(RequestOptions o) h) =>
      routes[key] = h;

  int count(String key) =>
      calls.where((o) => '${o.method} ${o.path}' == key).length;

  @override
  Future<ResponseBody> fetch(RequestOptions options,
      Stream<Uint8List>? requestStream, Future? cancelFuture) async {
    calls.add(options);
    final h = routes['${options.method} ${options.path}'];
    final r = h == null ? err(404, 'not found') : await h(options);
    return ResponseBody.fromString(jsonEncode(r.body), r.status, headers: {
      Headers.contentTypeHeader: ['application/json'],
    });
  }

  @override
  void close({bool force = false}) {}
}

/// Ставит FakeNet в ApiService. Вызывать в setUp.
FakeNet installNet() {
  TestWidgetsFlutterBinding.ensureInitialized();
  dotenv.loadFromString(
      isOptional: true, mergeWith: {'BASE_URL': 'https://example.test/api'});
  ApiService.initialize();
  final net = FakeNet();
  ApiService.I.httpClientAdapter = net;
  return net;
}

Map<String, dynamic> advertJson(int id) => {'id': id, 'title': 'Объявление $id'};
Map<String, dynamic> orderJson(int id) => {
      'id': id,
      'title': 'Заказ $id',
      'status': 'Открыт',
      'created_at': '2026-01-01',
      'count_offers': 0,
      'status_code': 2,
    };
Map<String, dynamic> storeJson(int id) =>
    {'id': id, 'full_address': 'ул. Тестовая', 'name': 'Магазин $id'};
Map<String, dynamic> reviewJson(int id) => {'id': id, 'rate': 5};
Map<String, dynamic> userJson(int id) => {'id': id, 'name': 'Пользователь $id'};

List<Map<String, dynamic>> many(Map<String, dynamic> Function(int) f, int from, int n) =>
    [for (var i = 0; i < n; i++) f(from + i)];
