// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Russian (`ru`).
class AppLocalizationsRu extends AppLocalizations {
  AppLocalizationsRu([String locale = 'ru']) : super(locale);

  @override
  String get advertStatusModerate => 'На проверке';

  @override
  String get advertStatusRejected => 'Отклонено';

  @override
  String get advertModerateTitle => 'Публикация на проверке';

  @override
  String get advertModerateHint =>
      'Оно появится на площадке после модерации. Обычно это занимает до 24 часов.';

  @override
  String get advertRejectedTitle => 'Публикация отклонена';

  @override
  String advertRejectedReason(String reason) {
    return 'Причина: $reason. Исправьте объявление и сохраните — оно снова уйдёт на проверку.';
  }

  @override
  String get advertRejectedHint =>
      'Исправьте объявление и сохраните — оно снова уйдёт на проверку.';

  @override
  String get pushNotificationsTitle => 'Пуш-уведомления';

  @override
  String get pushNotificationsOn => 'Уведомления включены';

  @override
  String get pushNotificationsOff => 'Уведомления отключены';

  @override
  String get pushNotificationsLoading => 'Загрузка…';

  @override
  String get pushNotificationsLoadError => 'Не удалось загрузить статус';

  @override
  String get retry => 'Повторить';

  @override
  String get main_screen => 'Главная';

  @override
  String get element => 'Элемент';

  @override
  String get project => 'Проект';

  @override
  String get product => 'Продукт';

  @override
  String get category => 'Категория';

  @override
  String get create => 'Создать';

  @override
  String get update => 'Изменить';

  @override
  String get add_title => 'Добавить';

  @override
  String get create_title => 'Cоздать';

  @override
  String get name_field => 'Название';

  @override
  String get description_field => 'Описание';

  @override
  String get type => 'Тип';

  @override
  String get edit => 'Изменить';

  @override
  String get edit_profile => 'Изменить профиль';

  @override
  String get delete => 'Удалить';

  @override
  String get copy => 'Копировать';

  @override
  String get cut => 'Вставить';

  @override
  String get orders => 'Заказы';

  @override
  String get theshops => 'Металлопрокат';

  @override
  String get tabOrders => 'Заказы';

  @override
  String get tabStores => 'Прокат';

  @override
  String get tabAds => 'Объявления';

  @override
  String get tabProfile => 'Профиль';

  @override
  String get all => 'Все';

  @override
  String get active => 'Активные';

  @override
  String get moderate => 'На проверке';

  @override
  String get completed => 'Выполнен';

  @override
  String get status => 'Статус';

  @override
  String get in_rocessing => 'В обработке';

  @override
  String get in_work => 'В работе';

  @override
  String get archive => 'Архив';

  @override
  String get field_of_activity => 'Сфера деятельности';

  @override
  String get rating => 'Рейтинг ';

  @override
  String get noRatings => 'Нет оценок';

  @override
  String get comment_optional => 'Комментарий (необязательно)';

  @override
  String get location => 'Город';

  @override
  String get create_an_order => 'Создание заказа';

  @override
  String get select_a_category => 'Выберите категорию';

  @override
  String get job_title => 'Название работы';

  @override
  String get description_of_work => 'Описание работы';

  @override
  String get choose_city => 'Выберите город';

  @override
  String get city_selection_title => 'Выбор города';

  @override
  String get company_type_selection_title => 'Выбор типа';

  @override
  String get search => 'Поиск';

  @override
  String get desired_budget => 'Желаемый бюджет (не обязательно)';

  @override
  String get execution_days_label => 'Срок исполнения в днях';

  @override
  String get form_error_execution_days_empty =>
      'Укажите срок исполнения в днях';

  @override
  String get allowed_budget => 'Допустимый бюджет (не обязательно)';

  @override
  String get attach_files => 'Прикрепить файлы:';

  @override
  String get add_file => 'Добавить файл';

  @override
  String get create_order => 'Создать заказ';

  @override
  String get cancel => 'Отмена';

  @override
  String get creating_an_ad => 'Создание объявления';

  @override
  String get headline => 'Заголовок объявления';

  @override
  String get description_of_your_offer => 'Описание вашего предложения';

  @override
  String get price => 'Цена';

  @override
  String get create_ad => 'Создать объявление';

  @override
  String get name => 'Имя';

  @override
  String get telephone => 'Телефон';

  @override
  String get artist_data => 'Данные исполнителя';

  @override
  String get organization => 'Название организации';

  @override
  String get address => 'Адрес';

  @override
  String get services => 'Услуги';

  @override
  String get service => 'Услуга';

  @override
  String get subscription => 'Подписка';

  @override
  String get subscriptions => 'Подписки';

  @override
  String get store_data => 'Данные металопроката';

  @override
  String get description => 'Описание';

  @override
  String get email => 'Email';

  @override
  String get website => 'Сайт';

  @override
  String get price_lists => 'Прайс-листы';

  @override
  String get authorization => 'Авторизация';

  @override
  String get your_phone_number => 'Ваш телефон';

  @override
  String get your_password => 'Ваш пароль';

