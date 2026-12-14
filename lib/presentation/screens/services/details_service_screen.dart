import 'package:megaladon/presentation/widgets/dialogs/confirm_dialog.dart';
import 'package:megaladon/data/models/dictionary/moderation_status.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:megaladon/data/models/service_model.dart';
import 'package:megaladon/data/models/user_model.dart';
import 'package:megaladon/data/repositories/safety_repository.dart';
import 'package:megaladon/generated/l10n/app_localizations.dart';
import 'package:megaladon/logic/screens/service/delete/service_delete_cubit.dart';
import 'package:megaladon/logic/screens/service/details/service_screen_details_cubit.dart';
import 'package:megaladon/logic/screens/chats/chat_cubit.dart';
import 'package:megaladon/logic/screens/profile/profile_screen_cubit.dart';
import 'package:megaladon/presentation/routing/router.dart';
import 'package:megaladon/presentation/widgets/attachments_view.dart';
import 'package:megaladon/presentation/widgets/buttons/elevated_button.dart';
import 'package:megaladon/presentation/widgets/buttons/outlined_button.dart';
import 'package:megaladon/presentation/widgets/contact/contact_link.dart';
import 'package:megaladon/core/utils/contact_access.dart';
import 'package:megaladon/core/utils/phone_format.dart';
import 'package:megaladon/logic/screens/safety/blocks_cubit.dart';
import 'package:megaladon/presentation/widgets/loader.dart';
import 'package:megaladon/presentation/widgets/message/error_message.dart';
import 'package:megaladon/presentation/widgets/navigate/header.dart';
import 'package:megaladon/presentation/widgets/safety/safety_sheets.dart';
import 'package:megaladon/presentation/widgets/section/content_section.dart';
import 'package:megaladon/presentation/widgets/snackbars/custom_snackbar.dart';
import 'package:megaladon/presentation/widgets/text/hint_text.dart';
import 'package:megaladon/presentation/widgets/tiles/user_tile.dart';
import 'package:megaladon/presentation/widgets/empty_bottom_bar.dart';
import 'package:url_launcher/url_launcher.dart';

class DetailsServiceScreen extends StatefulWidget {
  const DetailsServiceScreen({required this.id, super.key});
  final int id;

  @override
  State<DetailsServiceScreen> createState() => _DetailsServiceScreenState();
}

class _DetailsServiceScreenState extends State<DetailsServiceScreen> {
  static const double _sectionGap = 18;

  @override
  void initState() {
    _refresh();
    super.initState();
  }

  Null Function() _call(String phone) => () {
        final uri = Uri(
          scheme: 'tel',
          path: phone,
        );
        launchUrl(uri);
      };

  /// Отдаём кнопке Future запроса — «Чат» держит крутилку и не принимает
  /// второе нажатие. Переписку открывает ChatOpenListener.
  Future<void> _toChat(ServiceModel service) async {
    final companionId = service.user?.id;
    if (companionId == null) return;
    await context.read<ChatCubit>().openChatWith(companionId);
  }

  void _refresh() {
    final cubit = context.read<ServiceScreenDetailsCubit>();
    // Уже грузится — повторное нажатие не шлёт второй запрос.
    if (cubit.state is ServiceScreenDetailsLoader) return;
    cubit.fetch(id: widget.id);
  }

