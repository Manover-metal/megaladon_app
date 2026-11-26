/// Телефон для показа: `+77012345678` → `+7 701 234-56-78`.
class PhoneFormat {
  static const _dots = '··· ·· ··';

  static String _digits(String raw) => raw.replaceAll(RegExp(r'\D'), '');

  /// Одиннадцать цифр с ведущей 7 или 8 — казахстанский/российский номер,
  /// всё остальное отдаём как записано.
  static String pretty(String raw) {
    final d = _digits(raw);
    if (d.length != 11 || !(d.startsWith('7') || d.startsWith('8'))) {
      return raw;
    }
    return '+7 ${d.substring(1, 4)} ${d.substring(4, 7)}-${d.substring(7, 9)}-${d.substring(9)}';
  }

  /// Код и первые три цифры видны, остальное точками: номер есть, но
  /// доступ к нему ещё нужно получить.
  static String masked(String raw) {
    final d = _digits(raw);
    if (d.length != 11 || !(d.startsWith('7') || d.startsWith('8'))) {
      return _dots;
    }
    return '+7 ${d.substring(1, 4)} $_dots';
  }
}
