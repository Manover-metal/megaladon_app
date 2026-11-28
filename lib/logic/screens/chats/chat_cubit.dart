import 'dart:async';

import 'package:dio/dio.dart';
import 'package:equatable/equatable.dart';
import 'package:megaladon/core/image/platform_file.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:megaladon/data/models/chat/chat_model.dart';
import 'package:megaladon/data/models/chat/message_model.dart';
import 'package:megaladon/data/models/error_model.dart';
import 'package:megaladon/data/models/request/params/create/message_create_request_params.dart';
import 'package:megaladon/data/models/request/params/index/message_index_request_params.dart';
import 'package:megaladon/data/repositories/chat_repository.dart';
import 'package:megaladon/logic/auth/auth_bloc.dart';

part 'chat_state.dart';

/// Чаты работают на polling: пока открыт экран списка — по таймеру опрашиваем
/// список чатов, пока открыт конкретный чат — его сообщения. Real-time через
/// websockets/пуши здесь намеренно не используется.
class ChatCubit extends Cubit<ChatState> with WidgetsBindingObserver {
  ChatCubit(this.authBloc) : super(const ChatState()) {
    WidgetsBinding.instance.addObserver(this);
    _listenAuth(authBloc.state);
    _authSub = authBloc.stream.listen(_listenAuth);
  }

  final ChatRepository _repository = ChatRepository();
  final AuthBloc authBloc;

  static const Duration _pollInterval = Duration(seconds: 5);

  /// Список чатов опрашивается и вне экрана чатов — иначе бейдж непрочитанных
  /// в меню оставался бы тем, каким его увидели при последнем заходе в чаты.
  /// Реже, чем на самом экране: он нужен только для счётчика.
  static const Duration _backgroundListInterval = Duration(seconds: 30);

  /// Размер страницы сообщений. Должен совпадать с
  /// [MessageIndexRequestParams.rowsPerPage].
  static const int _pageSize = 50;

  StreamSubscription<AuthState>? _authSub;
  Timer? _chatTimer;
  Timer? _listTimer;
  bool _listActive = false;
  bool _chatPollInFlight = false;

  /// Генератор временных id для оптимистичных сообщений. Отрицательный и
  /// убывающий — чтобы гарантированно не пересекаться с серверными id.
  int _tempIdSeq = -1;

  /// До какого сообщения чат уже помечен прочитанным, по chatId. Нужен, чтобы
  /// опрос открытой переписки не слал отметку каждые пять секунд.
  final Map<int, int> _markedReadUpTo = {};

  // --- Lifecycle -----------------------------------------------------------

  Future<void> initial() async {
    if (authBloc.state is AuthLoginState) {
      await fetchChats();
      _restartListTimer();
    }
  }

  void _listenAuth(AuthState state) {
    if (state is AuthLoginState) {
      initial();
    } else if (state is AuthLogoutState) {
      _dispose();
    }
  }

  void _dispose() {
    _chatTimer?.cancel();
    _listTimer?.cancel();
    _chatTimer = null;
    _listTimer = null;
    _listActive = false;
    _markedReadUpTo.clear();
    emit(const ChatState());
  }

  // --- Список чатов --------------------------------------------------------

  Future<void> fetchChats({bool silent = false}) async {
    if (!silent) {
      if (state.status == ChatScreenMainStatus.loading && state.error == null) {
        return;
      }
      emit(state.copyWith(status: ChatScreenMainStatus.loading, error: null));
    }

    try {
      final chats = await _repository.index();
      // Сохраняем уже загруженные сообщения открытых чатов при обновлении списка
      // (index возвращает чаты без сообщений).
      final merged = chats.map((c) {
        final existing = _chatById(c.id);
        if (existing != null && existing.messages.isNotEmpty) {
          return c.mergeMessages(existing.messages);
        }
        return c;
      }).toList();

      // Бэкенд не отдаёт чаты без сообщений (ChatRepo::index), а только что
      // созданный чат как раз пуст. Открытый чат держим, даже если его нет в
      // ответе: иначе опрос, пришедший сразу после первой отправки, выкинул
      // бы чат вместе с только что отправленным сообщением.
      final activeId = state.activeChatId;
      if (activeId != null && merged.every((c) => c.id != activeId)) {
        final active = _chatById(activeId);
        if (active != null) merged.insert(0, active);
      }
      emit(state.copyWith(
        chats: merged,
        status: ChatScreenMainStatus.success,
      ));
    } catch (error) {
      _handleError(error, silent: silent);
    }
  }

