import 'dart:async';
import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:megaladon/core/dio/index.dart';
import 'package:megaladon/data/models/contact_model.dart';
import 'package:megaladon/data/models/dictionary/category_model.dart';
import 'package:megaladon/data/models/dictionary/city_model.dart';

/// Подменяет сеть: отвечает заданным статусом/телом, считает запросы.
/// Если задан [gate], ответ ждёт его завершения (имитация loading).
class FakeAdapter implements HttpClientAdapter {
  int status = 200;
  Object body = {'success': true};
  Completer<void>? gate;
  final List<RequestOptions> requests = [];

  @override
  Future<ResponseBody> fetch(RequestOptions options,
      Stream<Uint8List>? requestStream, Future<void>? cancelFuture) async {
    requests.add(options);
    if (gate != null) await gate!.future;
    return ResponseBody.fromString(jsonEncode(body), status,
        headers: {
          Headers.contentTypeHeader: ['application/json']
        });
  }

  @override
  void close({bool force = false}) {}
}

FakeAdapter setUpFakeApi() {
  TestWidgetsFlutterBinding.ensureInitialized();
  dotenv.loadFromString(
      isOptional: true, mergeWith: {'BASE_URL': 'https://example.test/api'});
  ApiService.initialize();
  final adapter = FakeAdapter();
  ApiService.I.httpClientAdapter = adapter;
  return adapter;
}

final city = CityModel(id: 1, name: 'Алматы');
final category = CategoryModel(id: 2, name: 'Токарные работы');
final contactOk =
    ContactModel(type: ContactType.phone, value: '+77001112233', contactName: 'Иван');
