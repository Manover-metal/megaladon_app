import 'package:flutter/material.dart';
import 'package:megaladon/data/models/error_model.dart';
import 'package:megaladon/generated/l10n/app_localizations.dart';

class ErrorMessage extends StatelessWidget {
  const ErrorMessage({required this.error, this.onRetry, super.key});
  final ErrorModel error;

  /// Есть — под текстом кнопка «Повторить» (списки после сбоя сети).
  final VoidCallback? onRetry;

  @override
  Widget build(BuildContext context) => Column(
        children: [
          ...error.messages.map((e) => Text(e, textAlign: TextAlign.center)),
          if (onRetry != null)
            TextButton(
              onPressed: onRetry,
              child: Text(AppLocalizations.of(context)!.retry),
            ),
        ],
      );
}
