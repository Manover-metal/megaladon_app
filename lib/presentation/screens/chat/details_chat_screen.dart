import 'dart:async';

import 'package:auto_route/auto_route.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:megaladon/core/image/platform_file.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:megaladon/presentation/widgets/chat/linkified_text.dart';
import 'package:megaladon/presentation/widgets/text/hint_text.dart';
import 'package:megaladon/presentation/widgets/buttons/outlined_button.dart';
import 'package:megaladon/logic/screens/safety/blocks_cubit.dart';
import 'package:megaladon/core/utils/contact_access.dart';
import 'package:intl/intl.dart';
import 'package:megaladon/data/models/chat/chat_model.dart';
import 'package:megaladon/data/models/chat/message_model.dart';
import 'package:megaladon/data/models/user_model.dart';
import 'package:megaladon/generated/l10n/app_localizations.dart';
import 'package:megaladon/logic/screens/chats/chat_cubit.dart';
import 'package:megaladon/logic/screens/profile/profile_screen_cubit.dart';
import 'package:megaladon/presentation/routing/router.dart';
import 'package:megaladon/presentation/widgets/chat/attach_source_modal.dart';
import 'package:megaladon/presentation/widgets/chat/chat_app_bar_title.dart';
import 'package:megaladon/presentation/widgets/chat/delete_chat.dart';
import 'package:megaladon/presentation/widgets/image_viewer.dart';
import 'package:megaladon/presentation/widgets/navigate/header.dart';
import 'package:megaladon/presentation/widgets/safety/safety_sheets.dart';
import 'package:url_launcher/url_launcher.dart';

class DetailsChatScreen extends StatefulWidget {
  const DetailsChatScreen({required this.chat, this.draftMessage, super.key});
  final ChatModel chat;

  /// Заготовка первого сообщения: подставляется в поле ввода, но не
  /// отправляется — пользователь может дописать, стереть или отправить как
  /// есть. Приходит из карточки заказа, когда чат заводят с нуля.
  final String? draftMessage;

  @override
  State<DetailsChatScreen> createState() => _DetailsChatScreenState();
}

class _DetailsChatScreenState extends State<DetailsChatScreen> {
  late TextEditingController _textController;
  late FocusNode _focusNode;
  late ScrollController _scrollController;
  late ChatCubit _cubit;

  @override
  void initState() {
    _cubit = context.read<ChatCubit>();
    _cubit.openChat(widget.chat.id);
    _textController = TextEditingController(text: widget.draftMessage ?? '');
    _focusNode = FocusNode();

    _scrollController = ScrollController();
    _scrollController.addListener(_listenScroll);

    super.initState();
  }

  @override
  void dispose() {
    _cubit.closeChat();
    _textController.dispose();
    _focusNode.dispose();
    _scrollController
      ..removeListener(_listenScroll)
      ..dispose();

    super.dispose();
  }

  void _sendMessage() {
    final text = _textController.value.text;
    if (text.trim().isEmpty) return;
    // Отправка вставляет сообщение оптимистично (появляется сразу), поэтому
    // спускаемся вниз тут же, не дожидаясь ответа сервера.
    _cubit.sendMessage(widget.chat.id, text);
    _scrollToBottom();
    _textController.clear();
    _focusNode.requestFocus();
  }

  Future<void> _attachFile() async {
    final file = await showAttachSourceModal(context);
    if (file == null) return;
    final bytes = await file.readAsBytes();
    // Оптимистичная отправка: сообщение появляется сразу, поэтому спускаемся
    // вниз не дожидаясь ответа сервера (как и в _sendMessage).
    unawaited(
      _cubit.sendFile(
        widget.chat.id,
        PlatformFile(
          name: file.path.split('/').last,
          size: bytes.length,
          bytes: bytes,
          path: file.path,
        ),
      ),
    );
    _scrollToBottom();
  }

