import 'package:flutter/material.dart';
import 'package:megaladon/data/models/contact_model.dart';
import 'package:megaladon/generated/l10n/app_localizations.dart';
import 'package:megaladon/presentation/widgets/snackbars/custom_snackbar.dart';
import 'package:url_launcher/url_launcher.dart';

/// Контакт строкой в сводке: иконка и значение акцентным цветом, нажатие
/// открывает звонок, письмо или сайт. Без списков и шевронов.
class ContactLink extends StatelessWidget {
  const ContactLink(
      {required this.icon, required this.text, required this.uri, super.key});
  final IconData icon;
  final String text;
  final Uri uri;

  Future<void> _open(BuildContext context) async {
    var opened = false;
    try {
      if (await canLaunchUrl(uri)) {
        opened = await launchUrl(uri, mode: LaunchMode.externalApplication);
      }
    } catch (_) {
      opened = false;
    }
    if (!opened && context.mounted) {
      CustomSnackBar.error(
              Text(AppLocalizations.of(context)!.failed_to_open_contact))
          .view(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return InkWell(
      onTap: () => _open(context),
      borderRadius: BorderRadius.circular(6),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 4),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 15, color: scheme.primary),
            const SizedBox(width: 6),
            Flexible(
              child: Text(
                text,
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: scheme.primary,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Контакт, который зрителю пока не положен: замаскированный текст с замком
/// и подсказка, что откроет доступ.
class MaskedContact extends StatelessWidget {
  const MaskedContact({required this.text, required this.hint, super.key});
  final String text;
  final String hint;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 4),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.lock_outline, size: 15, color: scheme.secondary),
              const SizedBox(width: 6),
              Text(
                text,
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: scheme.secondary,
                ),
              ),
            ],
          ),
        ),
        Text(hint, style: TextStyle(fontSize: 12, color: scheme.secondary)),
      ],
    );
  }
}

/// Строка сводки «подпись → значение»; значение — любой виджет, чтобы
/// телефон был ссылкой, а адрес обычным текстом.
class FactRow extends StatelessWidget {
  const FactRow(
      {required this.label,
      required this.child,
      this.labelWidth = 104,
      super.key});
  final String label;
  final Widget child;
  final double labelWidth;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: labelWidth,
          child: Padding(
            padding: const EdgeInsets.only(top: 4),
            child: Text(label,
                style: TextStyle(fontSize: 13, color: scheme.secondary)),
          ),
        ),
        Expanded(child: child),
      ],
    );
  }
}

/// Обычное значение строки сводки.
class FactText extends StatelessWidget {
  const FactText(this.text, {super.key});
  final String text;

  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.only(top: 4),
        child: Text(
          text,
          style: TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w600,
            color: Theme.of(context).textTheme.bodyMedium?.color,
          ),
        ),
      );
}

IconData contactIcon(ContactType type) {
  switch (type) {
    case ContactType.phone:
      return Icons.phone;
    case ContactType.home_phone:
      return Icons.phone_in_talk;
    case ContactType.email:
      return Icons.email_outlined;
    case ContactType.site:
      return Icons.language;
  }
}

Uri contactUri(ContactModel contact) {
  switch (contact.type) {
    case ContactType.phone:
    case ContactType.home_phone:
      return Uri(scheme: 'tel', path: contact.value);
    case ContactType.email:
      return Uri(scheme: 'mailto', path: contact.value);
    case ContactType.site:
      final value = contact.value;
      if (value.startsWith('http://') || value.startsWith('https://')) {
        return Uri.parse(value);
      }
      return Uri.parse('https://$value');
  }
}
