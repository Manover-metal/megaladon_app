import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:megaladon/generated/l10n/app_localizations.dart';
import 'package:megaladon/logic/screens/chats/chat_cubit.dart';
import 'package:megaladon/presentation/widgets/card/chat_card.dart';
import 'package:megaladon/presentation/widgets/chat/delete_chat.dart';
import 'package:megaladon/presentation/widgets/loader.dart';
import 'package:megaladon/presentation/widgets/message/error_message.dart';
import 'package:megaladon/presentation/widgets/message/stock_message.dart';
import 'package:megaladon/presentation/widgets/navigate/header.dart';

class ListChatsScreen extends StatefulWidget {
  const ListChatsScreen({super.key});

  @override
  State<ListChatsScreen> createState() => _ListChatsScreenState();
}

class _ListChatsScreenState extends State<ListChatsScreen> {
  late ScrollController _scrollController;
  late ChatCubit _cubit;

  Future<void> _refresh() async => _cubit.fetchChats();

  @override
  void initState() {
    _scrollController = ScrollController();
    _cubit = context.read<ChatCubit>();
    _refresh();
    _cubit.startListPolling();
    super.initState();
  }

  @override
  void dispose() {
    _cubit.stopListPolling();
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: HeaderAppBar(
          isMenu: true,
          title: AppLocalizations.of(context)!.chats,
        ),
        body: RefreshIndicator(
          color: Colors.white,
          onRefresh: _refresh,
          child: CupertinoScrollbar(
            controller: _scrollController,
            child: SingleChildScrollView(
              controller: _scrollController,
              child: Container(
                constraints: BoxConstraints(
                    minHeight: MediaQuery.of(context).size.height),
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: BlocBuilder<ChatCubit, ChatState>(
                  builder: (context, state) => Column(
                    children: [
                      if (state.chats.isEmpty)
                        StockMessage(
                            empty: state.chats.isEmpty,
                            name: AppLocalizations.of(context)!.chats),
                      // Свайп влево — удалить чат «у себя».
                      for (final chat in state.chats)
                        Dismissible(
                          key: ValueKey('chat-${chat.id}'),
                          direction: DismissDirection.endToStart,
                          confirmDismiss: (_) =>
                              deleteChatFlow(context, chat.id),
                          background: _DeleteBackground(),
                          child: ChatCard(chat: chat),
                        ),
                      if (state.status == ChatScreenMainStatus.loading)
                        const Loader(padding: 10)
                      else if (state.status == ChatScreenMainStatus.error)
                        ErrorMessage(error: state.error!)
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      );
}

/// Красная подложка под уезжающей карточкой: корзина у правого края.
class _DeleteBackground extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: Container(
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.only(right: 20),
        decoration: BoxDecoration(
          color: scheme.error,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Icon(Icons.delete_outline, color: scheme.onError),
      ),
    );
  }
}
