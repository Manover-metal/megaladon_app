// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Kazakh (`kk`).
class AppLocalizationsKk extends AppLocalizations {
  AppLocalizationsKk([String locale = 'kk']) : super(locale);

  @override
  String get advertStatusModerate => 'Тексеруде';

  @override
  String get advertStatusRejected => 'Қабылданбады';

  @override
  String get advertModerateTitle => 'Жарияланым тексеруде';

  @override
  String get advertModerateHint =>
      'Модерациядан кейін ол алаңда пайда болады. Әдетте бұл 24 сағатқа дейін алады.';

  @override
  String get advertRejectedTitle => 'Жарияланым қабылданбады';

  @override
  String advertRejectedReason(String reason) {
    return 'Себебі: $reason. Хабарландыруды түзетіп сақтаңыз — ол қайта тексеруге жіберіледі.';
  }

  @override
  String get advertRejectedHint =>
      'Хабарландыруды түзетіп сақтаңыз — ол қайта тексеруге жіберіледі.';

  @override
  String get pushNotificationsTitle => 'Push-хабарламалар';

  @override
  String get pushNotificationsOn => 'Хабарламалар қосулы';

  @override
  String get pushNotificationsOff => 'Хабарламалар өшірулі';

  @override
  String get pushNotificationsLoading => 'Жүктелуде…';

  @override
  String get pushNotificationsLoadError => 'Күйді жүктеу мүмкін болмады';

  @override
  String get retry => 'Қайталау';

  @override
  String get main_screen => 'Басты';

  @override
  String get element => 'Элемент';

  @override
  String get project => 'Жоба';

  @override
  String get product => 'Өнім';

  @override
  String get category => 'Санат (Категория)';

  @override
  String get create => 'Құру';

  @override
  String get update => 'Өзгерту';

  @override
  String get add_title => 'Қосу';

  @override
  String get create_title => 'Құру';

  @override
  String get name_field => 'Атауы';

  @override
  String get description_field => 'Сипаттама';

  @override
  String get type => 'Түрі (типі)';

  @override
  String get edit => 'Өзгерту';

  @override
  String get edit_profile => 'Профильді өзгерту';

  @override
  String get delete => 'Жою';

  @override
  String get copy => 'Көшіру';

  @override
  String get cut => 'Қою';

  @override
  String get orders => 'Тапсырыстар';

  @override
  String get theshops => 'Металл илемдеу';

  @override
  String get tabOrders => 'Тапсырыс';

  @override
  String get tabStores => 'Металл';

  @override
  String get tabAds => 'Хабарландырулар';

  @override
  String get tabProfile => 'Профиль';

  @override
  String get all => 'Барлығы';

  @override
  String get active => 'Белсенді';

  @override
  String get moderate => 'Тексеруде';

  @override
  String get completed => 'Орындалды';

  @override
  String get status => 'Мәртебе';

  @override
  String get in_rocessing => 'Өңделуде';

  @override
  String get in_work => 'Жұмыс істеуде';

  @override
  String get archive => 'Мұрағат';

  @override
  String get field_of_activity => 'Қызмет саласы';

  @override
  String get rating => 'Рейтинг';

  @override
  String get noRatings => 'Бағалар жоқ';

  @override
  String get comment_optional => 'Пікір (міндетті емес)';

  @override
  String get location => 'Қала';

  @override
  String get create_an_order => 'Тапсырысты құру';

  @override
  String get select_a_category => 'Санатты (категорияны) таңдау';

  @override
  String get job_title => 'Жұмыстың атауы';

  @override
  String get description_of_work => 'Жұмыстың сипаттамасы';

  @override
  String get choose_city => 'Қаланы таңдау';

  @override
  String get city_selection_title => 'Қала таңдау';

  @override
  String get company_type_selection_title => 'Түрін таңдау';

  @override
  String get search => 'Іздеу';

  @override
  String get desired_budget => 'Қажетті бюджет (міндетті емес)';

  @override
  String get execution_days_label => 'Орындау мерзімі (күнмен)';

  @override
  String get form_error_execution_days_empty =>
      'Орындау мерзімін күнмен көрсетіңіз';

  @override
  String get allowed_budget => 'Рұқсат етілген бюджет (міндетті емес)';

  @override
  String get attach_files => 'Файлдарды тіркеу:';

  @override
  String get add_file => 'Файлды қосу';

  @override
  String get create_order => 'Тапсырысты құру';

  @override
  String get cancel => 'Болдырмау';

  @override
  String get creating_an_ad => 'Хабарландыруды құру';

  @override
  String get headline => 'Хабарландыру тақырыбы';

  @override
  String get description_of_your_offer => ' Сіздің ұсынысыңыздың сипаттамасы';

  @override
  String get price => 'Бағасы';

  @override
  String get create_ad => 'Хабарландыруды құру';

  @override
  String get name => 'Аты';

  @override
  String get telephone => 'Телефоны';

  @override
  String get artist_data => 'Орындаушының деректері';

  @override
  String get organization => 'Ұйымның атауы';

  @override
  String get address => 'Мекен-жайы';

  @override
  String get services => 'Қызметтер';

  @override
  String get service => 'Услуга (Қызмет)';

  @override
  String get subscription => 'Жазылу';

  @override
  String get subscriptions => 'Жазылымдар';

  @override
  String get store_data => 'Дүкен деректері';

  @override
  String get description => 'Сипаттама';

  @override
  String get email => 'Email';

  @override
  String get website => 'Сайт';

  @override
  String get price_lists => 'Баға тізімдері (Прайс тізімдері)';

  @override
  String get authorization => 'Авторизация';

  @override
  String get your_phone_number => 'Сіздің телефоныңыз';

  @override
  String get your_password => 'Сіздің пароліңіз (Сіздің құпиясөзіңіз)';