  @override
  String get forgot_your_password => 'Забыли пароль?';

  @override
  String get sign_in => 'Войти';

  @override
  String you_need_to_log_into_the_application(String suffix) {
    return 'Вам нужно авторизоваться в приложение$suffix';
  }

  @override
  String get registration => 'Регистрация';

  @override
  String get continueAction => 'Продолжить';

  @override
  String get for_this_request_ended => ' по данному запросу закончились';

  @override
  String get what_is_your_name => 'Как вас зовут';

  @override
  String get choose_password => 'Выберите пароль';

  @override
  String get confirm_the_password => 'Подтвердите пароль';

  @override
  String get register => 'Зарегистрироваться';

  @override
  String get registerAsExecutor => 'Зарегистрируйтесь как Исполнитель';

  @override
  String get ad => 'Объявление';

  @override
  String get no_attached_files => 'Нет прикреплённых файлов';

  @override
  String get attached_files => 'Прикреплённые файлы';

  @override
  String get price_up_to => 'Цена: до';

  @override
  String priceUpToAmount(String amount) {
    return 'Цена: до $amount ₸';
  }

  @override
  String priceAmount(String amount) {
    return '$amount ₸';
  }

  @override
  String get call => 'Позвонить';

  @override
  String get ask_a_question_in_the_chat => 'Задать вопрос в чате';

  @override
  String get chat_companion_deleted => 'Пользователь удалил аккаунт';

  @override
  String get my_announcement => 'Мои объявления';

  @override
  String get ads => 'Объявления';

  @override
  String get marketplace => 'Торговая площадка';

  @override
  String get artist_registration => 'Регистрация исполнителя';

  @override
  String get bIN => 'БИН/ИИН';

  @override
  String get full_address => 'Полный адрес';

  @override
  String get by_clicking_on_the_Continue_button_you_accept =>
      'Продолжая, вы принимаете ';

  @override
  String get user_Agreement_Terms => 'Условия пользовательского соглашения';

  @override
  String get privacy_policy => 'Политика конфиденциальности';

  @override
  String get user_agreement => 'Пользовательское соглашение';

  @override
  String get shop_registration => 'Регистрация металопроката';

  @override
  String get names => 'Названия';

  @override
  String get type_of_business => 'Тип бизнеса';

  @override
  String get city => 'Город';

  @override
  String get password_recovery => 'Восстановление пароля';

  @override
  String get send_password => 'Отправить пароль';

  @override
  String get change_password => 'Изменить пароль';

  @override
  String get enter_6digit_code_from_SMS => 'Введите 6-ти значный код из смс';

  @override
  String get confirm => 'Подтвердить';

  @override
  String get send_code_again => 'Выслать код повторно';

  @override
  String get code_sent_again => 'Код отправлен повторно';

  @override
  String get send_the_code => 'Отправить код';

  @override
  String get reset_password => 'Сменить пароль';

  @override
  String get chat => 'Чат';

  @override
  String get noMessagesInChat => 'Пока что сообщений в этом чате нет';

  @override
  String get chats => 'Чаты';

  @override
  String get executor => 'Исполнитель: ';

  @override
  String get additional_Phone => 'Дополнительный телефон';

  @override
  String get edit_ad => 'Изменить объявление';

  @override
  String get editService => 'Изменить услугу';

  @override
  String get response_to_order => 'Отклик на заказ №';

  @override
  String responseToOrderId(String id) {
    return 'Отклик на заказ №$id';
  }

  @override
  String get responseSent => 'Отклик отправлен';

  @override
  String get actual_until => 'Актуален до';

  @override
  String get time_to_work => 'Время на работу';

  @override
  String get respond => 'Откликнуться';

  @override
  String get header => 'Заголовок';

  @override
  String get change_order => 'Изменить заказ';

  @override
  String get artists_suggestion => 'Предложение';

  @override
  String get price2 => 'Цена: ';

  @override
  String get terms => 'Сроки: ';

  @override
  String get createChat => 'Создать чат';

  @override
  String get location2 => 'Город: ';

  @override
  String get description2 => 'Описание: ';

  @override
  String get executorSuggestedPrice => 'Предложенная исполнителем цена: ';

  @override
  String get executionDate => 'Дата исполнения: ';

  @override
  String cityName(String name) {
    return 'г. $name';
  }

  @override
  String get set_as_executor => 'Назначить';

  @override
  String get order => 'Заказ №';

  @override
  String orderWithId(String id) {
    return 'Заказ №$id';
  }

  @override
  String get desired_budget_up_to => 'Желаемый бюджет: до ';

  @override
  String desiredBudgetUpToAmount(String amount) {
    return 'Желаемый бюджет: до $amount ₸';
  }

  @override
  String executionDaysValue(String days) {
    return 'Срок исполнения: $days дн.';
  }

  @override
  String get valid_to => 'Допустимый: до ';

  @override
  String validToAmount(String amount) {
    return 'Допустимый: до $amount ₸';
  }

  @override
  String get offer_services => 'Предложить услуги';

