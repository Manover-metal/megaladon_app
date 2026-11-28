import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:megaladon/data/models/error_model.dart';
import 'package:megaladon/data/models/user_model.dart';
import 'package:megaladon/data/repositories/safety_repository.dart';
import 'package:megaladon/generated/l10n/app_localizations.dart';
import 'package:megaladon/logic/screens/safety/blocks_cubit.dart';
import 'package:megaladon/presentation/widgets/bottom_sheet/filters/filter_sheet_scaffold.dart';
import 'package:megaladon/presentation/widgets/form/field/text_field.dart';
import 'package:megaladon/presentation/widgets/snackbars/custom_snackbar.dart';

String _errorText(BuildContext context, Object error) {
  final model =
      error is DioException ? ErrorModel.parseDio(error) : ErrorModel.nothing;
  return model.messages.isNotEmpty
      ? model.messages.first
      : AppLocalizations.of(context)!.unknown_error;
}

/// Меню «Пожаловаться / Заблокировать» на чужого пользователя. Открывается из
/// шапки профиля, заказа, объявления и чата. В чате первым пунктом идёт
/// [onDeleteChat]; на удалённый аккаунт жаловаться не на кого, остаётся он один.
Future<void> showUserActionsSheet(
  BuildContext context, {
  required UserModel user,
  ReportTarget target = ReportTarget.user,
  int? targetId,
  VoidCallback? onDeleteChat,
}) =>
    showSheet<void>(
      context,
      BlocProvider.value(
        value: context.read<BlocksCubit>(),
        child: _UserActionsSheet(
          user: user,
          target: target,
          targetId: targetId,
          onDeleteChat: onDeleteChat,
          // Снекбары и диалоги показываем на экране под шторкой — она к тому
          // моменту уже закрыта.
          host: context,
        ),
      ),
    );

class _UserActionsSheet extends StatelessWidget {
  const _UserActionsSheet({
    required this.user,
    required this.target,
    required this.targetId,
    required this.host,
    this.onDeleteChat,
  });

  final UserModel user;
  final ReportTarget target;
  final int? targetId;
  final BuildContext host;
  final VoidCallback? onDeleteChat;

  Future<void> _report(BuildContext context) async {
    Navigator.of(context).pop();
    await showReportSheet(host, user: user, target: target, targetId: targetId);
  }

  Future<void> _toggleBlock(BuildContext context, bool blocked) async {
    Navigator.of(context).pop();
    final l10n = AppLocalizations.of(host)!;
    final cubit = host.read<BlocksCubit>();

    if (!blocked) {
      final ok = await showDialog<bool>(
        context: host,
        builder: (dialog) => AlertDialog(
          title: Text(l10n.safetyBlockTitle),
          content: Text(l10n.safetyBlockBody),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(dialog).pop(false),
              child: Text(l10n.cancel),
            ),
            TextButton(
              onPressed: () => Navigator.of(dialog).pop(true),
              child: Text(l10n.safetyBlock),
            ),
          ],
        ),
      );
      if (ok != true) return;
    }

    try {
      if (blocked) {
        await cubit.unblock(user.id);
      } else {
        await cubit.block(user);
      }
      if (!host.mounted) return;
      CustomSnackBar.success(
        Text(blocked ? l10n.safetyUnblockDone : l10n.safetyBlockDone),
      ).view(host);
    } on Object catch (error) {
      if (!host.mounted) return;
      CustomSnackBar.error(Text(_errorText(host, error))).view(host);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final blocked = context.watch<BlocksCubit>().state.isBlocked(user.id);

    return FilterSheetScaffold(
      title: user.name,
      children: [
        if (onDeleteChat != null)
          SheetTile(
            icon: Icons.delete_outline,
            title: l10n.chatDelete,
            onTap: () {
              Navigator.of(context).pop();
              onDeleteChat!();
            },
          ),
        if (!user.isDeleted) ...[
          SheetTile(
            icon: Icons.flag_outlined,
            title: l10n.safetyReport,
            onTap: () => _report(context),
          ),
          SheetTile(
            icon: blocked ? Icons.lock_open_outlined : Icons.block_outlined,
            title: blocked ? l10n.safetyUnblock : l10n.safetyBlock,
            color: blocked ? null : Theme.of(context).colorScheme.error,
            onTap: () => _toggleBlock(context, blocked),
          ),
        ],
      ],
    );
  }
}

/// Шторка жалобы: причина чипами и необязательный комментарий.
Future<void> showReportSheet(
  BuildContext context, {
  required UserModel user,
  ReportTarget target = ReportTarget.user,
  int? targetId,
}) =>
    showSheet<void>(
      context,
      _ReportSheet(
        user: user,
        target: target,
        targetId: targetId,
        host: context,
      ),
    );

class _ReportSheet extends StatefulWidget {
  const _ReportSheet({
    required this.user,
    required this.target,
    required this.targetId,
    required this.host,
  });

  final UserModel user;
  final ReportTarget target;
  final int? targetId;
  final BuildContext host;

  @override
  State<_ReportSheet> createState() => _ReportSheetState();
}

class _ReportSheetState extends State<_ReportSheet> {
  final _comment = TextEditingController();
  ReportReason? _reason;
  String? _reasonError;

  @override
  void dispose() {
    _comment.dispose();
    super.dispose();
  }

  String _reasonLabel(ReportReason reason, AppLocalizations l10n) {
    switch (reason) {
      case ReportReason.spam:
        return l10n.safetyReasonSpam;
      case ReportReason.abuse:
        return l10n.safetyReasonAbuse;
      case ReportReason.inappropriate:
        return l10n.safetyReasonInappropriate;
      case ReportReason.fake:
        return l10n.safetyReasonFake;
      case ReportReason.other:
        return l10n.safetyReasonOther;
    }
  }

  Future<void> _submit() async {
    final l10n = AppLocalizations.of(context)!;
    final reason = _reason;
    if (reason == null) {
      setState(() => _reasonError = l10n.safetyReasonRequired);
      return;
    }

    try {
      final message = await SafetyRepository().report(
        userId: widget.user.id,
        reason: reason,
        target: widget.target,
        targetId: widget.targetId,
        comment: _comment.text.trim(),
      );
      if (!mounted) return;
      Navigator.of(context).pop();
      if (!widget.host.mounted) return;
      CustomSnackBar.success(Text(message ?? l10n.safetyReportSent))
          .view(widget.host);
    } on Object catch (error) {
      if (!mounted) return;
      CustomSnackBar.error(Text(_errorText(context, error))).view(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);

    return FilterSheetScaffold(
      title: l10n.safetyReportTitle,
      applyLabel: l10n.safetyReportSubmit,
      onApply: _submit,
      children: [
        const SizedBox(height: 6),
        FilterChoiceChips<ReportReason?>(
          values: ReportReason.values,
          selected: _reason,
          label: (reason) => _reasonLabel(reason!, l10n),
          onSelected: (reason) => setState(() {
            _reason = reason;
            _reasonError = null;
          }),
        ),
        if (_reasonError != null)
          Padding(
            padding: const EdgeInsets.only(top: 6),
            child: Text(
              _reasonError!,
              style: TextStyle(color: theme.colorScheme.error, fontSize: 12),
            ),
          ),
        const SizedBox(height: 8),
        TextFieldApp(
          controller: _comment,
          hintText: l10n.safetyCommentHint,
          maxLines: 3,
        ),
      ],
    );
  }
}
