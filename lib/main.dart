import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_native_splash/flutter_native_splash.dart';
import 'package:megaladon/core/app_config.dart';
import 'package:megaladon/core/dio/index.dart';
import 'package:megaladon/core/fb_notification/index.dart';
import 'package:megaladon/core/get.dart';
import 'package:megaladon/core/themes/dark.dart';
import 'package:megaladon/core/themes/light.dart';
import 'package:megaladon/data/repositories/review_repository.dart';
import 'package:megaladon/firebase_options.dart';
import 'package:megaladon/generated/l10n/app_localizations.dart';
import 'package:megaladon/logic/auth/auth_bloc.dart';
import 'package:megaladon/logic/dictionary/dictionary_cubit.dart';
import 'package:megaladon/logic/form/auth/auth_form_cubit.dart';
import 'package:megaladon/logic/form/create/ad/ad_create_form_cubit.dart';
import 'package:megaladon/logic/form/create/offer/create_offer_form_cubit.dart';
import 'package:megaladon/logic/form/create/order/order_create_form_cubit.dart';
import 'package:megaladon/logic/form/price/price_form_cubit.dart';
import 'package:megaladon/logic/form/register/register_executor/register_executor_form_cubit.dart';
import 'package:megaladon/logic/form/register/register_store/register_store_form_cubit.dart';
import 'package:megaladon/logic/form/register/register_user/register_user_form_cubit.dart';
import 'package:megaladon/logic/form/update/ad/ad_update_form_cubit.dart';
import 'package:megaladon/logic/form/update/executor/change_executor_form_cubit.dart';
import 'package:megaladon/logic/form/update/order/order_update_form_cubit.dart';
import 'package:megaladon/logic/form/update/store/change_store_form_cubit.dart';
import 'package:megaladon/logic/form/verify/verify_form_cubit.dart';
import 'package:megaladon/logic/locale/locale_cubit.dart';
import 'package:megaladon/logic/register/register_executor/register_executor_bloc.dart';
import 'package:megaladon/logic/register/register_store/register_store_bloc.dart';
import 'package:megaladon/logic/register/register_user/register_user_bloc.dart';
import 'package:megaladon/logic/screens/advert/delete/advert_delete_cubit.dart';
import 'package:megaladon/logic/screens/advert/details/advert_screen_details_cubit.dart';
// import 'generated/codegen_loader.g.dart';
import 'package:megaladon/logic/screens/advert/main/advert_screen_main_cubit.dart';
import 'package:megaladon/logic/screens/advert/my/advert_screen_my_cubit.dart';
import 'package:megaladon/logic/screens/auth/password_recovery/password_recovery_cubit.dart';
import 'package:megaladon/logic/screens/chats/chat_cubit.dart';
import 'package:megaladon/logic/screens/executors/details/executor_screen_details_cubit.dart';
import 'package:megaladon/logic/screens/executors/favorite/add_favorite_cubit.dart';
import 'package:megaladon/logic/screens/executors/my/executor_screen_my_cubit.dart';
import 'package:megaladon/logic/screens/offers/details/offer_screen_details_cubit.dart';
import 'package:megaladon/logic/screens/offers/list/offer_screen_main_cubit.dart';
import 'package:megaladon/logic/screens/orders/badges/order_badges_cubit.dart';
import 'package:megaladon/logic/screens/orders/delete/order_delete_cubit.dart';
import 'package:megaladon/logic/screens/orders/details/order_screen_details_cubit.dart';
import 'package:megaladon/logic/screens/orders/main/order_screen_main_cubit.dart';
import 'package:megaladon/logic/screens/orders/my/order_screen_my_cubit.dart';
import 'package:megaladon/logic/screens/orders/review/review_cubit.dart';
import 'package:megaladon/logic/screens/profile/change_executor/change_executor_bloc.dart';
import 'package:megaladon/logic/screens/profile/change_password/change_password_cubit.dart';
import 'package:megaladon/logic/screens/profile/change_phone/change_phone_cubit.dart';
import 'package:megaladon/logic/screens/profile/change_photo/change_photo_cubit.dart';
import 'package:megaladon/logic/screens/profile/change_store/change_store_bloc.dart';
import 'package:megaladon/logic/screens/profile/delete_account/delete_account_cubit.dart';
import 'package:megaladon/logic/screens/profile/profile_screen_cubit.dart';
import 'package:megaladon/logic/screens/safety/blocks_cubit.dart';
import 'package:megaladon/logic/screens/service/main/service_screen_main_cubit.dart';
import 'package:megaladon/logic/screens/service/details/service_screen_details_cubit.dart';
import 'package:megaladon/logic/screens/service/delete/service_delete_cubit.dart';
import 'package:megaladon/logic/form/create/service/service_create_form_cubit.dart';
import 'package:megaladon/logic/form/update/service/service_update_form_cubit.dart';
import 'package:megaladon/logic/screens/service/my/service_screen_my_cubit.dart';
import 'package:megaladon/logic/screens/store/details/store_screen_details_cubit.dart';
import 'package:megaladon/logic/screens/store/main/store_screen_main_cubit.dart';
import 'package:megaladon/logic/screens/store/rate/rate_store_cubit.dart';
import 'package:megaladon/logic/screens/support/support_cubit.dart';
import 'package:megaladon/logic/subscribe/subscribe_cubit.dart';
import 'package:megaladon/logic/theme/theme_cubit.dart';
import 'package:megaladon/presentation/routing/guards/auth_guard.dart';
import 'package:megaladon/presentation/routing/router.dart';

Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  print('Handling a background message: ${message.messageId}');
}

