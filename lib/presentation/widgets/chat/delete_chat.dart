import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:megaladon/data/models/error_model.dart';
import 'package:megaladon/generated/l10n/app_localizations.dart';
import 'package:megaladon/logic/screens/chats/chat_cubit.dart';
import 'package:megaladon/presentation/widgets/dialogs/confirm_dialog.dart';
import 'package:megaladon/presentation/widgets/snackbars/custom_snackbar.dart';

/// «Удалить чат?» — объясняет, что переписка пропадёт только у себя.
Future<bool> confirmDeleteChat(BuildContext context) {
  final l10n = AppLocalizations.of(context)!;
  return confirmDialog(
    context,
    title: l10n.chatDeleteTitle,
    body: l10n.chatDeleteBody,
    confirmLabel: l10n.delete,
    destructive: true,
  );
}

/// Подтверждение, запрос, снекбар. Возвращает true, если чат удалён.
Future<bool> deleteChatFlow(BuildContext context, int chatId) async {
  if (!await confirmDeleteChat(context)) return false;
  if (!context.mounted) return false;
  final l10n = AppLocalizations.of(context)!;
  try {
    await context.read<ChatCubit>().deleteChat(chatId);
    if (context.mounted)
      CustomSnackBar.success(Text(l10n.chatDeleted)).view(context);
    return true;
  } on Object catch (error) {
    if (!context.mounted) return false;
    final model =
        error is DioException ? ErrorModel.parseDio(error) : ErrorModel.nothing;
    CustomSnackBar.error(Text(model.messages.isNotEmpty
            ? model.messages.first
            : l10n.unknown_error))
        .view(context);
    return false;
  }
}