  /// Экран чатов открыт — переключаемся на частый опрос.
  void startListPolling() {
    _listActive = true;
    _restartListTimer();
  }

  /// Экран чатов закрыт. Опрос не останавливаем, а замедляем: бейдж в меню
  /// должен обновляться и с других экранов.
  void stopListPolling() {
    _listActive = false;
    _restartListTimer();
  }

  void _restartListTimer() {
    _listTimer?.cancel();
    _listTimer = null;
    if (authBloc.state is! AuthLoginState) return;
    _listTimer = Timer.periodic(
      _listActive ? _pollInterval : _backgroundListInterval,
      (_) => fetchChats(silent: true),
    );
  }

  // --- Конкретный чат ------------------------------------------------------

  Future<void> openChat(int chatId) async {
    // Если список ещё не загружен, подтягиваем его, чтобы чат существовал в state.
    if (_chatById(chatId) == null) {
      await fetchChats(silent: true);
    }
    emit(state.copyWith(activeChatId: chatId));
    await _fetchAndMerge(chatId, 0, silent: true);
    await _markRead(chatId);
    _restartChatTimer();
  }

  void closeChat() {
    _chatTimer?.cancel();
    _chatTimer = null;
    emit(state.copyWith(clearActiveChatId: true));
  }

  void _restartChatTimer() {
    _chatTimer?.cancel();
    if (state.activeChatId == null) return;
    _chatTimer = Timer.periodic(_pollInterval, (_) => _pollActiveChat());
  }

  Future<void> _pollActiveChat() async {
    final id = state.activeChatId;
    if (id == null || _chatPollInFlight) return;
    _chatPollInFlight = true;
    try {
      await _fetchAndMerge(id, 0, silent: true);
      // Пока переписка открыта, пришедшее сообщение сразу считается
      // прочитанным: опрос списка мог успеть поднять счётчик.
      await _markRead(id);
    } finally {
      _chatPollInFlight = false;
    }
  }

  /// Гасит счётчик непрочитанных у чата: сначала локально, чтобы бейдж исчез
  /// без ожидания сети, затем на сервере. Ошибку глушим — ближайший опрос
  /// списка вернёт настоящий счётчик, и отметка повторится.
  ///
  /// Отметку привязываем к последнему сообщению: пока в открытой переписке
  /// ничего нового не появилось, запрос не повторяется, а как только придёт
  /// новое — уходит сразу, не дожидаясь, пока опрос списка поднимет счётчик.
  Future<void> _markRead(int chatId) async {
    final chat = _chatById(chatId);
    if (chat == null || chat.messages.isEmpty) return;

    final lastId = chat.messages.last.id;
    if (_markedReadUpTo[chatId] == lastId && !chat.hasUnread) return;

    if (chat.hasUnread) {
      emit(state.copyWith(
        chats: state.chats
            .map((c) => c.id == chatId ? c.copyWith(unreadCount: 0) : c)
            .toList(),
      ));
    }

    try {
      await _repository.markRead(chatId);
      _markedReadUpTo[chatId] = lastId;
    } catch (error) {
      // ignore: avoid_print
      print('chat markRead error: $error');
    }
  }

  /// Пагинация вверх: подгружает более старые сообщения открытого чата.
  Future<void> loadOlder(int chatId) async {
    if (state.olderLoading[chatId] == true) return;
    if (state.hasMoreOlder[chatId] == false) return;

    final chat = _chatById(chatId);
    if (chat == null) return;

    emit(state.copyWith(
      olderLoading: {...state.olderLoading, chatId: true},
    ));

    final count =
        await _fetchAndMerge(chatId, chat.messages.length, silent: true);

    final hasMore = {...state.hasMoreOlder};
    if (count >= 0 && count < _pageSize) {
      hasMore[chatId] = false;
    }
    emit(state.copyWith(
      olderLoading: {...state.olderLoading, chatId: false},
      hasMoreOlder: hasMore,
    ));
  }

