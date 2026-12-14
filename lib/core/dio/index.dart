import 'package:dio/dio.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:megaladon/core/dio/interceptors/auth_interceptors.dart';
import 'package:megaladon/core/dio/interceptors/error_interceptors.dart';
import 'package:megaladon/core/dio/interceptors/language_interceptor.dart';
import 'package:talker/talker.dart';
import 'package:talker_dio_logger/talker_dio_logger.dart';

class ApiService {
  ApiService();

  ApiService.initialize() {
    _dio = Dio();
    _dio.options.baseUrl = dotenv.env['BASE_URL']!;
    _dio.options.headers.addAll({'Accept': 'application/json'});
    // Списки в query сериализуем как `key[]=a&key[]=b`, чтобы Laravel
    // принимал их как массив (иначе список уходит одной строкой).
    _dio.options.listFormat = ListFormat.multiCompatible;
    _languageInterceptor =
        LanguageInterceptor(WidgetsBinding.instance.platformDispatcher.locale);
    addInterceptors(_languageInterceptor);
    // Один на всё приложение: токен в него кладёт AuthRepository, он же
    // сообщает об 401. См. AuthInterceptor.
    _authInterceptor = AuthInterceptor(_dio);
    addInterceptors(_authInterceptor);
    addInterceptors(TalkerDioLogger(
      talker: Talker(),
      settings: TalkerDioLoggerSettings(
        printRequestExtra: false,
        printRequestHeaders: false,
        printRequestData: true,
        printResponseData: true,
        printResponseHeaders: false,
        printErrorMessage: true,
        responseFilter: (response) {
          if (response.requestOptions.uri.path.contains('api/chat')) {
            return false;
          }
          return true;
        },
      ),
    ));
    addInterceptors(ErrorInterceptor());
  }
  static late Dio _dio;
  static late LanguageInterceptor _languageInterceptor;
  static late AuthInterceptor _authInterceptor;

  static Dio get I => _dio;

  static AuthInterceptor get auth => _authInterceptor;

  static Locale get locale => _languageInterceptor.locale;

  static void setLocale(Locale locale) =>
      _languageInterceptor.changeLocale(locale);

  static void addInterceptors(Interceptor interceptor) {
    _dio.interceptors.add(interceptor);
  }
}