  @override
  String get forgot_your_password => 'Құпия сөзді ұмыттыңыз ба?';

  @override
  String get sign_in => 'Кіру';

  @override
  String you_need_to_log_into_the_application(String suffix) {
    return 'Сізге қосымшаға авторизация жасау керек$suffix';
  }

  @override
  String get registration => 'Тіркелу';

  @override
  String get continueAction => 'Жалғастыру';

  @override
  String get for_this_request_ended => ' берілген сұраныс бойынша аяқталды';

  @override
  String get what_is_your_name => 'Сіздің есіміңіз кім';

  @override
  String get choose_password => 'Құпиясөзді таңдау';

  @override
  String get confirm_the_password => 'Құпия сөзді растаңыз';

  @override
  String get register => 'Тіркелі';

  @override
  String get registerAsExecutor => 'Орындаушы ретінде тіркелі';

  @override
  String get ad => 'Хабарландыру';

  @override
  String get no_attached_files => 'Тіркелген файлдар жоқ';

  @override
  String get attached_files => 'Тіркелген файлдар';

  @override
  String get price_up_to => 'Бағасы: дейін';

  @override
  String priceUpToAmount(String amount) {
    return 'Бағасы: дейін $amount ₸';
  }

  @override
  String priceAmount(String amount) {
    return '$amount ₸';
  }

  @override
  String get call => 'Қоңырау шалу';

  @override
  String get ask_a_question_in_the_chat => 'Чатта сұрақ қою';

  @override
  String get chat_companion_deleted => 'Пайдаланушы аккаунтын жойған';

  @override
  String get my_announcement => 'Менің хабарландыруларым';

  @override
  String get ads => 'Хабарландырулар';

  @override
  String get marketplace => 'Сауда алаңы';

  @override
  String get artist_registration => 'Орындаушыны тіркеу';

  @override
  String get bIN => 'БСН/ИИН';

  @override
  String get full_address => 'Полный адрес';

  @override
  String get by_clicking_on_the_Continue_button_you_accept =>
      'Жалғастыра отырып, сіз қабылдайсыз ';

  @override
  String get user_Agreement_Terms => 'Пайдаланушы келісімінің шарттары';

  @override
  String get privacy_policy => 'Құпиялылық саясаты';

  @override
  String get user_agreement => 'Пайдаланушы келісімі';

  @override
  String get shop_registration => 'Дүкенді тіркеу';

  @override
  String get names => 'Атаулары';

  @override
  String get type_of_business => 'Бизнес түрі';

  @override
  String get city => 'Қала';

  @override
  String get password_recovery => 'Құпия сөзді қалпына келтіру';

  @override
  String get send_password => 'Құпия сөзді жіберу';

  @override
  String get change_password => 'Құпия сөзді өзгерту';

  @override
  String get enter_6digit_code_from_SMS => 'SMS-тен 6 таңбалы кодты енгізіңіз';

  @override
  String get confirm => 'Растау';

  @override
  String get send_code_again => 'Кодты қайта жіберіңіз';

  @override
  String get code_sent_again => 'Код қайта жіберілді';

  @override
  String get send_the_code => 'Кодты жіберу';

  @override
  String get reset_password => 'Құпия сөзді ауыстыру';

  @override
  String get chat => 'Чат';

  @override
  String get noMessagesInChat => 'Бұл чатта әлі хабарлама жоқ';

  @override
  String get chats => 'Чаттар';

  @override
  String get executor => 'Орындаушы: ';

  @override
  String get additional_Phone => 'Қосымша телефон';

  @override
  String get edit_ad => 'Хабарландыруды өзгерту';

  @override
  String get editService => 'Қызметті өзгерту';

  @override
  String get response_to_order => '№ тапсырысына жауап';

  @override
  String responseToOrderId(String id) {
    return '№$id тапсырысына жауап';
  }

  @override
  String get responseSent => 'Жауап жіберілді';

  @override
  String get actual_until => 'Дейін өзекті';

  @override
  String get time_to_work => ' Жұмыс істеуіне берілген уақыт';

  @override
  String get respond => 'Жауап беру';

  @override
  String get header => 'Тақырыбы';

  @override
  String get change_order => 'Тапсырысты өзгерту';

  @override
  String get artists_suggestion => 'Орындаушының';

  @override
  String get price2 => 'Бағасы: ';

  @override
  String get terms => 'Мерзімі: ';

  @override
  String get createChat => 'Чат жасау';

  @override
  String get location2 => 'Қала: ';

  @override
  String get description2 => 'Сипаттамасы: ';

  @override
  String get executorSuggestedPrice => 'Орындаушы ұсынған баға: ';

  @override
  String get executionDate => 'Орындау күні: ';

  @override
  String cityName(String name) {
    return 'қ. $name';
  }

  @override
  String get set_as_executor => 'Тағайындау';

  @override
  String get order => '№ тапсырыс';

  @override
  String orderWithId(String id) {
    return '№$id тапсырыс';
  }

  @override
  String get desired_budget_up_to => ' Қажетті бюджет: дейін ';

  @override
  String desiredBudgetUpToAmount(String amount) {
    return 'Қажетті бюджет: дейін $amount ₸';
  }

  @override
  String executionDaysValue(String days) {
    return 'Орындау мерзімі: $days күн';
  }

  @override
  String get valid_to => 'Рұқсат етілген: дейін';

  @override
  String validToAmount(String amount) {
    return 'Рұқсат етілген: дейін $amount ₸';
  }

  @override
  String get offer_services => 'Қызметтерді ұсыну';

  @override
  String get respond_requires_auth_and_executor =>
      'Жауап беру үшін кіріңіз немесе тіркеліңіз және орындаушы болыңыз';