  /// Загружает страницу сообщений (начиная со [startRow]) и вливает её в чат.
  /// Возвращает число полученных сообщений или -1 при ошибке.
  Future<int> _fetchAndMerge(int chatId, int startRow,
      {bool silent = false}) async {
    try {
      final fetched = await _repository.getMessages(
          chatId, MessageIndexRequestParams(startRow));
      _mergeIntoChat(chatId, fetched);
      return fetched.length;
    } catch (error) {
      _handleError(error, silent: silent);
      return -1;
    }
  }

  /// Вливает сообщения в чат. Чата может ещё не быть в списке: бэкенд
  /// скрывает пустые чаты, и только что созданного там нет. Раньше сообщения
  /// в такой чат молча выбрасывались — первое сообщение пропадало с экрана
  /// до ближайшего опроса списка (вне экрана чатов — до 30 секунд).
  void _mergeIntoChat(int chatId, List<MessageModel> incoming) {
    if (incoming.isEmpty) return;
    final exists = state.chats.any((c) => c.id == chatId);
    final chats = exists
        ? state.chats
            .map((c) => c.id == chatId ? c.mergeMessages(incoming) : c)
            .toList()
        : [ChatModel(id: chatId).mergeMessages(incoming), ...state.chats];
    emit(state.copyWith(chats: chats));
  }

  // --- Отправка ------------------------------------------------------------

  Future<void> sendMessage(int chatId, String text) async {
    final trimmed = text.trim();
    if (trimmed.isEmpty) return;
    if (authBloc.state is! AuthLoginState) return;

    final temp = MessageModel(
      id: _tempIdSeq--,
      createdAt: DateTime.now(),
      text: trimmed,
    );
    _addPending(chatId, temp);

    try {
      final msg = await _repository.sendMessage(
          MessageCreateRequestParams(message: trimmed, chatId: chatId));
      _removePending(chatId, temp);
      // Если ответ распарсился — сразу показываем реальное сообщение.
      // Если нет (msg == null) — его подтянет ближайший опрос.
      if (msg != null) _mergeIntoChat(chatId, [msg]);
    } catch (error) {
      _removePending(chatId, temp);
      _addFailed(chatId, temp);
    }
  }

  Future<void> sendFile(int chatId, PlatformFile file) async {
    if (authBloc.state is! AuthLoginState || file.bytes == null) return;

    final temp = MessageModel(
      id: _tempIdSeq--,
      createdAt: DateTime.now(),
      text: null,
      fileName: file.name,
    );
    _addPending(chatId, temp);

    try {
      final multipart = MultipartFile.fromBytes(
        file.bytes!,
        filename: file.name,
        contentType: _mediaTypeFor(file.name),
      );
      final msg = await _repository.sendMessage(
          MessageCreateRequestParams(chatId: chatId, file: multipart));
      _removePending(chatId, temp);
      if (msg != null) _mergeIntoChat(chatId, [msg]);
    } catch (_) {
      _removePending(chatId, temp);
      _addFailed(chatId, temp);
    }
  }

  DioMediaType? _mediaTypeFor(String name) {
    final ext = name.contains('.') ? name.split('.').last.toLowerCase() : '';
    switch (ext) {
      case 'jpg':
      case 'jpeg':
        return DioMediaType('image', 'jpeg');
      case 'png':
        return DioMediaType('image', 'png');
      case 'pdf':
        return DioMediaType('application', 'pdf');
      case 'doc':
        return DioMediaType('application', 'msword');
      case 'docx':
        return DioMediaType('application',
            'vnd.openxmlformats-officedocument.wordprocessingml.document');
      default:
        return null;
    }
  }

  Future<void> retryMessage(int chatId, MessageModel failed) async {
    final map = Map<int, List<MessageModel>>.from(state.errorMessages);
    map[chatId] = <MessageModel>[...?map[chatId]]
      ..removeWhere((e) => e.id == failed.id);
    emit(state.copyWith(errorMessages: map));
    await sendMessage(chatId, failed.text ?? '');
  }