void main() async {
  final widgetsBinding = WidgetsFlutterBinding.ensureInitialized();

  // Нативный сплеш держим до первого кадра Flutter-а: между ним и UI лежит
  // асинхронная инициализация (dotenv, GetIt, Firebase, пуши), без preserve
  // на её время показался бы пустой экран.
  FlutterNativeSplash.preserve(widgetsBinding: widgetsBinding);

  // ВРЕМЕННАЯ ДИАГНОСТИКА. Flutter печатает подробности ошибки целиком только
  // для первой в серии, остальные схлопывает в одну строку «Multiple widgets
  // used the same GlobalKey.» без имени ключа и родителей. Сброс счётчика
  // перед каждым выводом возвращает полный текст каждый раз.
  if (kDebugMode) {
    final presentError = FlutterError.onError;
    FlutterError.onError = (details) {
      FlutterError.resetErrorCount();
      presentError?.call(details);
    };
  }

  // FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);
  await dotenv.load(fileName: '.env');
  await initializeGetIt();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  await FbNotificationService.initialize();
  ApiService.initialize();
  await AppConfig.init();

  runApp(App());
}

class App extends StatelessWidget {
  App({super.key});
  final RegisterExecutorBloc registerExecutorBloc = RegisterExecutorBloc();
  final RegisterStoreBloc registerStoreBloc = RegisterStoreBloc();
  late AuthBloc authBloc = AuthBloc()..add(AuthInitialEvent());
  late ProfileScreenCubit profileCubit = ProfileScreenCubit(authBloc);

