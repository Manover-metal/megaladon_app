import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:megaladon/core/dio/index.dart';
import 'package:megaladon/data/models/request/params/index/service_index_request_params.dart';
import 'package:megaladon/data/models/service_model.dart';
import 'package:megaladon/data/repositories/service_repository.dart';
import 'package:megaladon/logic/auth/auth_bloc.dart';
import 'package:megaladon/logic/form/update/service/service_update_form_cubit.dart';
import 'package:megaladon/logic/screens/service/delete/service_delete_cubit.dart';
import 'package:megaladon/logic/screens/service/details/service_screen_details_cubit.dart';
import 'package:megaladon/logic/screens/service/main/service_screen_main_cubit.dart';

ServiceModel _service(int id) =>
    ServiceModel(id: id, title: 'Услуга $id', description: '');

class _FakeRepository extends ServiceRepository {
  int deleted = -1;

  @override
  Future<List<ServiceModel>> index(ServiceIndexRequestParams params) async =>
      [_service(1), _service(2)];

  @override
  Future<ServiceModel> info(int id) async => _service(id);

  @override
  Future<dynamic> delete(int id) async => deleted = id;
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUpAll(() {
    dotenv.loadFromString(isOptional: true, mergeWith: {'BASE_URL': 'https://example.test/api'});
    ApiService.initialize();
  });

  test('лента услуг кладёт список из репозитория в state.services', () async {
    final cubit = ServiceScreenMainCubit(repository: _FakeRepository());
    await cubit.fetch();
    expect(cubit.state.status, ServiceScreenMainStatus.success);
    expect(cubit.state.services.map((s) => s.id), [1, 2]);
  });

  test('деталка услуги грузит модель по id', () async {
    final cubit = ServiceScreenDetailsCubit(ServiceUpdateFormCubit(AuthBloc()),
        repository: _FakeRepository());
    await cubit.fetch(id: 7);
    expect(cubit.state, isA<ServiceScreenDetailsSuccess>());
    expect((cubit.state as ServiceScreenDetailsSuccess).service.id, 7);
  });

  test('удаление услуги зовёт репозиторий и завершается успехом', () async {
    final repo = _FakeRepository();
    final cubit = ServiceDeleteCubit(repository: repo);
    await cubit.delete(5);
    expect(repo.deleted, 5);
    expect(cubit.state, isA<ServiceDeleteSuccess>());
  });
}