  void _addPending(int chatId, MessageModel m) {
    final map = Map<int, List<MessageModel>>.from(state.loadingMessages);
    map[chatId] = <MessageModel>[...?map[chatId], m];
    emit(state.copyWith(loadingMessages: map));
  }

  void _removePending(int chatId, MessageModel m) {
    final map = Map<int, List<MessageModel>>.from(state.loadingMessages);
    map[chatId] = <MessageModel>[...?map[chatId]]
      ..removeWhere((e) => e.id == m.id);
    emit(state.copyWith(loadingMessages: map));
  }

  void _addFailed(int chatId, MessageModel m) {
    final map = Map<int, List<MessageModel>>.from(state.errorMessages);
    map[chatId] = <MessageModel>[...?map[chatId], m];
    emit(state.copyWith(errorMessages: map));
  }

  // --- Удаление ------------------------------------------------------------

  /// Удалить чат «у себя». Из списка он уходит сразу, не дожидаясь сети;
  /// если сервер отказал — список перечитывается и чат возвращается, ошибка
  /// уходит вызывающему, чтобы показать её человеку.
  Future<void> deleteChat(int chatId) async {
    if (state.activeChatId == chatId) closeChat();
    emit(state.copyWith(
      chats: state.chats.where((c) => c.id != chatId).toList(),
    ));
    _markedReadUpTo.remove(chatId);
    try {
      await _repository.delete(chatId);
    } catch (error) {
      await fetchChats(silent: true);
      rethrow;
    }
  }

  // --- Создание чатов ------------------------------------------------------

  /// «Написать» / «Чат»: создаёт (или переиспользует) личный чат с
  /// пользователем [userId] и просит его открыть — в state появляется
  /// [ChatState.openRequest]. Переход делает ChatOpenListener, экраны сами
  /// никуда не переходят. [greeting] подставляется в поле ввода, только если
  /// переписки ещё не было.
  ///
  /// Пока чат создаётся, повторный вызов ничего не делает: двойное нажатие
  /// слало два запроса и открывало переписку дважды. Future завершается
  /// после запроса — кнопка держит на это время крутилку.
  Future<void> openChatWith(int userId, {String? greeting}) async {
    if (_creatingChat) return;
    _creatingChat = true;
    try {
      final chat = await _repository.create(userId);
      if (chat == null) return;
      await fetchChats(silent: true);
      emit(state.copyWith(
        openRequest: ChatOpenRequest(
          id: ++_openRequestSeq,
          chat: chat,
          draftMessage: chat.lastMessage == null ? greeting : null,
        ),
      ));
    } catch (error) {
      // Раньше ошибка создания чата никуда не доходила: кнопка просто
      // ничего не делала.
      emit(state.copyWith(
        openRequest: ChatOpenRequest(
          id: ++_openRequestSeq,
          error: error is DioException
              ? ErrorModel.parseDio(error)
              : ErrorModel.nothing,
        ),
      ));
    } finally {
      _creatingChat = false;
    }
  }

  bool _creatingChat = false;
  int _openRequestSeq = 0;

  // --- Прочее --------------------------------------------------------------

  ChatModel? _chatById(int id) {
    for (final c in state.chats) {
      if (c.id == id) return c;
    }
    return null;
  }

  void _handleError(Object error, {bool silent = false}) {
    // Никакого выхода из аккаунта отсюда: список чатов опрашивается таймером
    // каждые 30 секунд, и 403 («не участник чата») выбрасывал пользователя из
    // аккаунта в фоне. Мёртвый токен — это 401, его ловит AuthInterceptor.
    if (silent) {
      // Фоновый опрос не должен ронять экран — просто логируем.
      // ignore: avoid_print
      print('chat poll error: $error');
      return;
    }
    emit(state.copyWith(
      status: ChatScreenMainStatus.error,
      error: error is DioException
          ? ErrorModel.parseDio(error)
          : ErrorModel.nothing,
    ));
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      _restartListTimer();
      if (this.state.activeChatId != null) _restartChatTimer();
    } else {
      _chatTimer?.cancel();
      _listTimer?.cancel();
    }
  }

  @override
  Future<void> close() {
    _authSub?.cancel();
    _chatTimer?.cancel();
    _listTimer?.cancel();
    WidgetsBinding.instance.removeObserver(this);
    return super.close();
  }
}