  @override
  String get respond_requires_executor =>
      'Жауап беру үшін орындаушы болуыңыз керек';

  @override
  String get respond_requires_subscription =>
      'Жауап беру және тапсырыс берушімен чат орындаушы жазылымы бойынша қолжетімді';

  @override
  String get contact_requires_subscription =>
      'Қоңырау шалу және чат орындаушы жазылымы бойынша қолжетімді';

  @override
  String get discuss_in_chat => 'Чатта талқылау';

  @override
  String get offers => 'Ұсыныстар: ';

  @override
  String offersCount(String count) {
    return 'Ұсыныстар ($count жаңа)';
  }

  @override
  String offersWithCount(String count) {
    return 'Ұсыныстар: $count';
  }

  @override
  String get discuss_in_chat2 => 'Чатта талқылау (5 жаңа)';

  @override
  String get to_finish_work => 'Жұмысты аяқтау';

  @override
  String get my_orders => 'Менің тапсырыстарым';

  @override
  String get as_a_user => 'Пайдаланушы ретінде';

  @override
  String get as_a_executor => 'Орындаушы ретінде';

  @override
  String get asAStore => 'Дүкен ретінде';

  @override
  String get feedback_on_order => 'Тапсырыс бойынша пікір';

  @override
  String feedbackOnOrderId(String id) {
    return '№$id тапсырыс бойынша пікір';
  }

  @override
  String get leave_feedback => 'Пікір қалдыру';

  @override
  String get back => 'Кері';

  @override
  String get password_changed_successfully => 'Құпия сөз сәтті өзгертілді';

  @override
  String get phone_number_changed_successfully =>
      'Телефон нөмірі сәтті өзгертілді';

  @override
  String get change_phone_number => 'Телефон нөмірін өзгерту';

  @override
  String get old_phone => 'Ескі телефон';

  @override
  String get code => 'Код';

  @override
  String get new_phone => 'Жаңа телефон';

  @override
  String get submit_Code => 'Кодты жіберу';

  @override
  String get rate => 'Бағалау';

  @override
  String get send => 'Жіберу';

  @override
  String get storeRated => 'Сіз дүкенді бағаладыңыз';

  @override
  String get profile => 'Профиль';

  @override
  String get add_price => 'Бағасын (прайсты) қосу';

  @override
  String get settings => 'Баптаулар';

  @override
  String get language => 'Тіл';

  @override
  String get theme => 'Тема';

  @override
  String get theme_dark => 'Қараңғы';

  @override
  String get theme_light => 'Жарық';

  @override
  String get theme_system => 'Жүйелік';

  @override
  String get about_the_application => 'Қосымша туралы';

  @override
  String get delete_account => 'Аккаунтты жою';

  @override
  String get delete_account_warning =>
      'Әрекет қайтарылмайды. Аккаунт жойылады және сіз жүйеден шығасыз. Растау үшін құпия сөзді енгізіңіз.';

  @override
  String get account_deleted_successfully => 'Аккаунт жойылды';

  @override
  String get introOrders =>
      'Орындаушылардан ең жақсы ұсынысты іздеу үшін платформада орналастырылған тапсырыстар тізімі.';

  @override
  String get introStores => 'Дайын өнімдерді сататын компаниялар тізімі.';

  @override
  String get introAds =>
      'Тауарларды сату немесе машина жасау қызметтерін ұсыну туралы хабарландырулар тізімі.';

  @override
  String get introProfile => 'Пайдаланушы профилі.';

  @override
  String get change_artist_details => 'Орындаушының деректерін өзгерту';

  @override
  String get rating2 => 'Рейтинг: ';

  @override
  String get filter => 'Сүзгі (Фильтр)';

  @override
  String get price_from => 'Бағасы от: ';

  @override
  String get price_to => 'Дейін: ';

  @override
  String get from => 'Бастап';

  @override
  String get to => 'Дейін';

  @override
  String get last_period => ' Соңғы кезеңде';

  @override
  String get apply => 'Қолдану';

  @override
  String get order2 => 'Тапсырыс';

  @override
  String get to_create_an_ad_or_order =>
      ', хабарландыру  немесе тапсырыс  құру үшін';

  @override
  String get more_details => 'Толығырақ';

  @override
  String get exit => 'Шығу';

  @override
  String get change_executor => 'Орындаушыны өзгерту';

  @override
  String get change_store => 'Дүкенді өзгерту';

  @override
  String get add_contact => 'Контактіні қосу';

  @override
  String get add_image => 'Сурет қосу';

  @override
  String get add_service => 'Қызмет санатын қосыңыз';

  @override
  String get add_order_category => 'Тапсырыс санатын қосу';

  @override
  String get select => 'таңдау';

  @override
  String get contact_name => 'Контакт атауы';

  @override
  String placed_projects(int count) {
    return 'Қойылған жобалар: $count';
  }

  @override
  String get customer2 => 'Тапсырыс беруші: ';

  @override
  String get no_description => 'Сипаттамасы жоқ';

  @override
  String get customer => 'Тапсырыс беруші';

  @override
  String get select_category => 'категорияны таңдау';

  @override
  String get select_city => 'Қаланы таңдау';

  @override
  String get add_at_least_one_contact => 'Кем дегенде бір контактіні қосыңыз';

  @override
  String get contacts_are_not_fully_filled_out =>
      'Контактілер толығымен толтырылмаған';

  @override
  String get add_at_least_one_service => 'Кем дегенде бір қызметті қосыңыз';

  @override
  String get category_is_not_filled_out => 'Категория толтырылмаған';

  @override
  String get type_is_not_specified => 'Түрі көрсетілмеген';

  @override
  String get bIN_is_not_filled => 'БСН/ИИН толтырылмаған';