  /// Спуск к новейшему сообщению. Список перевёрнут (reverse: true), поэтому
  /// низ — это всегда смещение 0: промахнуться невозможно, значение не
  /// устаревает при смене высоты списка.
  void _scrollToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!_scrollController.hasClients) return;
      _scrollController.animateTo(
        0,
        duration: const Duration(milliseconds: 200),
        curve: Curves.easeOut,
      );
    });
  }

  void _listenScroll() {
    final pos = _scrollController.position;
    // В перевёрнутом списке старые сообщения — у верхнего края, а это
    // maxScrollExtent. Подгружаем историю при подходе к нему.
    if (pos.pixels >= pos.maxScrollExtent - 200) {
      _cubit.loadOlder(widget.chat.id);
    }
  }

  /// Актуальная версия чата: в state она обновляется опросом, widget.chat —
  /// лишь то, с чем экран открыли.
  ChatModel _chatOf(ChatState state) => state.chats.firstWhere(
        (c) => c.id == widget.chat.id,
        orElse: () => widget.chat,
      );

  /// Собеседник удалил аккаунт — писать ему некуда, ввод блокируем.
  bool _isCompanionDeleted(ChatState state) =>
      (_chatOf(state).companion ?? widget.chat.companion)?.isDeleted ?? false;

  /// Блокировка в любую сторону: сервер не примет сообщение (403), поэтому
  /// вместо поля ввода показываем причину. Свежая блокировка — в BlocksCubit,
  /// обратная приходит флагом собеседника с сервера.
  ContactAccess _blockAccess(BuildContext context, ChatState state) {
    final companion = _chatOf(state).companion ?? widget.chat.companion;
    if (companion == null) return ContactAccess.allowed;
    if (companion.blockedByMe ||
        context.watch<BlocksCubit>().state.isBlocked(companion.id)) {
      return ContactAccess.blockedByMe;
    }
    if (companion.blockedMe) return ContactAccess.blockedMe;
    return ContactAccess.allowed;
  }

  /// Немного затемняет цвет (по светлоте), корректно работает и в светлой,
  /// и в тёмной теме. Используется для панели ввода — она должна быть чуть
  /// темнее фона переписки.
  Color _darken(Color color, [double amount = 0.04]) {
    final hsl = HSLColor.fromColor(color);
    return hsl
        .withLightness((hsl.lightness - amount).clamp(0.0, 1.0))
        .toColor();
  }

  /// Меню «Удалить чат / Пожаловаться / Заблокировать». На удалённый аккаунт
  /// жаловаться не на кого — остаётся только удаление.
  void _companionActions() {
    final companion = _chatOf(context.read<ChatCubit>().state).companion ??
        widget.chat.companion;
    showUserActionsSheet(
      context,
      user: UserModel(
        id: companion?.id ?? 0,
        name: companion?.name ?? '',
        countOrders: null,
        phone: null,
        photo: companion?.photoUrl,
        city: null,
        executor: null,
        store: null,
        isDeleted: companion == null || companion.isDeleted,
      ),
      onDeleteChat: _deleteChat,
    );
  }

  Future<void> _deleteChat() async {
    if (await deleteChatFlow(context, widget.chat.id) && mounted) {
      context.router.pop();
    }
  }

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: HeaderAppBar(
          isBack: true,
          centerTitle: false,
          onTrailing: _companionActions,
          backgroundColor: _darken(Theme.of(context).scaffoldBackgroundColor),
          titleWidget: BlocBuilder<ChatCubit, ChatState>(
            builder: (context, state) {
              final companion =
                  _chatOf(state).companion ?? widget.chat.companion;
              return ChatAppBarTitle(
                companion: companion,
                fallbackTitle: AppLocalizations.of(context)!.chat,
                // Удалённый аккаунт открывать нечего: GET /user/{id}/public
                // отдаёт на него 404.
                onTap: companion == null || companion.isDeleted
                    ? null
                    : () => context.router
                        .push(UserProfileRoute(userId: companion.id)),
              );
            },
          ),
        ),
        bottomNavigationBar: BlocBuilder<ChatCubit, ChatState>(
          builder: (context, state) {
            final isDeleted = _isCompanionDeleted(state);
            final access = _blockAccess(context, state);
            if (access.isBlocked) {
              final l10n = AppLocalizations.of(context)!;
              final companionId =
                  (_chatOf(state).companion ?? widget.chat.companion)!.id;
              return Container(
                width: double.infinity,
                padding:
                    const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                color: _darken(Theme.of(context).scaffoldBackgroundColor),
                child: SafeArea(
                  top: false,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      if (access == ContactAccess.blockedByMe)
                        OutlinedButtonApp(
                          text: l10n.safetyUnblock,
                          onPressed: () =>
                              context.read<BlocksCubit>().unblock(companionId),
                        ),
                      HintText(access == ContactAccess.blockedByMe
                          ? l10n.blockedByMeHint
                          : l10n.blockedMeHint),
                    ],
                  ),
                ),
              );
            }
            return Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
              // Панель ввода чуть темнее фона переписки.
              color: _darken(Theme.of(context).scaffoldBackgroundColor),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  SafeArea(
                    top: false,
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        IconButton(
                          icon: Icon(Icons.attach_file,
                              color: isDeleted
                                  ? Theme.of(context).disabledColor
                                  : Theme.of(context).colorScheme.primary),
                          onPressed: isDeleted ? null : _attachFile,
                        ),
                        Expanded(
                          child: TextField(
                            controller: _textController,
                            focusNode: _focusNode,
                            readOnly: isDeleted,
                            minLines: 1,
                            maxLines: 3,
                            textCapitalization: TextCapitalization.sentences,
                            keyboardType: TextInputType.multiline,
                            textInputAction: TextInputAction.newline,
                            style: Theme.of(context).textTheme.bodyMedium,
                            decoration: InputDecoration(
                              hintText: isDeleted
                                  ? AppLocalizations.of(context)!
                                      .chat_companion_deleted
                                  : AppLocalizations.of(context)!
                                      .ask_a_question_in_the_chat,
                              filled: true,
                              fillColor: Theme.of(context).colorScheme.tertiary,
                              isDense: true,
                              contentPadding: const EdgeInsets.symmetric(
                                  horizontal: 16, vertical: 12),
                              enabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(24),
                                borderSide: BorderSide.none,
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(24),
                                borderSide: BorderSide(
                                    color:
                                        Theme.of(context).colorScheme.primary),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Container(
                          decoration: BoxDecoration(
                            color: isDeleted
                                ? Theme.of(context).disabledColor
                                : Theme.of(context).colorScheme.primary,
                            shape: BoxShape.circle,
                          ),
                          child: IconButton(
                            onPressed: isDeleted ? null : _sendMessage,
                            icon: Icon(
                              Icons.near_me_outlined,
                              color: Theme.of(context).colorScheme.onPrimary,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(
                    height: MediaQuery.of(context).viewInsets.bottom,
                  )
                ],
              ),
            );
          },
        ),
        body: BlocBuilder<ProfileScreenCubit, ProfileScreenState>(
          builder: (context, authState) => BlocBuilder<ChatCubit, ChatState>(
            builder: (context, state) {
              final chat = _chatOf(state);
              final pending = state.loadingMessages[widget.chat.id] ?? const [];
              final failed = state.errorMessages[widget.chat.id] ?? const [];

              // Визуальный порядок сверху вниз: старые → новые, затем
              // отправляемые и неотправленные. Переворачиваем, потому что
              // ListView(reverse: true) кладёт индекс 0 вниз — так новейшее
              // всегда на смещении 0.
              final items = <_ChatItem>[
                ...chat.messages.map((m) => _ChatItem(m,
                    isMe: m.user?.id == authState.user?.id ||
                        m.user?.id == null)),
                ...pending.map((m) =>
                    _ChatItem(m, isMe: true, isUploading: m.fileName != null)),
                ...failed.map((m) => _ChatItem(m, isMe: true, isError: true)),
              ].reversed.toList();

              if (items.isEmpty) {
                return Center(
                  child: Text(AppLocalizations.of(context)!.noMessagesInChat),
                );
              }

              return CupertinoScrollbar(
                controller: _scrollController,
                child: ListView.builder(
                  controller: _scrollController,
                  reverse: true,
                  padding:
                      const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                  itemCount: items.length,
                  itemBuilder: (context, index) {
                    final it = items[index];
                    final bubble = message(
                        context, it.model, it.isMe, it.isError, it.isUploading);
                    // Неотправленный текст: тап — повторная отправка.
                    if (!it.isError || it.model.text == null) return bubble;
                    return GestureDetector(
                      behavior: HitTestBehavior.opaque,
                      onTap: () => unawaited(
                          _cubit.retryMessage(widget.chat.id, it.model)),
                      child: bubble,
                    );
                  },
                ),
              );
            },
          ),
        ),
      );

  // Пузырь сообщения: только текст и время отправки. Мои сообщения справа,
  // собеседника — зеркально слева (другой цвет и «хвостик» на другом углу).
  Widget message(BuildContext context, MessageModel message, bool isMe,
      [bool isError = false, bool isUploading = false]) {
    final time = DateFormat('HH:mm').format(message.createdAt.toLocal());
    final timeColor =
        Theme.of(context).textTheme.bodyMedium?.color?.withValues(alpha: 0.5);
    final content = _messageContent(context, message, isUploading);
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment:
            isMe ? MainAxisAlignment.end : MainAxisAlignment.start,
        children: [
          Container(
            constraints: BoxConstraints(
              maxWidth: MediaQuery.of(context).size.width * 0.75,
            ),
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
            decoration: BoxDecoration(
              color: isMe
                  ? Theme.of(context).colorScheme.primary.withValues(alpha: 0.2)
                  : Theme.of(context).colorScheme.tertiary,
              borderRadius: BorderRadius.only(
                topLeft: const Radius.circular(16),
                topRight: const Radius.circular(16),
                bottomLeft: Radius.circular(isMe ? 16 : 4),
                bottomRight: Radius.circular(isMe ? 4 : 16),
              ),
            ),
            child: Column(
              crossAxisAlignment:
                  isMe ? CrossAxisAlignment.end : CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                content,
                const SizedBox(height: 2),
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    if (isError) ...[
                      const Icon(Icons.error_outline_rounded,
                          color: Colors.red, size: 14),
                      const SizedBox(width: 4),
                      Text(
                        AppLocalizations.of(context)!.tapToRetry,
                        style: const TextStyle(fontSize: 11, color: Colors.red),
                      ),
                      const SizedBox(width: 6),
                    ],
                    Text(
                      time,
                      style: Theme.of(context)
                          .textTheme
                          .bodySmall
                          ?.copyWith(fontSize: 11, color: timeColor),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _messageContent(
      BuildContext context, MessageModel message, bool isUploading) {
    if (isUploading) {
      return Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.insert_drive_file, size: 20),
          const SizedBox(width: 8),
          Flexible(
            child: Text(message.fileName ?? '',
                maxLines: 1, overflow: TextOverflow.ellipsis),
          ),
          const SizedBox(width: 8),
          const SizedBox(
            width: 16,
            height: 16,
            child: CircularProgressIndicator(strokeWidth: 2),
          ),
        ],
      );
    }

    final url = message.file;
    // Файл ещё не на сервере (например, неотправленное сообщение): server URL
    // нет, но имя файла есть — показываем строку с именем, а не пустой пузырь.
    // Красный индикатор ошибки рисует внешний message() по isError.
    if (url == null && message.fileName != null) {
      return Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.insert_drive_file, size: 20),
          const SizedBox(width: 8),
          Flexible(
            child: Text(message.fileName!,
                maxLines: 1, overflow: TextOverflow.ellipsis),
          ),
        ],
      );
    }
    if (url != null && _isImage(message.fileName ?? url)) {
      return GestureDetector(
        onTap: () => Navigator.of(context).push(
          MaterialPageRoute<void>(
            builder: (_) => ImageViewerScreen(url: url),
          ),
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(12),
          child: CachedNetworkImage(
            imageUrl: url,
            width: 200,
            fit: BoxFit.cover,
            placeholder: (_, __) => const SizedBox(
              width: 200,
              height: 120,
              child: Center(
                child: CircularProgressIndicator(strokeWidth: 2),
              ),
            ),
            errorWidget: (_, __, ___) => const SizedBox(
              width: 200,
              height: 120,
              child: Icon(Icons.broken_image_outlined),
            ),
          ),
        ),
      );
    }

    if (url != null) {
      return GestureDetector(
        onTap: () => _openFile(context, url),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.insert_drive_file, size: 20),
            const SizedBox(width: 8),
            Flexible(
              child: Text(message.fileName ?? '',
                  maxLines: 1, overflow: TextOverflow.ellipsis),
            ),
          ],
        ),
      );
    }

    return LinkifiedText(
      message.text ?? '',
      style: Theme.of(context).textTheme.bodyMedium,
    );
  }

  bool _isImage(String name) {
    final ext = name.contains('.') ? name.split('.').last.toLowerCase() : '';
    return ext == 'jpg' || ext == 'jpeg' || ext == 'png';
  }

  Future<void> _openFile(BuildContext context, String url) async {
    final ok =
        await launchUrl(Uri.parse(url), mode: LaunchMode.externalApplication);
    if (!ok && context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(AppLocalizations.of(context)!.file_open_error)),
      );
    }
  }
}

/// Элемент ленты переписки: сообщение плюс флаги отрисовки. Объединяет
/// реальные, отправляемые и неотправленные сообщения в один список для
/// ListView.builder.
class _ChatItem {
  const _ChatItem(this.model,
      {required this.isMe, this.isError = false, this.isUploading = false});

  final MessageModel model;
  final bool isMe;
  final bool isError;
  final bool isUploading;
}