  @override
  Widget build(BuildContext context) => MultiBlocProvider(
        providers: [
          BlocProvider<LocaleCubit>(create: (_) => LocaleCubit()),
          BlocProvider<ThemeCubit>(create: (_) => ThemeCubit()),
          BlocProvider<RegisterExecutorBloc>(
            create: (context) => registerExecutorBloc,
          ),
          BlocProvider<RegisterStoreBloc>(
            create: (context) => registerStoreBloc,
          )
        ],
        child: BlocProvider<AuthBloc>(
          lazy: false,
          create: (context) => authBloc,
          child: MultiBlocProvider(
            providers: [
              BlocProvider<RegisterUserBloc>(
                create: (context) => RegisterUserBloc(),
              ),
              BlocProvider<AuthFormCubit>(create: (context) => AuthFormCubit()),
              BlocProvider<PasswordRecoveryCubit>(
                  create: (context) => PasswordRecoveryCubit()),
              BlocProvider<RegisterUserFormCubit>(
                  create: (context) => RegisterUserFormCubit()),
              BlocProvider<RegisterStoreFormCubit>(
                  create: (context) => RegisterStoreFormCubit()),
              BlocProvider<RegisterExecutorFormCubit>(
                  create: (context) => RegisterExecutorFormCubit()),
              BlocProvider<VerifyFormCubit>(
                  create: (context) => VerifyFormCubit()),
              BlocProvider<AdvertScreenMainCubit>(
                  create: (context) => AdvertScreenMainCubit()),
              BlocProvider<AdvertScreenMyCubit>(
                  create: (context) => AdvertScreenMyCubit(authBloc)),
              BlocProvider<ServiceScreenMyCubit>(
                  create: (context) => ServiceScreenMyCubit(authBloc)),
              BlocProvider<OrderScreenMainCubit>(
                  create: (context) => OrderScreenMainCubit()),
              BlocProvider<ExecutorScreenMyCubit>(
                  create: (context) => ExecutorScreenMyCubit(authBloc)),
              // lazy: false — cubit подписывается на authBloc.stream в
              // конструкторе, и только эта подписка запускает загрузку
              // профиля по AuthLoginState. Пока провайдер был ленивым, у
              // гостя cubit не существовал вовсе (в DrawerApp всё, что его
              // читает, спрятано за `authState is AuthLoginState`), событие
              // входа уходило в никуда, и данные подтягивались лишь когда
              // ProfileScreen впервые читал cubit из context.
              BlocProvider<ProfileScreenCubit>(
                lazy: false,
                create: (context) => profileCubit,
              ),
              BlocProvider<OrderScreenMyCubit>(
                  create: (context) => OrderScreenMyCubit(authBloc)),
              BlocProvider<OrderScreenDetailsCubit>(
                  create: (context) => OrderScreenDetailsCubit()),
              BlocProvider<AdUpdateFormCubit>(
                  create: (context) => AdUpdateFormCubit(authBloc)),
              BlocProvider<AdvertScreenDetailsCubit>(
                  create: (context) => AdvertScreenDetailsCubit(
                      context.read<AdUpdateFormCubit>())),
              BlocProvider<ServiceScreenMainCubit>(
                  create: (context) => ServiceScreenMainCubit()),
              BlocProvider<ServiceUpdateFormCubit>(
                  create: (context) => ServiceUpdateFormCubit(authBloc)),
              BlocProvider<ServiceScreenDetailsCubit>(
                  create: (context) => ServiceScreenDetailsCubit(
                      context.read<ServiceUpdateFormCubit>())),
              BlocProvider<ServiceDeleteCubit>(
                  create: (context) => ServiceDeleteCubit()),
              BlocProvider<ServiceCreateFormCubit>(
                  create: (context) => ServiceCreateFormCubit(authBloc)),
              BlocProvider<StoreScreenMainCubit>(
                  create: (context) => StoreScreenMainCubit()),
              BlocProvider<StoreScreenDetailsCubit>(
                  create: (context) => StoreScreenDetailsCubit()),
              BlocProvider<ExecutorScreenDetailsCubit>(
                  create: (context) => ExecutorScreenDetailsCubit()),
              BlocProvider<OfferScreenMainCubit>(
                  create: (context) => OfferScreenMainCubit()),
              BlocProvider<OfferScreenDetailsCubit>(
                  create: (context) => OfferScreenDetailsCubit()),
              BlocProvider<DictionaryCubit>(
                  lazy: false,
                  create: (context) => DictionaryCubit()..initial()),
              BlocProvider<AdCreateFormCubit>(
                  create: (context) => AdCreateFormCubit(authBloc)),
              BlocProvider<OrderCreateFormCubit>(
                  create: (context) => OrderCreateFormCubit(authBloc)),
              BlocProvider<CreateOfferFormCubit>(
                  create: (context) => CreateOfferFormCubit(authBloc)),
              BlocProvider<OrderUpdateFormCubit>(
                  create: (context) => OrderUpdateFormCubit(authBloc)),
              BlocProvider<ChatCubit>(
                  lazy: false, create: (context) => ChatCubit(authBloc)),
              // lazy: false — бейдж в меню должен быть заполнен ещё до того,
              // как пользователь впервые откроет списки заказов.
              BlocProvider<OrderBadgesCubit>(
                  lazy: false, create: (context) => OrderBadgesCubit(authBloc)),
              // lazy: false — purchaseStream слушаем с запуска, см. listenStore().
              BlocProvider<SubscribeCubit>(
                  lazy: false,
                  create: (context) => SubscribeCubit()..listenStore()),
              BlocProvider<ReviewCubit>(
                  create: (context) => ReviewCubit(ReviewRepository())),
              BlocProvider<OrderDeleteCubit>(
                  create: (context) => OrderDeleteCubit()),
              BlocProvider<AddFavoriteCubit>(
                  create: (context) => AddFavoriteCubit()),
              BlocProvider<RateStoreCubit>(
                  create: (context) => RateStoreCubit()),
              BlocProvider<AdvertDeleteCubit>(
                  create: (context) => AdvertDeleteCubit()),
              // lazy: false — список блокировок нужен экранам чужих
              // профилей ещё до того, как откроют «Заблокированные».
              BlocProvider<BlocksCubit>(
                  lazy: false, create: (context) => BlocksCubit(authBloc)),
              BlocProvider<SupportCubit>(create: (context) => SupportCubit()),
            ],
            child: MultiBlocProvider(
              providers: [
                BlocProvider<PriceFormCubit>(
                  create: (context) => PriceFormCubit(profileCubit, authBloc),
                ),
                BlocProvider<ChangePhotoCubit>(
                  create: (context) => ChangePhotoCubit(profileCubit, authBloc),
                ),
                BlocProvider<ChangeExecutorBloc>(
                  create: (context) =>
                      ChangeExecutorBloc(profileCubit, authBloc),
                ),
                BlocProvider<ChangeExecutorFormCubit>(
                  create: (context) => ChangeExecutorFormCubit(),
                ),
                BlocProvider<ChangeStoreBloc>(
                  create: (context) => ChangeStoreBloc(profileCubit, authBloc),
                ),
                BlocProvider<ChangeStoreFormCubit>(
                  create: (context) => ChangeStoreFormCubit(),
                ),
                BlocProvider<ChangePasswordCubit>(
                  create: (context) => ChangePasswordCubit(authBloc),
                ),
                BlocProvider<DeleteAccountCubit>(
                  create: (context) => DeleteAccountCubit(authBloc),
                ),
                BlocProvider<ChangePhoneCubit>(
                  create: (context) => ChangePhoneCubit(profileCubit, authBloc),
                ),
              ],
              child: const AppState(),
            ),
          ),
        ),
      );
}

