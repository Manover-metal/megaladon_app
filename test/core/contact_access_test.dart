import 'package:flutter_test/flutter_test.dart';
import 'package:megaladon/core/utils/contact_access.dart';
import 'package:megaladon/data/models/executor_model.dart';
import 'package:megaladon/data/models/user_model.dart';

UserModel _user(int id,
        {ExecutorModel? executor,
        bool blockedByMe = false,
        bool blockedMe = false,
        bool isDeleted = false}) =>
    UserModel(
        id: id,
        name: 'U$id',
        countOrders: null,
        phone: null,
        photo: null,
        city: null,
        executor: executor,
        store: null,
        isDeleted: isDeleted,
        blockedByMe: blockedByMe,
        blockedMe: blockedMe);

void main() {
  final author = _user(2);

  test('гость — нужно войти', () {
    expect(resolveContactAccess(viewer: null, author: author),
        ContactAccess.signIn);
  });

  test('свой объект — доступ есть всегда', () {
    expect(resolveContactAccess(viewer: _user(2), author: author),
        ContactAccess.allowed);
  });

  test('заблокирован мной локально или по флагу сервера', () {
    expect(
        resolveContactAccess(
            viewer: _user(1), author: author, blockedLocally: true),
        ContactAccess.blockedByMe);
    expect(
        resolveContactAccess(
            viewer: _user(1), author: _user(2, blockedByMe: true)),
        ContactAccess.blockedByMe);
  });

  test('заблокировал меня', () {
    expect(
        resolveContactAccess(
            viewer: _user(1), author: _user(2, blockedMe: true)),
        ContactAccess.blockedMe);
  });

  test('удалённый автор — связи нет', () {
    expect(
        resolveContactAccess(
            viewer: _user(1), author: _user(2, isDeleted: true)),
        ContactAccess.unavailable);
    expect(resolveContactAccess(viewer: _user(1), author: null),
        ContactAccess.unavailable);
  });

  test('флаги блокировки парсятся из JSON и по умолчанию false', () {
    final u = UserModel.fromJson({'id': 5, 'name': 'A', 'blocked_me': true});
    expect(u.blockedMe, isTrue);
    expect(u.blockedByMe, isFalse);
  });
}
