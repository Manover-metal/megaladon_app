import 'package:flutter/services.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:megaladon/core/locale_storage/locale_storage.dart';

class SecureLocaleStorageImpl extends LocaleStorage {
  // first_unlock, а не дефолтный unlocked: иначе при фоновом запуске на
  // заблокированном iPhone (пуш) Keychain не отдаёт токен, AuthBloc остаётся
  // гостем, и пользователь видит себя разлогиненным до перезапуска.
  SecureLocaleStorageImpl()
      : _storage = const FlutterSecureStorage(
            iOptions:
                IOSOptions(accessibility: KeychainAccessibility.first_unlock));
  final FlutterSecureStorage _storage;

  @override
  Future<String?> getString(String key) => _storage.read(key: key);

  @override
  Future<void> setString(String key, String value) => _write(key, value);

  @override
  Future<bool?> getBool(String key) async =>
      _boolFromString(await _storage.read(key: key));

  @override
  Future<void> setBool(String key, bool value) => _write(key, value.toString());

  // -25299 (errSecDuplicateItem): запись, сохранённая с прежним accessibility
  // (unlocked), мешает SecItemAdd с новым. delete() плагина чистит все уровни —
  // удаляем и пишем заново.
  Future<void> _write(String key, String value) async {
    try {
      await _storage.write(key: key, value: value);
    } on PlatformException catch (e) {
      if (!'${e.code} ${e.message}'.contains('-25299')) rethrow;
      await _storage.delete(key: key);
      await _storage.write(key: key, value: value);
    }
  }

  @override
  Future<void> remove(String key) => _storage.delete(key: key);

  bool? _boolFromString(String? value) {
    if (value == null) return null;
    if (value.toLowerCase() == 'true') return true;
    if (value.toLowerCase() == 'false') return false;
    return null;
  }
}