  @override
  String get bIN_is_not_fully_filled => 'БСН/ИИН толық толтырылмаған';

  @override
  String get bIN_maximum_12_digits => 'БСН/ИИН максимум 12 сан';

  @override
  String get work_time_is_not_filled => 'Жұмысқа берілген уақыт толтырылмаған';

  @override
  String get description_exceeds_1000_characters =>
      'Сипаттама 1000 таңбадан асып кетті';

  @override
  String get not_an_email => 'Email болып табылмайды';

  @override
  String get email_is_empty => 'Email бос (толтырылмаған)';

  @override
  String get response_relevance_is_not_filled =>
      'Жауаптың өзектілігі толтырылмаған';

  @override
  String get name_is_empty => 'Аты бос';

  @override
  String get passwords_do_not_match => 'Құпия сөздер сәйкес келмейді';

  @override
  String get password_must_be_at_least_8_characters =>
      'Пароль ең аз дегенде 8 таңбадан тұруы керек';

  @override
  String get password_is_empty => 'Құпия сөз бос';

  @override
  String get phone_number_is_empty => 'Телефон бос';

  @override
  String get code_is_empty => 'Код бос';

  @override
  String get code_is_6_characters => '6 таңбадан тұратын код';

  @override
  String get fill_in_the_price => 'Бағасын толтырыңыз';

  @override
  String get header_is_empty => 'Тақырыбы бос';

  @override
  String get days_3 => '3 күн';

  @override
  String get week => 'апта';

  @override
  String get month => 'ай';

  @override
  String get by_creation => 'Құру бойынша';

  @override
  String get by_date => 'Күні бойынша';

  @override
  String get by_status => 'Мәртебесі (статусы) бойынша';

  @override
  String get by_category => 'Категория бойынша';

  @override
  String get mobile_phone => 'Ұялы телефон';

  @override
  String get home_phone => 'Үй телефоны';

  @override
  String get additional_data => 'Қосымша деректер';

  @override
  String get unknown_error => 'Белгісіз қате';

  @override
  String get network_error =>
      'Сервермен байланыс жоқ. Интернетті тексеріп, қайталаңыз';

  @override
  String get the_number_of_orders => 'Тапсырыстар саны';

  @override
  String get city2 => 'қала: ';

  @override
  String get bIN2 => 'БСН/ИИН: ';

  @override
  String get no_price_list => 'Баға (прайс)тізімі жоқ';

  @override
  String get price_list => 'Баға (прайс) тізімі';

  @override
  String get write => 'Жазу';

  @override
  String get sort => 'Cұрыптау';

  @override
  String get contact => 'Контакт';

  @override
  String get contacts => 'Байланыстар';

  @override
  String get failed_to_open_contact => 'Байланысты ашу мүмкін болмады';

  @override
  String get artist2 => 'Орындаушы: ';

  @override
  String get address2 => 'Мекен-жайы: ';

  @override
  String get en => 'Ағылшын';

  @override
  String get ru => 'Орыс';

  @override
  String get kk => 'Қазақ';

  @override
  String get creating_an_service => 'Қызметті құру';

  @override
  String get create_service => 'Қызметті құру';

  @override
  String get service_category => 'Қызмет санаты';

  @override
  String get order_category => 'Тапсырыс санаты';

  @override
  String get period => 'Кезең';

