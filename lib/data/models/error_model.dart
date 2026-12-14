import 'package:dio/dio.dart';
import 'package:flutter/widgets.dart';
import 'package:megaladon/core/dio/index.dart';
import 'package:megaladon/generated/l10n/app_localizations.dart';

class ErrorModel {
  ErrorModel(this.messages);
  final List<String> messages;

  static ErrorModel parseDio(DioException error) {
    // Ответа нет вовсе — сеть/сервер недоступны, а не «неизвестная ошибка».
    if (error.response == null) return ErrorModel([_l10n.network_error]);
    // 5xx: текст сервера («Server Error») не для пользователя и не локализован.
    if ((error.response!.statusCode ?? 0) >= 500) {
      return ErrorModel([_l10n.server_error]);
    }
    dynamic data = error.response?.data;
    try {
      if (data?['errors'] is List) {
        return ErrorModel(List<String>.from(data['errors'] as List<dynamic>));
      } else if (data?['errors'] is Map) {
        final messages = <String>[];
        (data['errors'] as Map).forEach((key, value) {
          if (value is List) {
            messages.addAll(value.cast<String>());
          } else if (value is String) {
            messages.add(value);
          }
        });
        if (messages.isNotEmpty) return ErrorModel(messages);
      }
      if (data?['message'] != null) {
        return ErrorModel([data['message'] as String]);
      }
    } catch (e) {
      return ErrorModel.nothing;
    }
    return ErrorModel.nothing;
  }

  static ErrorModel get nothing => ErrorModel([_l10n.unknown_error]);

  // Модели живут вне BuildContext: язык берём тот же, что уходит в API.
  static AppLocalizations get _l10n {
    try {
      return lookupAppLocalizations(ApiService.locale);
    } catch (_) {
      return lookupAppLocalizations(const Locale('ru'));
    }
  }
}
