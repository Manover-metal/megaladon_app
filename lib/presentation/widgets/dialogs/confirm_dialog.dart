import 'package:flutter/material.dart';
import 'package:megaladon/generated/l10n/app_localizations.dart';

/// Общий диалог «точно?»: заголовок, пояснение, «Отмена» и кнопка действия.
/// [destructive] красит кнопку действия в цвет ошибки (удаление). Возвращает
/// true только при явном подтверждении; закрытие тапом мимо — false.
Future<bool> confirmDialog(
  BuildContext context, {
  required String title,
  required String body,
  required String confirmLabel,
  bool destructive = false,
}) async {
  final l10n = AppLocalizations.of(context)!;
  final ok = await showDialog<bool>(
    context: context,
    builder: (dialog) => AlertDialog(
      title: Text(title),
      content: Text(body),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(dialog).pop(false),
          child: Text(l10n.cancel),
        ),
        TextButton(
          onPressed: () => Navigator.of(dialog).pop(true),
          child: Text(
            confirmLabel,
            style: destructive
                ? TextStyle(color: Theme.of(dialog).colorScheme.error)
                : null,
          ),
        ),
      ],
    ),
  );
  return ok ?? false;
}
