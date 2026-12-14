import 'package:flutter/material.dart';
import 'package:megaladon/generated/l10n/app_localizations.dart';
import 'package:megaladon/presentation/widgets/dialogs/confirm_dialog.dart';

/// Перехватывает «назад» (кнопка в шапке через router.pop → maybePop, свайп,
/// системная кнопка) и, если форма заполнена, спрашивает, бросить ли её.
class UnsavedChangesScope extends StatelessWidget {
  const UnsavedChangesScope(
      {required this.isDirty, required this.child, super.key});

  final bool Function() isDirty;
  final Widget child;

  @override
  Widget build(BuildContext context) => PopScope<Object?>(
        canPop: false,
        onPopInvokedWithResult: (didPop, _) async {
          if (didPop) return;
          final navigator = Navigator.of(context);
          if (isDirty()) {
            final l10n = AppLocalizations.of(context)!;
            final leave = await confirmDialog(context,
                title: l10n.unsavedTitle,
                body: l10n.unsavedBody,
                confirmLabel: l10n.unsavedLeave,
                destructive: true);
            if (!leave) return;
          }
          navigator.pop();
        },
        child: child,
      );
}