  @override
  String get respond_requires_auth_and_executor =>
      'Чтобы откликнуться, войдите или зарегистрируйтесь и станьте исполнителем';

  @override
  String get respond_requires_executor =>
      'Чтобы откликнуться, вы должны стать исполнителем';

  @override
  String get respond_requires_subscription =>
      'Отклик и чат с заказчиком доступны по подписке исполнителя';

  @override
  String get contact_requires_subscription =>
      'Звонок и чат доступны по подписке исполнителя';

  @override
  String get discuss_in_chat => 'Обсудить в чате';

  @override
  String get offers => 'Предложений: ';

  @override
  String offersCount(String count) {
    return 'Предложений ($count новых)';
  }

  @override
  String offersWithCount(String count) {
    return 'Предложений: $count';
  }

  @override
  String get discuss_in_chat2 => 'Обсудить в чате (5 новых)';

  @override
  String get to_finish_work => 'Завершить работу';

  @override
  String get my_orders => 'Мои заказы';

  @override
  String get as_a_user => 'Как пользователя';

  @override
  String get as_a_executor => 'Как исполнителя';

  @override
  String get asAStore => 'Как магазина';

  @override
  String get feedback_on_order => 'Отзыв по заказу';

  @override
  String feedbackOnOrderId(String id) {
    return 'Отзыв по заказу №$id';
  }

  @override
  String get leave_feedback => 'Оставить отзыв';

  @override
  String get back => 'Назад';

  @override
  String get password_changed_successfully => 'Пароль успешно изменен';

  @override
  String get phone_number_changed_successfully =>
      'Номер телефона успешно изменен';

  @override
  String get change_phone_number => 'Изменить номер телефона';

  @override
  String get old_phone => 'Старый телефон';

  @override
  String get code => 'Код';

  @override
  String get new_phone => 'Новый телефон';

  @override
  String get submit_Code => 'Отправить код';

  @override
  String get rate => 'Оценить';

  @override
  String get send => 'Отправить';

  @override
  String get storeRated => 'Вы оценили магазин';

  @override
  String get profile => 'Профиль';

  @override
  String get add_price => 'Добавить прайс';

  @override
  String get settings => 'Настройки';

  @override
  String get language => 'Язык';

  @override
  String get theme => 'Тема';

  @override
  String get theme_dark => 'Тёмная';

  @override
  String get theme_light => 'Светлая';

  @override
  String get theme_system => 'Системная';

  @override
  String get about_the_application => 'О приложении';

  @override
  String get delete_account => 'Удалить аккаунт';

  @override
  String get delete_account_warning =>
      'Действие необратимо. Аккаунт будет удалён, и вы выйдете из него. Введите пароль для подтверждения.';

  @override
  String get account_deleted_successfully => 'Аккаунт удалён';

  @override
  String get introOrders =>
      'Список размещённых на платформе заказов для поиска лучшего предложения от исполнителей.';

  @override
  String get introStores =>
      'Список компаний, занимающихся продажей готовой продукции.';

  @override
  String get introAds =>
      'Список объявлений о продаже товара или оказании услуг машиностроения.';

  @override
  String get introProfile => 'Профиль пользователя.';

  @override
  String get change_artist_details => 'Изменить данные исполнителя';

  @override
  String get rating2 => 'Рейтинг: ';

  @override
  String get filter => 'Фильтр';

  @override
  String get price_from => 'Цена от: ';

  @override
  String get price_to => 'До: ';

  @override
  String get from => 'От';

  @override
  String get to => 'До';

  @override
  String get last_period => 'За последний период';

  @override
  String get apply => 'Применить';

  @override
  String get order2 => 'Заказ';

  @override
  String get to_create_an_ad_or_order => ', чтобы создать объявление или заказ';

  @override
  String get more_details => 'Подробнее';

  @override
  String get exit => 'Выход';

  @override
  String get change_executor => 'Изменить исполнителя';

  @override
  String get change_store => 'Изменить металопрокат';

  @override
  String get add_contact => 'Добавить Контакт';

  @override
  String get add_image => 'Добавить изображение';

  @override
  String get add_service => 'Добавить категорию услуг';

  @override
  String get add_order_category => 'Добавить категорию заказа';

  @override
  String get select => 'Выбрать';

  @override
  String get contact_name => 'Имя контакта';

  @override
  String placed_projects(int count) {
    return 'Выставлено проектов: $count';
  }

  @override
  String get customer2 => 'Заказчик: ';

  @override
  String get no_description => 'Нет описания';

  @override
  String get customer => 'Заказчик';

  @override
  String get select_category => 'Выберите категорию';

  @override
  String get select_city => 'Выберите город';

  @override
  String get add_at_least_one_contact => 'Добавьте минимум один контакт';

  @override
  String get contacts_are_not_fully_filled_out =>
      'Контакты не полностью заполнены';

  @override
  String get add_at_least_one_service => 'Добавьте минимум один услуга';

  @override
  String get category_is_not_filled_out => 'Категория не заполнена';

  @override
  String get type_is_not_specified => 'Тип не указан';

