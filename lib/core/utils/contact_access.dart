import 'package:megaladon/data/models/user_model.dart';

/// Можно ли зрителю связаться с автором: звонок, чат, отклик, телефон.
/// Одна проверка для деталок, заказа, отклика и чата, чтобы запрет был виден
/// заранее, а не 403-й от сервера после нажатия.
enum ContactAccess {
  allowed,

  /// Гость: нужно войти.
  signIn,

  /// Исполнитель без активной подписки: доступ к контактам платный.
  subscription,

  /// Зритель заблокировал автора.
  blockedByMe,

  /// Автор заблокировал зрителя.
  blockedMe,

  /// Автора нет или он удалил аккаунт.
  unavailable;

  bool get isBlocked => this == blockedByMe || this == blockedMe;
}

/// [blockedLocally] — ответ BlocksCubit: блокировка, сделанная только что,
/// до того как сервер успел отдать обновлённые флаги.
ContactAccess resolveContactAccess({
  required UserModel? viewer,
  required UserModel? author,
  bool blockedLocally = false,
}) {
  if (author == null || author.isDeleted) return ContactAccess.unavailable;
  if (viewer == null) return ContactAccess.signIn;
  if (viewer.id == author.id) return ContactAccess.allowed;
  if (blockedLocally || author.blockedByMe) return ContactAccess.blockedByMe;
  if (author.blockedMe) return ContactAccess.blockedMe;
  final executor = viewer.executor;
  if (executor != null && !executor.hasActiveSubscription) {
    return ContactAccess.subscription;
  }
  return ContactAccess.allowed;
}