  @override
  String months_count(num count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString ай',
      one: '$countString ай',
    );
    return '$_temp0';
  }

  @override
  String get activate_for_free => 'Тегін белсендіру';

  @override
  String get buy => 'Сатып алу';

  @override
  String get subscriptionRequested =>
      'Жазылымға өтінім жасалды. Төлем расталғаннан кейін жазылым қосылады.';

  @override
  String subscribed_for_months(num count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString айға жазылдыңыз',
      one: '$countString айға жазылдыңыз',
    );
    return '$_temp0';
  }

  @override
  String tenge_price(String amount) {
    return '$amount ₸';
  }

  @override
  String get last_3_days => 'Соңғы 3 күн';

  @override
  String get last_week => 'Соңғы апта';

  @override
  String get last_month => 'Соңғы ай';

  @override
  String get all_time => 'Барлық уақыт';

  @override
  String get form_error_bin_empty => 'БСН/ЖСН толтырылмаған';

  @override
  String get form_error_bin_min => 'БСН/ЖСН толық толтырылмаған';

  @override
  String get form_error_bin_max => 'БСН/ЖСН ең көбі 12 сан';

  @override
  String get form_error_date_offer_empty => 'Жұмыс уақыты толтырылмаған';

  @override
  String get form_error_description_empty => 'Сипаттама толтырылмаған';

  @override
  String get form_error_description_limit => 'Сипаттама 1000 таңбадан асады';

  @override
  String get form_error_email_empty => 'Email толтырылмаған';

  @override
  String get form_error_email_invalid => 'Жарамсыз email';

  @override
  String get form_error_expired_at_empty =>
      'Өтінімнің өзектілігі толтырылмаған';

  @override
  String get form_error_name_empty => 'Аты толтырылмаған';

  @override
  String get form_error_password_empty => 'Құпия сөз толтырылмаған';

  @override
  String get form_error_password_min => 'Құпия сөз кемінде 8 таңба болуы тиіс';

  @override
  String get form_error_password_confirmation_not_match =>
      'Құпия сөздер сәйкес келмейді';

  @override
  String get form_error_phone_empty => 'Телефон нөмірі толтырылмаған';

  @override
  String get form_error_phone_invalid => 'Телефон нөмірі толық емес';

  @override
  String get form_error_pincode_empty => 'Код толтырылмаған';

  @override
  String get form_error_pincode_min => 'Код 6 таңба болуы тиіс';

  @override
  String get form_error_price_empty => 'Бағаны толтырыңыз';

  @override
  String get form_error_title_empty => 'Тақырып толтырылмаған';

  @override
  String get form_error_city_empty => 'Қаланы таңдаңыз';

  @override
  String get form_error_company_type_empty => 'Түрін таңдаңыз';

  @override
  String get form_error_advert_category_empty => 'Санатты таңдаңыз';

  @override
  String get form_error_order_category_empty => 'Санатты таңдаңыз';

  @override
  String get form_error_services_empty => 'Кем дегенде бір қызмет қосыңыз';

  @override
  String get my_reviews => 'Менің пікірлерім';

  @override
  String get no_reviews_yet => 'Әзірге пікірлер жоқ';

  @override
  String get reviews => 'Пікірлер';

  @override
  String get store_reviews => 'Дүкен пікірлері';

  @override
  String get chat_unknown_companion => 'Белгісіз әңгімелесуші';

  @override
  String get chatDelete => 'Чатты жою';

  @override
  String get chatDeleteTitle => 'Чатты жою керек пе?';

  @override
  String get chatDeleteBody =>
      'Хат алмасу тек сізде жойылады. Әңгімелесуші қайта жазса, чат жаңа хабарламалармен қайта пайда болады.';

  @override
  String get orderCompleteTitle => 'Жұмысты аяқтау керек пе?';

  @override
  String get orderCompleteBody =>
      'Тапсырыс «Орындалды» болады. Қайтару мүмкін емес.';

  @override
  String get chatDeleted => 'Чат жойылды';

  @override
  String get file_open_error => 'Файлды ашу мүмкін болмады';

  @override
  String get file => 'Файл';

  @override
  String get photo => 'Фото';

  @override
  String get camera => 'Камера';

  @override
  String get userProfileTitle => 'Профиль';

  @override
  String get userProfileNotFound => 'Пайдаланушы табылмады';

  @override
  String get userProfileTabAdverts => 'Хабарландырулар';

  @override
  String get userProfileTabServices => 'Қызметтер';

  @override
  String get userProfileTabOrders => 'Тапсырыстар';

  @override
  String get userProfileEmpty => 'Әзірге бос';

  @override
  String get userProfileRetry => 'Қайталау';

  @override
  String get userProfileLoadError => 'Жүктеу сәтсіз аяқталды';

  @override
  String userProfileCompletedOrders(int count) {
    return 'Орындалған тапсырыстар: $count';
  }

  @override
  String userProfileMemberSince(String date) {
    return 'Бізбен бірге $date бастап';
  }

  @override
  String chatOrderGreeting(String order) {
    return 'Сәлеметсіз бе, мен «$order» тапсырысы бойынша хабарласып тұрмын';
  }

  @override
  String subscriptionActiveUntil(String date) {
    return 'Жазылым $date дейін белсенді';
  }

  @override
  String get subscriptionActiveHint =>
      'Тапсырыстарға жауап беру, қоңыраулар, чат және қызмет туралы хабарландырулар қолжетімді.';

  @override
  String get subscriptionInactive => 'Жазылым белсенді емес';

  @override
  String get subscriptionInactiveHint =>
      'Төменнен мерзімді таңдаңыз. Жазылым төлем расталғаннан кейін қосылады.';

  @override
  String get subscriptionExecutorBenefitsTitle =>
      'Орындаушы жазылымы не береді';

  @override
  String get subscriptionStoreBenefitsTitle => 'Дүкен жазылымы не береді';

  @override
  String get subscriptionExecutorBenefit1Title => 'Тапсырысқа жауап беру';

  @override
  String get subscriptionExecutorBenefit1Text =>
      'Тапсырыс картасындағы «Қызметтерді ұсыну» түймесі тек белсенді жазылыммен жұмыс істейді.';

  @override
  String get subscriptionExecutorBenefit2Title => 'Қоңырау және чат';

  @override
  String get subscriptionExecutorBenefit2Text =>
      'Тапсырыс берушіге, хабарландыру авторына және пайдаланушы профилінде қоңырау шалу және жазысу.';

  @override
  String get subscriptionExecutorBenefit3Title =>
      'Қызмет туралы хабарландырулар';

  @override
  String get subscriptionExecutorBenefit3Text =>
      '«Қызмет» түріндегі хабарландыруларды жасау және өңдеу.';

  @override
  String get subscriptionStoreBenefit1Title => 'Дүкен каталогта';

  @override
  String get subscriptionStoreBenefit1Text =>
      'Белсенді жазылымсыз дүкен металл прокаты бөлімінде көрсетілмейді.';

  @override
  String get subscriptionStoreBenefit2Title => 'Қызмет туралы хабарландырулар';

  @override
  String get subscriptionStoreBenefit2Text =>
      '«Қызмет» түріндегі хабарландыруларды жасау және өңдеу.';

  @override
  String get subscriptionChoosePeriod => 'Мерзімді таңдаңыз';

  @override
  String subscriptionPerMonth(String amount) {
    return '≈ айына $amount ₸';
  }

  @override
  String subscriptionBadgeBest(String percent) {
    return 'Айына −$percent%';
  }

  @override
  String get subscriptionBadgeFree => 'Тегін';

  @override
  String get subscriptionFootnote =>
      'Жазылым кезең аяқталғанға дейін кемінде 24 сағат бұрын баптауларда тоқтатпайынша автоматты түрде ұзартылады. Менеджер арқылы төлем қолмен ұзартылады.';

  @override
  String get subscriptionFootnoteIos =>
      'App Store арқылы жазылым кезең аяқталғанға дейін кемінде 24 сағат бұрын баптауларда тоқтатпайынша автоматты түрде ұзартылады. Менеджер арқылы төлем қолмен ұзартылады.';

  @override
  String get subscriptionFootnoteAndroid =>
      'Жазылым кезең аяқталғанға дейін кемінде 24 сағат бұрын дүкен баптауларында тоқтатпайынша автоматты түрде ұзартылады. Менеджер арқылы төлем қолмен ұзартылады.';

  @override
  String get paymentMethodAppStore => 'App Store';

  @override
  String get paymentMethodGooglePlay => 'Google';

  @override
  String paymentPayIn(String store) {
    return '$store арқылы төлеу';
  }

  @override
  String get paymentOr => 'немесе';

  @override
  String paymentManagerRequest(String price) {
    return 'Менеджерге өтінім қалдыру · $price';
  }

  @override
  String get paymentCancelHintIos =>
      'iPhone баптаулары → Apple ID → Жазылымдар бөлімінде тоқтатуға болады.';

  @override
  String get paymentCancelHintAndroid =>
      'Тіркелгі баптаулары → Төлемдер және жазылымдар бөлімінде тоқтатуға болады.';

  @override
  String get subscriptionPaymentProcessing =>
      'Төлем өңделуде. Жазылым бір минут ішінде қосылады.';

  @override
  String get subscriptionPurchaseFailed =>
      'Жазылымды рәсімдеу мүмкін болмады. Қайталап көріңіз.';

  @override
  String get subscriptionStoreUnavailable =>
      'Дүкен қазір жазылымдарды бермейді. Сатып алу уақытша қолжетімсіз.';

  @override
  String get subscriptionRestore => 'Сатып алуларды қалпына келтіру';

  @override
  String get subscriptionTerms => 'Жазылым шарттары';

  @override
  String get subscriptionPlansEmpty => 'Тарифтер әзірге қолжетімді емес';

  @override
  String get subscriptionNoFaces =>
      'Жазылымдар орындаушылар мен дүкендерге қолжетімді. Тариф таңдау үшін орындаушы немесе дүкен профилін толтырыңыз.';

  @override
  String cardDays(String days) {
    return '$days күн';
  }

  @override
  String get deadlineLabel => 'Мерзімі';

  @override
  String get offersLabel => 'Ұсыныстар';

  @override
  String priceFromAmount(String amount) {
    return '$amount ₸ бастап';
  }

  @override
  String get sellerLabel => 'Сатушы';

  @override
  String get executorLabel => 'Орындаушы';

  @override
  String get photosLabel => 'Фотосуреттер';

  @override
  String get publishedLabel => 'Жарияланды';

  @override
  String get settingsGroupAppearance => 'Безендіру';

  @override
  String get settingsGroupNotifications => 'Хабарламалар';

  @override
  String get settingsGroupApp => 'Қосымша';

  @override
  String get linkOpenError => 'Сілтемені ашу мүмкін болмады';

  @override
  String get storeLabel => 'Дүкен';

  @override
  String get addressLabel => 'Мекенжай';

  @override
  String get binLabel => 'БСН/ЖСН';

  @override
  String get typeLabel => 'Түрі';

  @override
  String get pricesLabel => 'Прайс-парақтар';

  @override
  String get chipPrice => 'Прайс';

  @override
  String get chipPhone => 'Телефон';

  @override
  String get no_contacts_yet => 'Байланыстар көрсетілмеген';

  @override
  String get metricOrders => 'тапсырыс';

  @override
  String get metricRating => 'рейтинг';

  @override
  String get metricServices => 'қызметтер';

  @override
  String get requisitesLabel => 'Деректемелер';

  @override
  String get writeMessage => 'Жазу';

  @override
  String get offersTitle => 'Ұсыныстар';

  @override
  String get noOffersYet => 'Әзірге ешкім жауап берген жоқ';

  @override
  String get offerExpired => 'Мерзімі өтті';

  @override
  String get commentLabel => 'Пікір';

  @override
  String get conditionsLabel => 'Шарттар';

  @override
  String get executionDateLabel => 'Орындау күні';

  @override
  String get accountTab => 'Аккаунт';

  @override
  String get securityLabel => 'Қауіпсіздік';

  @override
  String get changePhotoLabel => 'Фотоны өзгерту';

  @override
  String subscriptionUntil(String date) {
    return 'Жазылым $date дейін';
  }

  @override
  String get subscriptionNone => 'Жазылым жоқ';

  @override
  String showAllCount(String count) {
    return 'Барлығын көрсету: $count';
  }

  @override
  String reviewsCount(String count) {
    return '$count пікір';
  }

  @override
  String get login_subtitle => 'Телефон нөмірі мен құпия сөз';

  @override
  String get create_account => 'Аккаунт жасау';

  @override
  String get register_user_subtitle =>
      'Бірнеше өріс — және тапсырыс бере аласыз';

  @override
  String get sms_code_title => 'SMS коды';

  @override
  String code_sent_to(String phone) {
    return '$phone нөміріне жіберілді';
  }

  @override
  String get change_number => 'Нөмірді өзгерту';

  @override
  String resend_code_in(String time) {
    return 'Кодты $time кейін қайта жіберу';
  }

  @override
  String get store_registration_subtitle =>
      'Дүкен қалаңыздағы сатып алушылардың іздеуінде көрінеді';

  @override
  String get executor_registration_subtitle =>
      'Тапсырыс берушілер сізді қызметтер мен қала бойынша табады';

  @override
  String get map_point => 'Картадағы нүкте';

  @override
  String get store_location_hint =>
      'Сатып алушылар жақын маңдағы қоймаларды іздейді. Координаттарды форманы жібергенде бір рет анықтаймыз.';

  @override
  String get change_store_subtitle =>
      'Өзгерістерді сатып алушылар іздеуде және дүкен бетінде бірден көреді';

  @override
  String get save_changes => 'Сақтау';

  @override
  String get change_executor_subtitle =>
      'Тапсырыс берушілер өзгерістерді орындаушыларды іздеуде және сіздің ұсыныстарыңызда көреді';

  @override
  String get change_phone_subtitle =>
      'Жаңа нөмірге код жібереміз. Растау үшін қазіргі құпия сөзді енгізіңіз';

  @override
  String get change_password_subtitle =>
      'Қазіргі құпия сөзді енгізіп, жаңасын ойлап табыңыз';

  @override
  String get offerPriceTypeLabel => 'Баға көрсетілген';

  @override
  String get offerPriceTotal => 'бүкіл жұмысқа';

  @override
  String get offerPricePerUnit => 'дана үшін';

  @override
  String get offer_create_title => 'Сіздің ұсынысыңыз';

  @override
  String get offer_create_subtitle =>
      'Тапсырыс беруші бағаны, мерзімді және пікірді көріп, сізді орындаушы ретінде таңдай алады';

  @override
  String get pushBannerTitle => 'Хабарландырулар өшірулі';

  @override
  String get pushBannerText =>
      'Ұсыныстарды, хабарламаларды және тапсырыс мәртебесінің өзгерісін өткізіп алмау үшін оларды қосыңыз';

  @override
  String get pushBannerSystemText =>
      'Хабарландыруларға телефон баптауларында тыйым салынған. Ұсыныстарды, хабарламаларды және тапсырыс мәртебесінің өзгерісін өткізіп алмау үшін оларға рұқсат беріңіз';

  @override
  String get pushBannerEnable => 'Қосу';

  @override
  String get pushBannerAllow => 'Рұқсат беру';

  @override
  String get pushBannerOpenSettings => 'Баптауларды ашу';

  @override
  String get viewMyOffer => 'Ұсыныс';

  @override
  String get alreadyResponded => 'Сіз бұл тапсырысқа ұсыныс жібердіңіз';

  @override
  String get executor_location_hint =>
      'Тапсырыс берушілер жақын маңдағы орындаушыларды іздейді. Координаттарды форманы жібергенде бір рет анықтаймыз.';

  @override
  String get form_error_contacts_empty => 'Кемінде бір байланыс қосыңыз';

  @override
  String get form_error_contacts_incomplete =>
      'Байланыстар толық толтырылмаған';

  @override
  String get fileDownloadFailed => 'Файлды жүктеу мүмкін болмады';

  @override
  String metricOrdersCount(String count) {
    return '$count тапсырыс';
  }

  @override
  String metricOrdersCountDot(String count) {
    return '· $count тапсырыс';
  }

  @override
  String dotSeparated(String left, String right) {
    return '$left · $right';
  }

  @override
  String plusCount(String count) {
    return '+$count';
  }

  @override
  String get aboutOrdersText =>
      'Платформада орналастырылған тапсырыстар. Картаны ашып, орындаушылардың бағасы мен мерзімі көрсетілген ұсыныстарын салыстырыңыз да, ең жақсысын таңдаңыз.';

  @override
  String get aboutStoresText =>
      'Дайын өнім сататын компаниялар: прайс-парақтар, мекенжайлар, байланыстар және рейтинг.';

  @override
  String get aboutAdsText =>
      'Сауда алаңы: тауар сату және машина жасау қызметтері туралы хабарландырулар.';

  @override
  String get aboutProfileText =>
      'Сіздің деректеріңіз, тапсырыс беруші, орындаушы және дүкен рөлдері және тапсырыстар тарихы.';

  @override
  String get aboutCreateTitle => '«+» түймесі';

  @override
  String get aboutCreateText =>
      'Жаңасын жасайды: орындаушыларды іздеуге арналған тапсырыс, қызмет санаты немесе хабарландыру.';

  @override
  String get settingsGroupSupport => 'Қолдау';

  @override
  String get supportTitle => 'Мәселе туралы хабарлау';

  @override
  String get supportIntro =>
      'Не болғанын сипаттаңыз. Хабарлама қолдау қызметіне жіберіледі, жауап осы қолданбада келеді.';

  @override
  String get supportDescriptionHint => 'Не істеп жатқан едіңіз және не болды?';

  @override
  String get supportAttach => 'Скриншоттар (3-ке дейін)';

  @override
  String get supportSubmit => 'Жіберу';

  @override
  String get supportSentTitle => 'Рақмет, алдық';

  @override
  String get supportSentBody =>
      'Қолдау қызметі хабарламаңызды оқып, қолданбада жауап береді. Сізге push-хабарлама келеді.';

  @override
  String get supportSentDone => 'Дайын';

  @override
  String get supportTicketsTitle => 'Менің өтініштерім';

  @override
  String get supportTicketsEmpty => 'Өтініштер әлі жоқ';

  @override
  String get supportReplyLabel => 'Қолдау қызметінің жауабы';

  @override
  String get supportStatusOpen => 'Ашық';

  @override
  String get supportStatusAnswered => 'Жауап берілді';

  @override
  String get supportStatusClosed => 'Жабық';

  @override
  String get safetyReport => 'Шағымдану';

  @override
  String get safetyReportHint => 'Модераторлар шағымды 24 сағат ішінде қарайды';

  @override
  String get safetyBlock => 'Бұғаттау';

  @override
  String get safetyBlockHint =>
      'Бір-біріңізге жаза және жауап бере алмайсыздар';

  @override
  String get safetyReportTitle => 'Не болды?';

  @override
  String get safetyReasonSpam => 'Спам немесе жарнама';

  @override
  String get safetyReasonAbuse => 'Қорлау, қорқыту немесе қудалау';

  @override
  String get safetyReasonInappropriate => 'Жол берілмейтін контент';

  @override
  String get safetyReasonFake => 'Жалған профиль немесе алаяқтық';

  @override
  String get safetyReasonOther => 'Басқа';

  @override
  String get safetyReasonRequired => 'Себебін таңдаңыз';

  @override
  String get safetyCommentHint => 'Не болды — қаласаңыз';

  @override
  String get safetyReportSubmit => 'Шағым жіберу';

  @override
  String get safetyReportSent =>
      'Шағым жіберілді. Оны 24 сағат ішінде қараймыз';

  @override
  String get safetyBlockTitle => 'Пайдаланушыны бұғаттау керек пе?';

  @override
  String get safetyBlockBody =>
      'Бір-біріңізге жаза және тапсырыстарға жауап бере алмайсыздар. Бұғаттан баптаулардан шығаруға болады.';

  @override
  String get safetyBlockDone => 'Пайдаланушы бұғатталды';

  @override
  String get safetyUnblockDone => 'Пайдаланушы бұғаттан шығарылды';

  @override
  String get safetyBlockedTitle => 'Бұғатталғандар';

  @override
  String get safetyBlockedEmpty => 'Сіз ешкімді бұғаттамағансыз';

  @override
  String get safetyUnblock => 'Бұғаттан шығару';

  @override
  String get safetyBlockedContactHint => 'Сіз бұл пайдаланушыны бұғаттадыңыз';

  @override
  String supportMinLength(int count) {
    return 'Кемінде $count таңба';
  }

  @override
  String get filter_with_photo => 'Тек суреті барлар';

  @override
  String get filter_without_offers => 'Ұсыныссыз';

  @override
  String get filter_budget => 'Бюджет';

  @override
  String get filter_max_days => 'Орындау мерзімі, күнге дейін';

  @override
  String get filter_rating_min => 'Рейтинг, бастап';

  @override
  String get filter_store_name => 'Дүкен атауы';

  @override
  String get filter_search_hint => 'Атауы немесе сипаттамасы';

  @override
  String get filter_reset => 'Тазарту';

  @override
  String get sort_direction => 'Реті';

  @override
  String get sort_desc => 'Кему бойынша';

  @override
  String get sort_asc => 'Өсу бойынша';

  @override
  String get sort_newest => 'Алдымен жаңалары';

  @override
  String get sort_oldest => 'Алдымен ескілері';

  @override
  String get sort_cheap => 'Алдымен арзандары';

  @override
  String get sort_expensive => 'Алдымен қымбаттары';

  @override
  String get sort_by_rating => 'Рейтинг бойынша';

  @override
  String get sort_by_name => 'Атауы бойынша';

  @override
  String get by_price => 'Бюджет бойынша';

  @override
  String get by_deadline => 'Мерзім бойынша';

  @override
  String category_all_in(String name) {
    return '«$name» ішіндегінің барлығы';
  }

  @override
  String get category_nothing_found => 'Ештеңе табылмады';

  @override
  String get choose_services => 'Қызметтерді таңдау';

  @override
  String select_count(int count) {
    return 'Таңдау ($count)';
  }

  @override
  String subscriptionTrialBadge(String period) {
    return '$period тегін';
  }

  @override
  String subscriptionTrialTerms(String period, String price) {
    return 'Алғашқы $period тегін, содан кейін $price. Сынақ кезеңі аяқталғанша жазылымнан бас тартпасаңыз ғана төлем алынады.';
  }

  @override
  String get subscriptionTryFree => 'Тегін байқап көру';

  @override
  String subscriptionThen(String price) {
    return 'содан кейін $price';
  }

  @override
  String get serviceCategories => 'Қызмет санаттары';

  @override
  String get form_error_categories_empty => 'Кем дегенде бір санат таңдаңыз';

  @override
  String get phoneLabel => 'Телефон';

  @override
  String get phoneSignInHint => 'Нөмірді көру үшін кіріңіз';

  @override
  String get phoneSubscriptionHint => 'Нөмір орындаушы жазылымымен ашылады';

  @override
  String get blockedByMeHint => 'Сіз бұл пайдаланушыны бұғаттадыңыз';

  @override
  String get blockedMeHint => 'Пайдаланушы сізбен байланысты шектеді';

  @override
  String get priceTenge => 'Бағасы, ₸';

  @override
  String app_version(String version) {
    return 'Нұсқа $version';
  }

  @override
  String get deleteListingTitle => 'Жарияланымды жою керек пе?';

  @override
  String get deleteListingBody =>
      'Ол мұрағатқа ауысады, әрекетті болдырмау мүмкін емес.';

  @override
  String get server_error => 'Сервер қатесі. Кейінірек қайталаңыз';

  @override
  String get session_expired => 'Сессия аяқталды, қайта кіріңіз';

  @override
  String get unsavedTitle => 'Сақтамай шығу керек пе?';

  @override
  String get unsavedBody => 'Енгізілген деректер жойылады.';

  @override
  String get unsavedLeave => 'Шығу';

  @override
  String get listEmpty => 'Әзірге мұнда бос';

  @override
  String get myOrdersEmpty =>
      'Сізде әлі тапсырыс жоқ. Біріншісін жасау үшін төмендегі «+» батырмасын басыңыз.';

  @override
  String get respondedEmpty =>
      'Сіз әлі тапсырыстарға жауап бермедіңіз. Қолайлысын «Тапсырыстар» бөлімінен табыңыз.';

  @override
  String get tapToRetry => 'Жіберілмеді, қайталау үшін басыңыз';

  @override
  String get storeAdverts => 'Дүкен хабарландырулары';

  @override
  String get recoveryPhoneSubtitle =>
      'Аккаунт тіркелген нөмірді енгізіңіз — коды бар SMS жібереміз.';

  @override
  String recoveryCodeSubtitle(String phone) {
    return 'Код $phone нөміріне жіберілді. Оны енгізіп, жаңа құпиясөз ойлап табыңыз.';
  }
}