  Future<void> Function() _onTrailing(ServiceModel service) =>
      () => showModalBottomSheet<void>(
          useRootNavigator: true,
          useSafeArea: true,
          context: context,
          builder: (context) => Container(
                color: Theme.of(context).colorScheme.surface,
                padding: const EdgeInsets.all(20),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    OutlinedButtonApp(
                      onPressed: _toUpdate(service),
                      child: Text(AppLocalizations.of(context)!.update),
                    ),
                    const SizedBox(height: 5),
                    ElevatedButtonApp(
                      onPressed: _toDelete(service, context),
                      child: Text(AppLocalizations.of(context)!.delete),
                    )
                  ],
                ),
              ));

  Null Function() _toUpdate(ServiceModel service) => () {
        context.router.navigate(UpdateServiceRoute(service: service));
      };

  Future<void> Function() _toDelete(ServiceModel service, BuildContext sheet) =>
      () async {
        sheet.router.pop(); // закрываем шторку её контекстом
        if (!await confirmDialog(context,
            title: AppLocalizations.of(context)!.deleteListingTitle,
            body: AppLocalizations.of(context)!.deleteListingBody,
            confirmLabel: AppLocalizations.of(context)!.delete,
            destructive: true)) {
          return;
        }
        if (!mounted) return;
        context.read<ServiceDeleteCubit>().delete(service.id);
      };

  void _deleteListener(BuildContext context, ServiceDeleteState state) {
    if (state is ServiceDeleteSuccess) {
      context.router.popUntil((route) => false);
      context.router.navigate(const InitialRouter(children: [
        AdRouter(children: [MyAdsRoute()])
      ]));
    } else if (state is ServiceDeleteError) {
      context.router.pop();
      CustomSnackBar.error(
        Text(
          state.error.messages.isNotEmpty
              ? state.error.messages.first
              : AppLocalizations.of(context)!.unknown_error,
        ),
      ).view(context);
    }
  }

  /// Объявление принадлежит текущему пользователю. Прежнее условие сводилось
  /// к `null == null` у гостя на объявлении без автора — и меню
  /// «Изменить/Удалить» открывалось постороннему.
  bool _isOwner(ProfileScreenState authState, ServiceModel service) =>
      authState.user?.id != null && authState.user?.id == service.user?.id;

  @override
  Widget build(BuildContext context) =>
      BlocListener<ServiceDeleteCubit, ServiceDeleteState>(
        listener: _deleteListener,
        child: Scaffold(
          appBar: PreferredSize(
            preferredSize: const Size.fromHeight(70),
            child: BlocBuilder<ProfileScreenCubit, ProfileScreenState>(
              builder: (context, authState) => BlocBuilder<
                  ServiceScreenDetailsCubit, ServiceScreenDetailsState>(
                builder: (context, state) {
                  if (state is ServiceScreenDetailsSuccess) {
                    final author = state.service.user;
                    final canReport = author != null &&
                        !author.isDeleted &&
                        authState.user != null &&
                        authState.user!.id != author.id;
                    return HeaderAppBar(
                      isBack: true,
                      compactTitle: true,
                      title: AppLocalizations.of(context)!.service,
                      onTrailing: _isOwner(authState, state.service)
                          ? _onTrailing(state.service)
                          : canReport
                              ? () => showUserActionsSheet(
                                    context,
                                    user: author,
                                    target: ReportTarget.service,
                                    targetId: state.service.id,
                                  )
                              : null,
                    );
                  }
                  return HeaderAppBar(isBack: true, onTrailing: _refresh);
                },
              ),
            ),
          ),
          body:
              BlocBuilder<ServiceScreenDetailsCubit, ServiceScreenDetailsState>(
            builder: (context, state) {
              if (state is ServiceScreenDetailsLoader) {
                return const Loader(padding: 10);
              }
              if (state is ServiceScreenDetailsError) {
                return ErrorMessage(error: state.error);
              }
              if (state is ServiceScreenDetailsSuccess) {
                return _ServiceBody(service: state.service, gap: _sectionGap);
              }
              return const SizedBox.shrink();
            },
          ),
          bottomNavigationBar:
              BlocBuilder<ServiceScreenDetailsCubit, ServiceScreenDetailsState>(
            builder: (context, state) {
              if (state is! ServiceScreenDetailsSuccess) {
                return const EmptyBottomBar();
              }

              return _ContactBar(
                service: state.service,
                onCall: state.service.additionalPhone != null
                    ? _call(state.service.additionalPhone!)
                    : null,
                onChat: () => _toChat(state.service),
              );
            },
          ),
        ),
      );
}

/// Прокручиваемая часть: чип «Услуга» и дата, заголовок, сводка, разделы.
/// Повторяет экран объявления, но без ветвлений по типу.
class _ServiceBody extends StatelessWidget {
  const _ServiceBody({required this.service, required this.gap});
  final ServiceModel service;
  final double gap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final l10n = AppLocalizations.of(context)!;
    final media = service.media.where((file) => file.active).toList();

    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(20, 4, 20, 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (service.status != ModerationStatus.active) ...[
            _ModerationBanner(service: service),
            const SizedBox(height: 12),
          ],
          Row(
            children: [
              const _TypeChip(),
              const Spacer(),
              if (service.createdAt != null)
                Text(
                  service.createdAt!,
                  style: TextStyle(fontSize: 12, color: scheme.secondary),
                ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            service.title,
            style: TextStyle(
              fontSize: 19,
              height: 1.25,
              fontWeight: FontWeight.w700,
              color: theme.textTheme.bodyMedium?.color,
            ),
          ),
          SizedBox(height: gap),
          BlocBuilder<ProfileScreenCubit, ProfileScreenState>(
            builder: (context, stateUser) => _SummaryCard(
                service: service,
                phoneAccess: _access(context, stateUser, service.user)),
          ),
          if (service.description.isNotEmpty) ...[
            SizedBox(height: gap),
            ContentSection(
              title: l10n.description,
              child: Text(
                service.description,
                style: TextStyle(
                  fontSize: 14,
                  height: 1.5,
                  color: theme.textTheme.bodyMedium?.color,
                ),
              ),
            ),
          ],
          SizedBox(height: gap),
          ContentSection(
            title: media.isEmpty
                ? l10n.photosLabel
                : '${l10n.photosLabel} · ${media.length}',
            boxed: media.isEmpty,
            child: media.isEmpty
                ? Text(
                    l10n.no_attached_files,
                    style: TextStyle(fontSize: 13, color: scheme.secondary),
                  )
                : AttachmentsView(images: media),
          ),
          if (service.user != null) ...[
            SizedBox(height: gap),
            _Author(service: service),
          ],
        ],
      ),
    );
  }
}