  @override
  String get bIN_is_not_filled => 'БИН/ИИН не заполнен';

  @override
  String get bIN_is_not_fully_filled => 'БИН/ИИН не полностью заполнен';

  @override
  String get bIN_maximum_12_digits => 'БИН/ИИН максимум 12 цифр';

  @override
  String get work_time_is_not_filled => 'Время на работу не заполнено';

  @override
  String get description_exceeds_1000_characters =>
      'Описание превысело 1000 символов';

  @override
  String get not_an_email => 'Не является Email-ом';

  @override
  String get email_is_empty => 'Email пустой';

  @override
  String get response_relevance_is_not_filled =>
      'Актуальность отклика не заполнена';

  @override
  String get name_is_empty => 'Имя пустое';

  @override
  String get passwords_do_not_match => 'Пароли не совпадают';

  @override
  String get password_must_be_at_least_8_characters =>
      'Пароль должен состоять минимально из 8 символов';

  @override
  String get password_is_empty => 'Пароль пустой';

  @override
  String get phone_number_is_empty => 'Телефон пустой';

  @override
  String get code_is_empty => 'Код пустой';

  @override
  String get code_is_6_characters => 'Код из 6 символов';

  @override
  String get fill_in_the_price => 'Заполните Цену';

  @override
  String get header_is_empty => 'Заголовок пустой';

  @override
  String get days_3 => '3 дня';

  @override
  String get week => 'неделю';

  @override
  String get month => 'месяц';

  @override
  String get by_creation => 'По созданию';

  @override
  String get by_date => 'По дате';

  @override
  String get by_status => 'По статусу';

  @override
  String get by_category => 'По категории';

  @override
  String get mobile_phone => 'Мобильный телефон';

  @override
  String get home_phone => 'Домашний телефон';

  @override
  String get additional_data => 'Доп. данные';

  @override
  String get unknown_error => 'Неизвестная ошибка';

  @override
  String get network_error =>
      'Нет связи с сервером. Проверьте интернет и повторите';

  @override
  String get the_number_of_orders => 'Количество заказов';

  @override
  String get city2 => 'Город: ';

  @override
  String get bIN2 => 'БИН/ИИН: ';

  @override
  String get no_price_list => 'Нет прайс листа';

  @override
  String get price_list => 'Прайс лист';

  @override
  String get write => 'Написать';

  @override
  String get sort => 'Сортировать';

  @override
  String get contact => 'Контакт';

  @override
  String get contacts => 'Контакты';

  @override
  String get failed_to_open_contact => 'Не удалось открыть контакт';

  @override
  String get artist2 => 'Исполнитель: ';

  @override
  String get address2 => 'Адрес: ';

  @override
  String get en => 'Английский';

  @override
  String get ru => 'Русский';

  @override
  String get kk => 'Казахский';

  @override
  String get creating_an_service => 'Создание услуги';

  @override
  String get create_service => 'Создать услугу';

  @override
  String get service_category => 'Категория услуг';

  @override
  String get order_category => 'Категория заказа';

  @override
  String get period => 'Период';

