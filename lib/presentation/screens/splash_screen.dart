import 'dart:async';

import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_intro/flutter_intro.dart';
import 'package:is_first_run/is_first_run.dart';
import 'package:megaladon/core/icons/icons.dart';
import 'package:megaladon/generated/l10n/app_localizations.dart';
import 'package:megaladon/logic/auth/auth_bloc.dart';
import 'package:megaladon/presentation/routing/router.dart';
import 'package:megaladon/presentation/widgets/bottom_sheet/add_anything_bottom_sheet.dart';
import 'package:megaladon/presentation/widgets/chat/chat_open_listener.dart';
import 'package:megaladon/presentation/widgets/drawer/drawer_app.dart';
import 'package:megaladon/presentation/widgets/empty_bottom_bar.dart';
import 'package:megaladon/presentation/widgets/notifications/push_open_listener.dart';
import 'package:megaladon/presentation/widgets/snackbars/custom_snackbar.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  /// Группа шагов онбординга, своя на каждый экземпляр экрана.
  ///
  /// flutter_intro строит ключ шага как GlobalStringKey('${group}_$order') и
  /// сравнивает его по строке, а всё состояние Intro статическое. Во время
  /// replaceAll старый и новый SplashScreen живут в дереве одновременно (см.
  /// header_drawer_test), и с общей группой 'default' четыре вкладки двух
  /// экранов делили одни и те же GlobalKey — консоль заливало «Multiple
  /// widgets used the same GlobalKey», особенно после удаления аккаунта с
  /// повторной регистрацией, где replaceAll корня идёт дважды подряд.
  final String _introGroup = 'shell-${identityHashCode(Object())}';

  Null Function() _doubleTap(BuildContext context, PageRouteInfo page) => () {
        context.router.navigate(page);
      };

  Null Function() _handleClick(TabsRouter tabsRouter, int index) => () {
        tabsRouter.setActiveIndex(index);
      };

  Future<void> Function() _add(BuildContext context) => () async {
        await const AddAnythingBottomSheet().show(context);
      };

  Future<void> Function() _introStart(BuildContext context) => () async {
        if (await IsFirstRun.isFirstCall()) {
          Intro.of(context).start(group: _introGroup);
        }
      };

  @override
  Widget build(BuildContext context) => BlocListener<AuthBloc, AuthState>(
      // После выхода из аккаунта уводим на главную (таб заказов), а не на логин.
      // Делаем это реактивно по AuthLogoutState; context.router здесь корневой
      // (SplashScreen — это InitialRouter). Сбрасываем стек, чтобы не остаться
      // на защищённом экране в роли гостя.
      listenWhen: (prev, curr) => curr is AuthLogoutState,
      listener: (context, state) {
        // replaceAll не сбрасывает стеки вкладок, если InitialRouter уже
        // открыт: гость оставался на защищённом экране (например, «Мои
        // заказы»). Сначала откатываем каждую вкладку к её корню.
        final tabs =
            context.router.innerRouterOf<TabsRouter>(InitialRouter.name);
        for (var i = 0; i < 4; i++) {
          tabs?.stackRouterOfIndex(i)?.popUntilRoot();
        }
        unawaited(context.router.replaceAll([
          const InitialRouter(children: [OrderRouter()])
        ]));
        if (state is AuthLogoutState && state.expired) {
          CustomSnackBar.warning(
                  Text(AppLocalizations.of(context)!.session_expired))
              .view(context);
        }
      },
      // «Написать» / «Чат» со всех экранов открывают переписку отсюда —
      // один listener на приложение, см. ChatOpenListener.
      child: PushOpenListener(
          child: ChatOpenListener(
              child: Intro(
                  padding: const EdgeInsets.all(20),
                  borderRadius: BorderRadius.circular(100),
                  maskClosable: true,
                  maskColor: const Color.fromRGBO(19, 78, 74, 0.9),
                  child: AutoTabsScaffold(
                    lazyLoad: true,
                    // Тело уходит под плавающее меню и гаснет градиентом,
                    // а не обрывается ровной линией над пилюлей. Экраны
                    // корневых вкладок отступают снизу на MediaQuery.padding.
                    extendBody: true,
                    drawer: const DrawerApp(),
                    routes: const [
                      OrderRouter(),
                      StoreRouter(),
                      AdRouter(),
                      ProfileRouter(),
                    ],
                    // Плавающая пилюля: отдельная от контента панель с тенью,
                    // «+» — её центральный пункт, а не FAB поверх пустой доли.
                    // На вложенных экранах (деталки, формы, чат) меню нет: у них
                    // свои панели кнопок внизу. Вложенный роутер уведомляет
                    // корневой, поэтому слушаем его.
                    bottomNavigationBuilder: (context, tabsRouter) =>
                        AnimatedBuilder(
                      animation: context.router.root,
                      builder: (context, _) {
                        // На вложенных экранах панели нет, но системный
                        // отступ снизу надо вернуть: при extendBody тело
                        // получает ровно высоту этого виджета, и голый
                        // SizedBox.shrink оставлял SafeArea экранов ни с чем.
                        if (!_onTabRoot(tabsRouter)) {
                          return const EmptyBottomBar();
                        }
                        final bg = Theme.of(context).scaffoldBackgroundColor;
                        // Зона меню непрозрачная: контент растворяется в
                        // полоске над ней, под пилюлей и рядом не просвечивает.
                        return Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Container(
                              height: 24,
                              decoration: BoxDecoration(
                                gradient: LinearGradient(
                                  begin: Alignment.topCenter,
                                  end: Alignment.bottomCenter,
                                  colors: [bg.withValues(alpha: 0), bg],
                                ),
                              ),
                            ),
                            Container(
                              color: bg,
                              child: SafeArea(
                                top: false,
                                child: Padding(
                                  padding:
                                      const EdgeInsets.fromLTRB(12, 0, 12, 10),
                                  child: Container(
                                    height: 64,
                                    decoration: BoxDecoration(
                                      // tertiary в тёмной теме может быть
                                      // полупрозрачным — пилюля всегда плотная.
                                      color: Theme.of(context)
                                          .colorScheme
                                          .tertiary
                                          .withValues(alpha: 1),
                                      borderRadius: BorderRadius.circular(24),
                                      border: Border.all(
                                          color: Theme.of(context)
                                              .colorScheme
                                              .onTertiary),
                                      boxShadow: const [
                                        BoxShadow(
                                          color: Color(0x1F1E293B),
                                          blurRadius: 24,
                                          offset: Offset(0, 8),
                                        ),
                                      ],
                                    ),
                                    child: Row(
                                      children: [
                                        Expanded(
                                          child: IntroStepBuilder(
                                              builder: (context, key) => Tab(
                                                    key: key,
                                                    icon: IconPack.basket,
                                                    label: AppLocalizations.of(
                                                            context)!
                                                        .tabOrders,
                                                    isActive: 0 ==
                                                        tabsRouter.activeIndex,
                                                    click: _handleClick(
                                                        tabsRouter, 0),
                                                    doubleClick: _doubleTap(
                                                        context,
                                                        const InitialRouter(
                                                            children: [
                                                              OrderRouter()
                                                            ])),
                                                  ),
                                              order: 1,
                                              group: _introGroup,
                                              overlayBuilder: (params) => Text(
                                                  AppLocalizations.of(context)!
                                                      .introOrders),
                                              onWidgetLoad:
                                                  _introStart(context)),
                                        ),
                                        Expanded(
                                          child: IntroStepBuilder(
                                            builder: (context, key) => Tab(
                                              key: key,
                                              icon: IconPack.market,
                                              label:
                                                  AppLocalizations.of(context)!
                                                      .tabStores,
                                              isActive:
                                                  1 == tabsRouter.activeIndex,
                                              click:
                                                  _handleClick(tabsRouter, 1),
                                              doubleClick: _doubleTap(
                                                  context,
                                                  const InitialRouter(
                                                      children: [
                                                        StoreRouter()
                                                      ])),
                                            ),
                                            order: 2,
                                            group: _introGroup,
                                            overlayBuilder: (params) => Text(
                                                AppLocalizations.of(context)!
                                                    .introStores),
                                          ),
                                        ),
                                        Expanded(
                                            child: _AddButton(
                                                onPressed: _add(context))),
                                        Expanded(
                                          child: IntroStepBuilder(
                                            builder: (context, key) => Tab(
                                              key: key,
                                              icon: Icons
                                                  .account_balance_wallet_outlined,
                                              label:
                                                  AppLocalizations.of(context)!
                                                      .tabAds,
                                              isActive:
                                                  2 == tabsRouter.activeIndex,
                                              click:
                                                  _handleClick(tabsRouter, 2),
                                              doubleClick: _doubleTap(
                                                  context,
                                                  const InitialRouter(
                                                      children: [AdRouter()])),
                                            ),
                                            order: 3,
                                            group: _introGroup,
                                            overlayBuilder: (params) => Text(
                                                AppLocalizations.of(context)!
                                                    .introAds),
                                          ),
                                        ),
                                        Expanded(
                                          child: IntroStepBuilder(
                                            builder: (context, key) => Tab(
                                              key: key,
                                              icon: IconPack.profile,
                                              label:
                                                  AppLocalizations.of(context)!
                                                      .tabProfile,
                                              isActive:
                                                  3 == tabsRouter.activeIndex,
                                              click:
                                                  _handleClick(tabsRouter, 3),
                                              doubleClick: _doubleTap(
                                                  context,
                                                  const InitialRouter(
                                                      children: [
                                                        ProfileRouter()
                                                      ])),
                                            ),
                                            order: 4,
                                            group: _introGroup,
                                            overlayBuilder: (params) => Text(
                                                AppLocalizations.of(context)!
                                                    .introProfile),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        );
                      },
                    ),
                  )))));
}

/// Открыт ли корень активной вкладки (список), а не вложенный экран.
/// Пока внутренний роутер вкладки ещё не создан (lazyLoad), считаем корнем.
bool _onTabRoot(TabsRouter tabsRouter) {
  final inner = tabsRouter.topMostRouter();
  return identical(inner, tabsRouter) || inner.stackData.length <= 1;
}

class Tab extends StatelessWidget {
  const Tab(
      {required this.icon,
      required this.label,
      required this.isActive,
      required this.click,
      required this.doubleClick,
      super.key});
  final IconData icon;

  /// Подпись под иконкой. Короткие tab-ключи из .arb, а не заголовки экранов:
  /// на 360dp каждому табу достаётся ~72dp, полные названия не влезают.
  final String label;
  final bool isActive;
  final VoidCallback click;
  final VoidCallback doubleClick;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    // Неактивный — серый secondary, а не onSecondary: в светлой теме тот
    // равен primary, и активный таб от остальных было не отличить.
    final color = isActive ? scheme.primary : scheme.secondary;
    return InkWell(
      borderRadius: BorderRadius.circular(16),
      onTap: click,
      onDoubleTap: doubleClick,
      child: Center(
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          constraints: const BoxConstraints(minWidth: 60),
          padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 8),
          decoration: BoxDecoration(
            color: isActive
                ? scheme.primary.withValues(alpha: 0.12)
                : Colors.transparent,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, color: color, size: 22),
              const SizedBox(height: 3),
              // Ужимаем, а не режем: «Объявле…» / «Хабарландырулар» не влезали.
              FittedBox(
                fit: BoxFit.scaleDown,
                child: Text(
                  label,
                  maxLines: 1,
                  style: TextStyle(
                    color: color,
                    fontSize: 10,
                    height: 1.2,
                    fontWeight: isActive ? FontWeight.w600 : FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// «+» в центре пилюли: янтарный круг 48, открывает меню «Создать».
class _AddButton extends StatelessWidget {
  const _AddButton({required this.onPressed});
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Center(
      child: Material(
        color: scheme.primary,
        shape: const CircleBorder(),
        elevation: 4,
        shadowColor: scheme.primary.withValues(alpha: 0.35),
        child: InkWell(
          customBorder: const CircleBorder(),
          onTap: onPressed,
          child: SizedBox(
            width: 48,
            height: 48,
            child: Icon(Icons.add, color: scheme.onPrimary, size: 26),
          ),
        ),
      ),
    );
  }
}
