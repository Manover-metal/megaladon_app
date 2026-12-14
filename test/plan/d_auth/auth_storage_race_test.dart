import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:megaladon/core/dio/index.dart';
import 'package:megaladon/data/repositories/auth/auth_repository.dart';

import 'net.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() {
    dotenv.loadFromString(
        isOptional: true, mergeWith: {'BASE_URL': 'https://example.test/api'});
    ApiService.initialize();
  });

  test('выход сразу после read() не возвращает токен в хранилище', () async {
    final storage = MemStorage()..session('a1', 'r1');
    final repo = AuthRepository(localeStorage: storage);

    await repo.read();
    await repo.delete();
    await Future<void>.delayed(Duration.zero);

    expect(storage.values, isEmpty);
  });
}
