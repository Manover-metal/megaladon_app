/// Статус модерации объявления или услуги. Публичная лента отдаёт только
/// [active]; остальные статусы автор видит в своих списках и в карточке.
enum ModerationStatus {
  moderate(1),
  active(2),
  rejected(3);

  const ModerationStatus(this.code);
  final int code;

  static ModerationStatus parse(Object? raw) {
    final code = raw is int ? raw : int.tryParse('$raw');
    return ModerationStatus.values.firstWhere((s) => s.code == code,
        orElse: () => ModerationStatus.active);
  }
}