class AppState extends StatefulWidget {
  const AppState({super.key});

  @override
  State<AppState> createState() => _AppStateState();
}

class _AppStateState extends State<AppState> {
  late AppRouter _appRouter;
  final maxPossibleTsf = 1.1;

  @override
  void initState() {
    _appRouter = AppRouter(
        notAuthGuard: NotAuthGuard(context), authGuard: AuthGuard(context));
    // Убираем нативный сплеш только после того, как первый кадр приложения
    // отрисован, иначе на стыке мелькает пустой фон MaterialApp.
    WidgetsBinding.instance
        .addPostFrameCallback((_) => FlutterNativeSplash.remove());
    super.initState();
  }

  @override
  Widget build(BuildContext context) => BlocBuilder<LocaleCubit, Locale>(
        builder: (context, locale) => BlocBuilder<ThemeCubit, ThemeMode>(
          builder: (context, themeMode) => MaterialApp.router(
            locale: locale,
            builder: (context, child) {
              final data = MediaQuery.of(context);
              return MediaQuery(
                data: data.copyWith(textScaler: const TextScaler.linear(1)),
                child: child ?? const SizedBox.shrink(),
              );
            },
            debugShowCheckedModeBanner: false,
            routerDelegate: _appRouter.delegate(),
            routeInformationParser: _appRouter.defaultRouteParser(),
            localizationsDelegates: const [
              AppLocalizations.delegate,
              GlobalMaterialLocalizations.delegate,
              GlobalWidgetsLocalizations.delegate,
              GlobalCupertinoLocalizations.delegate,
            ],
            supportedLocales: AppLocalizations.supportedLocales,
            theme: themeLight,
            darkTheme: themeDark,
            themeMode: themeMode,
          ),
        ),
      );
}
