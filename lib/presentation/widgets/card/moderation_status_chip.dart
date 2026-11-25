import 'package:flutter/material.dart';
import 'package:megaladon/data/models/dictionary/moderation_status.dart';
import 'package:megaladon/generated/l10n/app_localizations.dart';

/// Чип «На проверке» / «Отклонено». Отклонение красным: автору нужно
/// открыть карточку и прочитать причину.
class ModerationStatusChip extends StatelessWidget {
  const ModerationStatusChip({required this.status, super.key});
  final ModerationStatus status;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final l10n = AppLocalizations.of(context)!;
    final rejected = status == ModerationStatus.rejected;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color:
            rejected ? scheme.error.withValues(alpha: 0.12) : scheme.onTertiary,
        borderRadius: BorderRadius.circular(100),
      ),
      child: Text(
        rejected ? l10n.advertStatusRejected : l10n.advertStatusModerate,
        style: TextStyle(
          fontSize: 12,
          height: 1.2,
          fontWeight: FontWeight.w600,
          color: rejected ? scheme.error : scheme.secondary,
        ),
      ),
    );
  }
}