/// Одна проверка на телефон и панель связи внизу: гость, исполнитель без
/// подписки и блокировка в любую сторону закрывают контакт заранее.
ContactAccess _access(BuildContext context, ProfileScreenState stateUser,
        UserModel? author) =>
    resolveContactAccess(
      viewer: stateUser.user,
      author: author,
      blockedLocally: author != null &&
          context.watch<BlocksCubit>().state.isBlocked(author.id),
    );

/// Автору: объявление на проверке или отклонено (с причиной). Чужие сюда не
/// попадают — бэкенд отдаёт 404 на непрошедшие модерацию объявления.
class _ModerationBanner extends StatelessWidget {
  const _ModerationBanner({required this.service});
  final ServiceModel service;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final l10n = AppLocalizations.of(context)!;
    final rejected = service.status == ModerationStatus.rejected;
    final color = rejected ? scheme.error : scheme.secondary;
    final reason = service.rejectReason;
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: color.withValues(alpha: 0.4)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            rejected ? l10n.advertRejectedTitle : l10n.advertModerateTitle,
            style: TextStyle(fontWeight: FontWeight.w700, color: color),
          ),
          const SizedBox(height: 4),
          Text(
            rejected
                ? (reason != null && reason.isNotEmpty
                    ? l10n.advertRejectedReason(reason)
                    : l10n.advertRejectedHint)
                : l10n.advertModerateHint,
            style: TextStyle(fontSize: 13, color: scheme.secondary),
          ),
        ],
      ),
    );
  }
}

class _TypeChip extends StatelessWidget {
  const _TypeChip();

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final l10n = AppLocalizations.of(context)!;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        // secondaryContainer в светлой теме — плотный #CBD5E1, чип на нём
        // читается тяжелее макета. onTertiary легче и при этом различим в
        // обеих темах: #E2E8F0 и rgb(54,54,54).
        color: scheme.onTertiary,
        borderRadius: BorderRadius.circular(100),
      ),
      child: Text(
        l10n.service,
        style: TextStyle(
          fontSize: 12,
          height: 1.2,
          fontWeight: FontWeight.w600,
          color: scheme.secondary,
        ),
      ),
    );
  }
}

/// Цена крупно, под ней категория, город и дата публикации парами
/// «ключ → значение» — как в сводке заказа.
class _SummaryCard extends StatelessWidget {
  const _SummaryCard({required this.service, required this.phoneAccess});
  final ServiceModel service;
  final ContactAccess phoneAccess;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final l10n = AppLocalizations.of(context)!;

    final rows = <FactRow>[
      if (service.categories.isNotEmpty)
        FactRow(
            label: l10n.serviceCategories,
            child: FactText(service.categoryNames)),
      if (service.city != null)
        FactRow(label: l10n.city, child: FactText(service.city!.name)),
      if (service.createdAt != null)
        FactRow(
            label: l10n.publishedLabel, child: FactText(service.createdAt!)),
      if (service.additionalPhone != null)
        FactRow(
            label: l10n.phoneLabel,
            child: _phone(l10n, service.additionalPhone!)),
    ];

    // «Цена: до» здесь стояла ошибочно: вилки у объявления нет, а у услуги
    // цена стартовая. Цена необязательна — без неё карточка начинается сразу
    // с характеристик, поэтому и разделитель над ними не нужен.
    final amount = service.priceFormatted;
    final price = amount == null ? null : l10n.priceFromAmount(amount);

    return CardBox(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (price != null)
            Text(
              price,
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.w700,
                color: scheme.primary,
              ),
            ),
          if (rows.isNotEmpty) ...[
            if (price != null) ...[
              const SizedBox(height: 12),
              Container(height: 1, color: scheme.onTertiary),
              const SizedBox(height: 12),
            ],
            for (var i = 0; i < rows.length; i++) ...[
              if (i > 0) const SizedBox(height: 5),
              rows[i],
            ],
          ],
        ],
      ),
    );
  }

  Widget _phone(AppLocalizations l10n, String raw) {
    switch (phoneAccess) {
      case ContactAccess.allowed:
        return ContactLink(
          icon: Icons.phone,
          text: PhoneFormat.pretty(raw),
          uri: Uri(scheme: 'tel', path: raw),
        );
      case ContactAccess.signIn:
        return MaskedContact(
            text: PhoneFormat.masked(raw), hint: l10n.phoneSignInHint);
      case ContactAccess.subscription:
        return MaskedContact(
            text: PhoneFormat.masked(raw), hint: l10n.phoneSubscriptionHint);
      case ContactAccess.blockedByMe:
        return MaskedContact(
            text: PhoneFormat.masked(raw), hint: l10n.blockedByMeHint);
      case ContactAccess.blockedMe:
      case ContactAccess.unavailable:
        return MaskedContact(
            text: PhoneFormat.masked(raw), hint: l10n.blockedMeHint);
    }
  }
}