  @override
  String months_count(num count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString месяца',
      many: '$countString месяцев',
      few: '$countString месяца',
      one: '$countString месяц',
    );
    return '$_temp0';
  }

  @override
  String get activate_for_free => 'Активировать бесплатно';

  @override
  String get buy => 'Купить';

  @override
  String get subscriptionRequested =>
      'Заявка на подписку создана. Подписка включится после подтверждения оплаты.';

  @override
  String subscribed_for_months(num count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Вы взяли подписку на $countString месяца',
      many: 'Вы взяли подписку на $countString месяцев',
      few: 'Вы взяли подписку на $countString месяца',
      one: 'Вы взяли подписку на $countString месяц',
    );
    return '$_temp0';
  }

  @override
  String tenge_price(String amount) {
    return '$amount ₸';
  }

  @override
  String get last_3_days => 'Последние 3 дня';

  @override
  String get last_week => 'Последняя неделя';

  @override
  String get last_month => 'Последний месяц';

  @override
  String get all_time => 'За всё время';

  @override
  String get form_error_bin_empty => 'БИН/ИИН не заполнен';

  @override
  String get form_error_bin_min => 'БИН/ИИН заполнен не полностью';

  @override
  String get form_error_bin_max => 'БИН/ИИН максимум 12 цифр';

  @override
  String get form_error_date_offer_empty => 'Время работы не заполнено';

  @override
  String get form_error_description_empty => 'Описание не заполнено';

  @override
  String get form_error_description_limit => 'Описание превышает 1000 символов';

  @override
  String get form_error_email_empty => 'Email не заполнен';

  @override
  String get form_error_email_invalid => 'Некорректный email';

  @override
  String get form_error_expired_at_empty => 'Актуальность отклика не заполнена';

  @override
  String get form_error_name_empty => 'Имя не заполнено';

  @override
  String get form_error_password_empty => 'Пароль не заполнен';

  @override
  String get form_error_password_min =>
      'Пароль должен содержать минимум 8 символов';

  @override
  String get form_error_password_confirmation_not_match =>
      'Пароли не совпадают';

  @override
  String get form_error_phone_empty => 'Номер телефона не заполнен';

  @override
  String get form_error_phone_invalid => 'Номер телефона заполнен не полностью';

  @override
  String get form_error_pincode_empty => 'Код не заполнен';

  @override
  String get form_error_pincode_min => 'Код должен содержать 6 символов';

  @override
  String get form_error_price_empty => 'Заполните цену';

  @override
  String get form_error_title_empty => 'Заголовок не заполнен';

  @override
  String get form_error_city_empty => 'Выберите город';

  @override
  String get form_error_company_type_empty => 'Выберите тип';

  @override
  String get form_error_advert_category_empty => 'Выберите категорию';

  @override
  String get form_error_order_category_empty => 'Выберите категорию';

  @override
  String get form_error_services_empty => 'Добавьте хотя бы одну услугу';

  @override
  String get my_reviews => 'Мои отзывы';

  @override
  String get no_reviews_yet => 'Пока нет отзывов';

  @override
  String get reviews => 'Отзывы';

  @override
  String get store_reviews => 'Отзывы магазина';

  @override
  String get chat_unknown_companion => 'Неизвестный собеседник';

  @override
  String get chatDelete => 'Удалить чат';

  @override
  String get chatDeleteTitle => 'Удалить чат?';

  @override
  String get chatDeleteBody =>
      'Переписка исчезнет только у вас. Если собеседник напишет снова, чат появится с новыми сообщениями.';

  @override
  String get orderCompleteTitle => 'Завершить работу?';

  @override
  String get orderCompleteBody =>
      'Заказ перейдёт в «Выполнен». Отменить нельзя.';

  @override
  String get chatDeleted => 'Чат удалён';

  @override
  String get file_open_error => 'Не удалось открыть файл';

  @override
  String get file => 'Файл';

  @override
  String get photo => 'Фото';

  @override
  String get camera => 'Камера';

  @override
  String get userProfileTitle => 'Профиль';

  @override
  String get userProfileNotFound => 'Пользователь не найден';

  @override
  String get userProfileTabAdverts => 'Объявления';

  @override
  String get userProfileTabServices => 'Услуги';

  @override
  String get userProfileTabOrders => 'Заказы';

  @override
  String get userProfileEmpty => 'Здесь пока пусто';

  @override
  String get userProfileRetry => 'Повторить';

  @override
  String get userProfileLoadError => 'Не удалось загрузить';

  @override
  String userProfileCompletedOrders(int count) {
    return 'Выполнено заказов: $count';
  }

  @override
  String userProfileMemberSince(String date) {
    return 'С нами с $date';
  }

  @override
  String chatOrderGreeting(String order) {
    return 'Здравствуйте, я по заказу «$order»';
  }

  @override
  String subscriptionActiveUntil(String date) {
    return 'Подписка активна до $date';
  }

  @override
  String get subscriptionActiveHint =>
      'Отклик на заказы, звонки, чат и объявления об услугах доступны.';

  @override
  String get subscriptionInactive => 'Подписка не активна';

  @override
  String get subscriptionInactiveHint =>
      'Выберите срок ниже. Подписка включится после подтверждения оплаты.';

  @override
  String get subscriptionExecutorBenefitsTitle =>
      'Что даёт подписка исполнителя';

  @override
  String get subscriptionStoreBenefitsTitle => 'Что даёт подписка магазина';

  @override
  String get subscriptionExecutorBenefit1Title => 'Отклик на заказ';

  @override
  String get subscriptionExecutorBenefit1Text =>
      'Кнопка «Предложить услуги» в карточке заказа работает только с активной подпиской.';

  @override
  String get subscriptionExecutorBenefit2Title => 'Звонок и чат';

  @override
  String get subscriptionExecutorBenefit2Text =>
      'Звонок по номеру и переписка с заказчиком, автором объявления и в профиле пользователя.';

  @override
  String get subscriptionExecutorBenefit3Title => 'Объявления об услугах';

  @override
  String get subscriptionExecutorBenefit3Text =>
      'Создание и редактирование объявлений типа «услуга».';

  @override
  String get subscriptionStoreBenefit1Title => 'Магазин в каталоге';

  @override
  String get subscriptionStoreBenefit1Text =>
      'Без активной подписки магазин не показывается в разделе металлопроката.';

  @override
  String get subscriptionStoreBenefit2Title => 'Объявления об услугах';

  @override
  String get subscriptionStoreBenefit2Text =>
      'Создание и редактирование объявлений типа «услуга».';

  @override
  String get subscriptionChoosePeriod => 'Выберите срок';

  @override
  String subscriptionPerMonth(String amount) {
    return '≈ $amount ₸ в месяц';
  }

  @override
  String subscriptionBadgeBest(String percent) {
    return '−$percent% за месяц';
  }

  @override
  String get subscriptionBadgeFree => 'Бесплатно';

  @override
  String get subscriptionFootnote =>
      'Подписка продлевается автоматически, пока вы не отмените её в настройках не позднее чем за 24 часа до конца периода. Оплата через менеджера продлевается вручную.';

  @override
  String get subscriptionFootnoteIos =>
      'Подписка через App Store продлевается автоматически, пока вы не отмените её в настройках учетной записи не позднее чем за 24 часа до конца периода. Оплата через менеджера продлевается вручную.';

  @override
  String get subscriptionFootnoteAndroid =>
      'Подписка продлевается автоматически, пока вы не отмените её в настройках магазина не позднее чем за 24 часа до конца периода. Оплата через менеджера продлевается вручную.';

  @override
  String get paymentMethodAppStore => 'App Store';

  @override
  String get paymentMethodGooglePlay => 'Google';

  @override
  String paymentPayIn(String store) {
    return 'Оплатить в $store';
  }

  @override
  String get paymentOr => 'или';

  @override
  String paymentManagerRequest(String price) {
    return 'Оставить заявку менеджеру · $price';
  }

  @override
  String get paymentCancelHintIos =>
      'Отменить можно в настройках iPhone → Apple ID → Подписки.';

  @override
  String get paymentCancelHintAndroid =>
      'Отменить можно в настройках аккаунта → Платежи и подписки.';

  @override
  String get subscriptionPaymentProcessing =>
      'Оплата обрабатывается. Подписка включится в течение минуты.';

  @override
  String get subscriptionPurchaseFailed =>
      'Не удалось оформить подписку. Попробуйте ещё раз.';

  @override
  String get subscriptionStoreUnavailable =>
      'Магазин сейчас не отдаёт подписки. Покупка временно недоступна.';

  @override
  String get subscriptionRestore => 'Восстановить покупки';

  @override
  String get subscriptionTerms => 'Условия подписки';

  @override
  String get subscriptionPlansEmpty => 'Тарифы пока недоступны';

  @override
  String get subscriptionNoFaces =>
      'Подписки доступны исполнителям и магазинам. Заполните профиль исполнителя или магазина, чтобы выбрать тариф.';

  @override
  String cardDays(String days) {
    return '$days дн.';
  }

  @override
  String get deadlineLabel => 'Срок';

  @override
  String get offersLabel => 'Отклики';

  @override
  String priceFromAmount(String amount) {
    return 'от $amount ₸';
  }

  @override
  String get sellerLabel => 'Продавец';

  @override
  String get executorLabel => 'Исполнитель';

  @override
  String get photosLabel => 'Фотографии';

  @override
  String get publishedLabel => 'Опубликовано';

  @override
  String get settingsGroupAppearance => 'Оформление';

  @override
  String get settingsGroupNotifications => 'Уведомления';

  @override
  String get settingsGroupApp => 'Приложение';

  @override
  String get linkOpenError => 'Не удалось открыть ссылку';

  @override
  String get storeLabel => 'Магазин';

  @override
  String get addressLabel => 'Адрес';

  @override
  String get binLabel => 'БИН/ИИН';

  @override
  String get typeLabel => 'Тип';

  @override
  String get pricesLabel => 'Прайс-листы';

  @override
  String get chipPrice => 'Прайс';

  @override
  String get chipPhone => 'Телефон';

  @override
  String get no_contacts_yet => 'Контакты не указаны';

  @override
  String get metricOrders => 'заказов';

  @override
  String get metricRating => 'рейтинг';

  @override
  String get metricServices => 'услуги';

  @override
  String get requisitesLabel => 'Реквизиты';

  @override
  String get writeMessage => 'Написать';

  @override
  String get offersTitle => 'Отклики';

  @override
  String get noOffersYet => 'Пока никто не откликнулся';

  @override
  String get offerExpired => 'Истёк';

  @override
  String get commentLabel => 'Комментарий';

  @override
  String get conditionsLabel => 'Условия';

  @override
  String get executionDateLabel => 'Дата исполнения';

  @override
  String get accountTab => 'Аккаунт';

  @override
  String get securityLabel => 'Безопасность';

  @override
  String get changePhotoLabel => 'Изменить фото';

  @override
  String subscriptionUntil(String date) {
    return 'Подписка до $date';
  }

  @override
  String get subscriptionNone => 'Нет подписки';

  @override
  String showAllCount(String count) {
    return 'Показать все $count';
  }

  @override
  String reviewsCount(String count) {
    return '$count отзывов';
  }

  @override
  String get login_subtitle => 'Номер телефона и пароль';

  @override
  String get create_account => 'Создать аккаунт';

  @override
  String get register_user_subtitle =>
      'Несколько полей — и можно размещать заказы';

  @override
  String get sms_code_title => 'Код из СМС';

  @override
  String code_sent_to(String phone) {
    return 'Отправили на $phone';
  }

  @override
  String get change_number => 'Изменить номер';

  @override
  String resend_code_in(String time) {
    return 'Выслать код повторно через $time';
  }

  @override
  String get store_registration_subtitle =>
      'Магазин появится в поиске у покупателей вашего города';

  @override
  String get executor_registration_subtitle =>
      'Заказчики найдут вас по услугам и городу';

  @override
  String get map_point => 'Точка на карте';

  @override
  String get store_location_hint =>
      'Покупатели ищут склады рядом с собой. Координаты определим один раз, когда вы отправите форму.';

  @override
  String get change_store_subtitle =>
      'Изменения сразу увидят покупатели в поиске и на странице магазина';

  @override
  String get save_changes => 'Сохранить';

  @override
  String get change_executor_subtitle =>
      'Заказчики увидят изменения в поиске исполнителей и в ваших откликах';

  @override
  String get change_phone_subtitle =>
      'Пришлём код на новый номер. Для подтверждения введите текущий пароль';

  @override
  String get change_password_subtitle =>
      'Введите текущий пароль и придумайте новый';

  @override
  String get offerPriceTypeLabel => 'Цена указана';

  @override
  String get offerPriceTotal => 'за всю работу';

  @override
  String get offerPricePerUnit => 'за шт.';

  @override
  String get offer_create_title => 'Ваше предложение';

  @override
  String get offer_create_subtitle =>
      'Заказчик увидит цену, срок и комментарий и сможет выбрать вас исполнителем';

  @override
  String get pushBannerTitle => 'Уведомления выключены';

  @override
  String get pushBannerText =>
      'Включите их, чтобы не пропустить отклики, сообщения и смену статуса заказов';

  @override
  String get pushBannerSystemText =>
      'Уведомления запрещены в настройках телефона. Разрешите их, чтобы не пропустить отклики, сообщения и смену статуса заказов';

  @override
  String get pushBannerEnable => 'Включить';

  @override
  String get pushBannerAllow => 'Разрешить';

  @override
  String get pushBannerOpenSettings => 'Открыть настройки';

  @override
  String get viewMyOffer => 'Отклик';

  @override
  String get alreadyResponded => 'Вы уже откликнулись на этот заказ';

  @override
  String get executor_location_hint =>
      'Заказчики ищут исполнителей рядом с собой. Координаты определим один раз, когда вы отправите форму.';

  @override
  String get form_error_contacts_empty => 'Добавьте хотя бы один контакт';

  @override
  String get form_error_contacts_incomplete =>
      'Контакты заполнены не полностью';

  @override
  String get fileDownloadFailed => 'Не удалось загрузить файл';

  @override
  String metricOrdersCount(String count) {
    return '$count заказов';
  }

  @override
  String metricOrdersCountDot(String count) {
    return '· $count заказов';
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
      'Заказы, размещённые на платформе. Откройте карточку, сравните отклики исполнителей с ценой и сроком и выберите лучшее предложение.';

  @override
  String get aboutStoresText =>
      'Компании, которые продают готовую продукцию: прайс-листы, адреса, контакты и рейтинг.';

  @override
  String get aboutAdsText =>
      'Торговая площадка: объявления о продаже товара и услугах машиностроения.';

  @override
  String get aboutProfileText =>
      'Ваши данные, роли заказчика, исполнителя и магазина и история заказов.';

  @override
  String get aboutCreateTitle => 'Кнопка «+»';

  @override
  String get aboutCreateText =>
      'Создаёт новое: заказ для поиска исполнителей, категорию услуг или объявление.';

  @override
  String get settingsGroupSupport => 'Поддержка';

  @override
  String get supportTitle => 'Сообщить о проблеме';

  @override
  String get supportIntro =>
      'Опишите, что случилось. Сообщение уходит в поддержку, ответ придёт здесь, в приложении.';

  @override
  String get supportDescriptionHint => 'Что вы делали и что произошло?';

  @override
  String get supportAttach => 'Скриншоты (до 3)';

  @override
  String get supportSubmit => 'Отправить';

  @override
  String get supportSentTitle => 'Спасибо, получили';

  @override
  String get supportSentBody =>
      'Поддержка прочитает сообщение и ответит в приложении. Вы получите пуш-уведомление.';

  @override
  String get supportSentDone => 'Готово';

  @override
  String get supportTicketsTitle => 'Мои обращения';

  @override
  String get supportTicketsEmpty => 'Обращений пока нет';

  @override
  String get supportReplyLabel => 'Ответ поддержки';

  @override
  String get supportStatusOpen => 'Открыто';

  @override
  String get supportStatusAnswered => 'Отвечено';

  @override
  String get supportStatusClosed => 'Закрыто';

  @override
  String get safetyReport => 'Пожаловаться';

  @override
  String get safetyReportHint =>
      'Модераторы разберут жалобу в течение 24 часов';

  @override
  String get safetyBlock => 'Заблокировать';

  @override
  String get safetyBlockHint => 'Вы не сможете писать и откликаться друг другу';

  @override
  String get safetyReportTitle => 'Что не так?';

  @override
  String get safetyReasonSpam => 'Спам или реклама';

  @override
  String get safetyReasonAbuse => 'Оскорбления, угрозы или травля';

  @override
  String get safetyReasonInappropriate => 'Недопустимый контент';

  @override
  String get safetyReasonFake => 'Поддельный профиль или обман';

  @override
  String get safetyReasonOther => 'Другое';

  @override
  String get safetyReasonRequired => 'Выберите причину';

  @override
  String get safetyCommentHint => 'Что произошло — по желанию';

  @override
  String get safetyReportSubmit => 'Отправить жалобу';

  @override
  String get safetyReportSent =>
      'Жалоба отправлена. Разберём её в течение 24 часов';

  @override
  String get safetyBlockTitle => 'Заблокировать пользователя?';

  @override
  String get safetyBlockBody =>
      'Вы не сможете писать друг другу и откликаться на заказы друг друга. Разблокировать можно в настройках.';

  @override
  String get safetyBlockDone => 'Пользователь заблокирован';

  @override
  String get safetyUnblockDone => 'Пользователь разблокирован';

  @override
  String get safetyBlockedTitle => 'Заблокированные';

  @override
  String get safetyBlockedEmpty => 'Вы никого не блокировали';

  @override
  String get safetyUnblock => 'Разблокировать';

  @override
  String get safetyBlockedContactHint => 'Вы заблокировали этого пользователя';

  @override
  String supportMinLength(int count) {
    return 'Минимум $count символов';
  }

  @override
  String get filter_with_photo => 'Только с фото';

  @override
  String get filter_without_offers => 'Без откликов';

  @override
  String get filter_budget => 'Бюджет';

  @override
  String get filter_max_days => 'Срок исполнения до, дней';

  @override
  String get filter_rating_min => 'Рейтинг от';

  @override
  String get filter_store_name => 'Название магазина';

  @override
  String get filter_search_hint => 'Название или описание';

  @override
  String get filter_reset => 'Сбросить';

  @override
  String get sort_direction => 'Порядок';

  @override
  String get sort_desc => 'По убыванию';

  @override
  String get sort_asc => 'По возрастанию';

  @override
  String get sort_newest => 'Сначала новые';

  @override
  String get sort_oldest => 'Сначала старые';

  @override
  String get sort_cheap => 'Сначала дешёвые';

  @override
  String get sort_expensive => 'Сначала дорогие';

  @override
  String get sort_by_rating => 'По рейтингу';

  @override
  String get sort_by_name => 'По названию';

  @override
  String get by_price => 'По бюджету';

  @override
  String get by_deadline => 'По сроку';

  @override
  String category_all_in(String name) {
    return 'Все в «$name»';
  }

  @override
  String get category_nothing_found => 'Ничего не найдено';

  @override
  String get choose_services => 'Выбрать услуги';

  @override
  String select_count(int count) {
    return 'Выбрать ($count)';
  }

  @override
  String subscriptionTrialBadge(String period) {
    return '$period бесплатно';
  }

  @override
  String subscriptionTrialTerms(String period, String price) {
    return 'Первые $period бесплатно, затем $price. Спишем оплату, только если не отмените подписку до конца пробного периода.';
  }

  @override
  String get subscriptionTryFree => 'Попробовать бесплатно';

  @override
  String subscriptionThen(String price) {
    return 'затем $price';
  }

  @override
  String get serviceCategories => 'Категории услуг';

  @override
  String get form_error_categories_empty => 'Выберите хотя бы одну категорию';

  @override
  String get phoneLabel => 'Телефон';

  @override
  String get phoneSignInHint => 'Войдите, чтобы увидеть номер';

  @override
  String get phoneSubscriptionHint => 'Номер откроется с подпиской исполнителя';

  @override
  String get blockedByMeHint => 'Вы заблокировали этого пользователя';

  @override
  String get blockedMeHint => 'Пользователь ограничил связь с вами';

  @override
  String get priceTenge => 'Цена, ₸';

  @override
  String app_version(String version) {
    return 'Версия $version';
  }

  @override
  String get deleteListingTitle => 'Удалить публикацию?';

  @override
  String get deleteListingBody =>
      'Её увидят только вы в архиве, отменить действие нельзя.';

  @override
  String get server_error => 'Ошибка сервера. Попробуйте позже';

  @override
  String get session_expired => 'Сессия истекла, войдите снова';

  @override
  String get unsavedTitle => 'Выйти без сохранения?';

  @override
  String get unsavedBody => 'Введённые данные пропадут.';

  @override
  String get unsavedLeave => 'Выйти';

  @override
  String get listEmpty => 'Здесь пока пусто';

  @override
  String get myOrdersEmpty =>
      'У вас пока нет заказов. Нажмите «+» внизу, чтобы создать первый.';

  @override
  String get respondedEmpty =>
      'Вы ещё не откликались на заказы. Подходящие ищите во вкладке «Заказы».';

  @override
  String get tapToRetry => 'Не отправлено, нажмите для повтора';

  @override
  String get storeAdverts => 'Объявления магазина';

  @override
  String get recoveryPhoneSubtitle =>
      'Укажите номер, на который зарегистрирован аккаунт — пришлём SMS с кодом.';

  @override
  String recoveryCodeSubtitle(String phone) {
    return 'Код отправлен на $phone. Введите его и придумайте новый пароль.';
  }
}