class _Author extends StatelessWidget {
  const _Author({required this.service});
  final ServiceModel service;

  @override
  Widget build(BuildContext context) =>
      BlocBuilder<ProfileScreenCubit, ProfileScreenState>(
        builder: (context, stateUser) {
          final l10n = AppLocalizations.of(context)!;
          final author = service.user!;
          // Удалённый аккаунт открывать нечего, а на собственном профиле
          // вкладка заказов пришла бы пустой: OrderService::index
          // подставляет exclude_user_id.
          final openable = !author.isDeleted && author.id != stateUser.user?.id;

          return ContentSection(
            title: l10n.executorLabel,
            padding: EdgeInsets.zero,
            child: UserTile(
              user: author,
              onTap: openable
                  ? () => context.router.push(
                        UserProfileRoute(userId: author.id),
                      )
                  : null,
            ),
          );
        },
      );
}

/// Закреплённая панель связи. Раньше кнопки лежали под всеми фотографиями,
/// в самом низу прокрутки.
class _ContactBar extends StatelessWidget {
  const _ContactBar({
    required this.service,
    required this.onCall,
    required this.onChat,
  });
  final ServiceModel service;
  final VoidCallback? onCall;
  final VoidCallback onChat;

  @override
  Widget build(BuildContext context) =>
      BlocBuilder<ProfileScreenCubit, ProfileScreenState>(
        builder: (context, stateUser) {
          final l10n = AppLocalizations.of(context)!;
          final author = service.user;

          // Автор удалил аккаунт — ни позвонить, ни написать ему нельзя.
          // Своё объявление тоже не требует кнопок связи.
          if (stateUser.user == null ||
              author == null ||
              author.isDeleted ||
              author.id == stateUser.user?.id) {
            return const EmptyBottomBar();
          }

          final access = _access(context, stateUser, author);
          // Исполнителю без активной подписки закрыты и звонок, и чат:
          // доступ к контактам платный.
          final blocked = access == ContactAccess.subscription;
          final scheme = Theme.of(context).colorScheme;

          // Блокировка в любую сторону: вместо кнопок — причина, и
          // «Разблокировать», если заблокировал я.
          if (access.isBlocked) {
            return _BlockedBar(
              byMe: access == ContactAccess.blockedByMe,
              onUnblock: () => context.read<BlocksCubit>().unblock(author.id),
            );
          }

          return Container(
            decoration: BoxDecoration(
              color: scheme.tertiary,
              border: Border(top: BorderSide(color: scheme.onTertiary)),
            ),
            child: SafeArea(
              top: false,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 10, 20, 10),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Row(
                      children: [
                        if (onCall != null) ...[
                          Expanded(
                            flex: 2,
                            child: ElevatedButtonApp(
                              text: l10n.call,
                              onPressed: blocked ? null : onCall,
                            ),
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: OutlinedButtonApp(
                              text: l10n.chat,
                              onPressed: blocked ? null : onChat,
                            ),
                          ),
                        ] else
                          Expanded(
                            child: OutlinedButtonApp(
                              text: l10n.ask_a_question_in_the_chat,
                              onPressed: blocked ? null : onChat,
                            ),
                          ),
                      ],
                    ),
                    if (blocked) HintText(l10n.contact_requires_subscription),
                  ],
                ),
              ),
            ),
          );
        },
      );
}

/// Нижняя панель, когда связь закрыта блокировкой.
class _BlockedBar extends StatelessWidget {
  const _BlockedBar({required this.byMe, required this.onUnblock});
  final bool byMe;
  final Future<void> Function() onUnblock;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final scheme = Theme.of(context).colorScheme;
    return Container(
      decoration: BoxDecoration(
        color: scheme.tertiary,
        border: Border(top: BorderSide(color: scheme.onTertiary)),
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 10, 20, 10),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              if (byMe)
                OutlinedButtonApp(
                    text: l10n.safetyUnblock, onPressed: onUnblock),
              HintText(byMe ? l10n.blockedByMeHint : l10n.blockedMeHint),
            ],
          ),
        ),
      ),
    );
  }
}
