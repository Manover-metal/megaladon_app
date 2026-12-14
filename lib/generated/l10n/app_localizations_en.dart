// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get advertStatusModerate => 'Under review';

  @override
  String get advertStatusRejected => 'Rejected';

  @override
  String get advertModerateTitle => 'Listing is under review';

  @override
  String get advertModerateHint =>
      'It will appear on the marketplace after moderation, usually within 24 hours.';

  @override
  String get advertRejectedTitle => 'Listing rejected';

  @override
  String advertRejectedReason(String reason) {
    return 'Reason: $reason. Edit the listing and save it to send it for review again.';
  }

  @override
  String get advertRejectedHint =>
      'Edit the listing and save it to send it for review again.';

  @override
  String get pushNotificationsTitle => 'Push notifications';

  @override
  String get pushNotificationsOn => 'Notifications enabled';

  @override
  String get pushNotificationsOff => 'Notifications disabled';

  @override
  String get pushNotificationsLoading => 'Loading…';

  @override
  String get pushNotificationsLoadError => 'Failed to load status';

  @override
  String get retry => 'Retry';

  @override
  String get main_screen => 'Main';

  @override
  String get element => 'Element';

  @override
  String get project => 'Project';

  @override
  String get product => 'Product';

  @override
  String get category => 'Category';

  @override
  String get create => 'Create';

  @override
  String get update => 'Update';

  @override
  String get add_title => 'Add';

  @override
  String get create_title => 'Create';

  @override
  String get name_field => 'Name';

  @override
  String get description_field => 'Description';

  @override
  String get type => 'Type';

  @override
  String get edit => 'Edit';

  @override
  String get edit_profile => 'Edit profile';

  @override
  String get delete => 'Delete';

  @override
  String get copy => 'Copy';

  @override
  String get cut => 'Cut';

  @override
  String get orders => 'Orders';

  @override
  String get theshops => 'Rolled metal';

  @override
  String get tabOrders => 'Orders';

  @override
  String get tabStores => 'Metal';

  @override
  String get tabAds => 'Ads';

  @override
  String get tabProfile => 'Profile';

  @override
  String get all => 'All';

  @override
  String get active => 'Active';

  @override
  String get moderate => 'On moderation';

  @override
  String get completed => 'Completed';

  @override
  String get status => 'Status';

  @override
  String get in_rocessing => 'In rocessing';

  @override
  String get in_work => 'In work';

  @override
  String get archive => 'Archive';

  @override
  String get field_of_activity => 'Field of activity';

  @override
  String get rating => 'Rating ';

  @override
  String get noRatings => 'No ratings';

  @override
  String get comment_optional => 'Comment (optional)';

  @override
  String get location => 'City';

  @override
  String get create_an_order => 'Create an order';

  @override
  String get select_a_category => 'Select a category';

  @override
  String get job_title => 'Job title';

  @override
  String get description_of_work => 'Description of work';

  @override
  String get choose_city => 'Choose city';

  @override
  String get city_selection_title => 'Select a city';

  @override
  String get company_type_selection_title => 'Select a type';

  @override
  String get search => 'Search';

  @override
  String get desired_budget => 'Desired budget (optional)';

  @override
  String get execution_days_label => 'Execution period (in days)';

  @override
  String get form_error_execution_days_empty =>
      'Specify the execution period in days';

  @override
  String get allowed_budget => 'Allowed budget (optional)';

  @override
  String get attach_files => 'Attach files';

  @override
  String get add_file => 'Add file';

  @override
  String get create_order => 'Create order';

  @override
  String get cancel => 'Cancel';

  @override
  String get creating_an_ad => 'Creating an ad';

  @override
  String get headline => 'Headline';

  @override
  String get description_of_your_offer => 'Description of your offer';

  @override
  String get price => 'Price';

  @override
  String get create_ad => 'Create ad';

  @override
  String get name => 'Name';

  @override
  String get telephone => 'Telephone';

  @override
  String get artist_data => 'Artist data';

  @override
  String get organization => 'Name organization';

  @override
  String get address => 'Address';

  @override
  String get services => 'Services';

  @override
  String get service => 'Service';

  @override
  String get subscription => 'Subscription';

  @override
  String get subscriptions => 'Subscriptions';

  @override
  String get store_data => 'Store data';

  @override
  String get description => 'Description';

  @override
  String get email => 'Email';

  @override
  String get website => 'Website';

  @override
  String get price_lists => 'Price lists';

  @override
  String get authorization => 'Authorization';

  @override
  String get your_phone_number => 'Your phone number';

  @override
  String get your_password => 'Your password';

  @override
  String get forgot_your_password => 'Forgot your password ?';

  @override
  String get sign_in => 'Sign in';

  @override
  String you_need_to_log_into_the_application(String suffix) {
    return 'You need to log into the application$suffix';
  }

  @override
  String get registration => 'Registration';

  @override
  String get continueAction => 'Continue';

  @override
  String get for_this_request_ended => ' for this request ended';

  @override
  String get what_is_your_name => 'What is your name';

  @override
  String get choose_password => 'Choose password';

  @override
  String get confirm_the_password => 'Confirm the password';

  @override
  String get register => 'Register';

  @override
  String get registerAsExecutor => 'Register as Executor';

  @override
  String get ad => 'Ad';

  @override
  String get no_attached_files => 'No attached files';

  @override
  String get attached_files => 'Attached files';

  @override
  String get price_up_to => 'Price: up to ';

  @override
  String priceUpToAmount(String amount) {
    return 'Price: up to $amount ₸';
  }

  @override
  String priceAmount(String amount) {
    return '$amount ₸';
  }

  @override
  String get call => 'Call';

  @override
  String get ask_a_question_in_the_chat => 'Ask a question in the chat';

  @override
  String get chat_companion_deleted => 'The user has deleted their account';

  @override
  String get my_announcement => 'My announcements';

  @override
  String get ads => 'Ads';

  @override
  String get marketplace => 'Marketplace';

  @override
  String get artist_registration => 'Artist registration';

  @override
  String get bIN => 'BIN/IIN';

  @override
  String get full_address => 'Full address';

  @override
  String get by_clicking_on_the_Continue_button_you_accept =>
      'By continuing, you accept ';

  @override
  String get user_Agreement_Terms => 'user agreement terms';

  @override
  String get privacy_policy => 'Privacy policy';

  @override
  String get user_agreement => 'User agreement';

  @override
  String get shop_registration => 'Shop registration';

  @override
  String get names => 'Names';

  @override
  String get type_of_business => 'Type of business';

  @override
  String get city => 'City';

  @override
  String get password_recovery => 'Password recovery';

  @override
  String get send_password => 'Send password';

  @override
  String get change_password => 'Change password';

  @override
  String get enter_6digit_code_from_SMS => 'Enter 6-digit code from SMS';

  @override
  String get confirm => 'Confirm';

  @override
  String get send_code_again => 'Send code again';

  @override
  String get code_sent_again => 'Code sent again';

  @override
  String get send_the_code => 'Send the code';

  @override
  String get reset_password => 'Reset password';

  @override
  String get chat => 'Chat';

  @override
  String get noMessagesInChat => 'No messages in this chat yet';

  @override
  String get chats => 'Chats';

  @override
  String get executor => 'Executor: ';

  @override
  String get additional_Phone => 'Additional phone';

  @override
  String get edit_ad => 'Edit ad';

  @override
  String get editService => 'Edit service';

  @override
  String get response_to_order => 'Response to order №';

  @override
  String responseToOrderId(String id) {
    return 'Response to order №$id';
  }

  @override
  String get responseSent => 'Response sent';

  @override
  String get actual_until => 'Actual until';

  @override
  String get time_to_work => 'Time to work';

  @override
  String get respond => 'Respond';

  @override
  String get header => 'Header';

  @override
  String get change_order => 'Change order';

  @override
  String get artists_suggestion => 'Suggestion';

  @override
  String get price2 => 'Price: ';

  @override
  String get terms => 'Terms: ';

  @override
  String get createChat => 'Create chat';

  @override
  String get location2 => 'City: ';

  @override
  String get description2 => 'Description: ';

  @override
  String get executorSuggestedPrice => 'Executor\'s suggested price: ';

  @override
  String get executionDate => 'Execution date: ';

  @override
  String cityName(String name) {
    return 'city $name';
  }

  @override
  String get set_as_executor => 'Assign';

  @override
  String get order => 'Order №';

  @override
  String orderWithId(String id) {
    return 'Order №$id';
  }

  @override
  String get desired_budget_up_to => 'Desired budget: up to ';

  @override
  String desiredBudgetUpToAmount(String amount) {
    return 'Desired budget: up to $amount ₸';
  }

  @override
  String executionDaysValue(String days) {
    return 'Execution period: $days days';
  }

  @override
  String get valid_to => 'Valid to: ';

  @override
  String validToAmount(String amount) {
    return 'Valid to: $amount ₸';
  }

  @override
  String get offer_services => 'Offer services';

  @override
  String get respond_requires_auth_and_executor =>
      'To respond, log in or sign up and become an executor';

  @override
  String get respond_requires_executor =>
      'To respond, you need to become an executor';

  @override
  String get respond_requires_subscription =>
      'Responding and chatting with the customer require an executor subscription';

  @override
  String get contact_requires_subscription =>
      'Calling and chatting require an executor subscription';

  @override
  String get discuss_in_chat => 'Discuss in chat';

  @override
  String get offers => 'Offers: ';

  @override
  String offersCount(String count) {
    return 'Offers ($count new)';
  }

  @override
  String offersWithCount(String count) {
    return 'Offers: $count';
  }

  @override
  String get discuss_in_chat2 => 'Discuss in chat (5 new)';

  @override
  String get to_finish_work => 'To finish work';

  @override
  String get my_orders => 'My orders';

  @override
  String get as_a_user => 'As a user';

  @override
  String get as_a_executor => 'As an executor';

  @override
  String get asAStore => 'As a store';

  @override
  String get feedback_on_order => 'Feedback on order';

  @override
  String feedbackOnOrderId(String id) {
    return 'Feedback on order №$id';
  }

  @override
  String get leave_feedback => 'Leave feedback';

  @override
  String get back => 'Back';

  @override
  String get password_changed_successfully => 'Password changed successfully';

  @override
  String get phone_number_changed_successfully =>
      'Phone number changed successfully';

  @override
  String get change_phone_number => 'Change phone number';

  @override
  String get old_phone => 'Old phone';

  @override
  String get code => 'Code';

  @override
  String get new_phone => 'New phone';

  @override
  String get submit_Code => 'Submit code';

  @override
  String get rate => 'Rate';

  @override
  String get send => 'Send';

  @override
  String get storeRated => 'You rated the store';

  @override
  String get profile => 'Profile';

  @override
  String get add_price => 'Add price';

  @override
  String get settings => 'Settings';

  @override
  String get language => 'Language';

  @override
  String get theme => 'Theme';

  @override
  String get theme_dark => 'Dark';

  @override
  String get theme_light => 'Light';

  @override
  String get theme_system => 'System';

  @override
  String get about_the_application => 'About the application';

  @override
  String get delete_account => 'Delete account';

  @override
  String get delete_account_warning =>
      'This action is irreversible. Your account will be deleted and you will be logged out. Enter your password to confirm.';

  @override
  String get account_deleted_successfully => 'Account deleted';

  @override
  String get introOrders =>
      'A list of orders placed on the platform to find the best offer from executors.';

  @override
  String get introStores => 'A list of companies selling finished products.';

  @override
  String get introAds =>
      'A list of ads for selling goods or providing mechanical engineering services.';

  @override
  String get introProfile => 'User profile.';

  @override
  String get change_artist_details => 'Change artist details';

  @override
  String get rating2 => 'Rating: ';

  @override
  String get filter => 'Filter';

  @override
  String get price_from => 'Price from: ';

  @override
  String get price_to => 'To: ';

  @override
  String get from => 'From';

  @override
  String get to => 'To';

  @override
  String get last_period => 'For the last period';

  @override
  String get apply => 'Apply';

  @override
  String get order2 => 'Order';

  @override
  String get to_create_an_ad_or_order => ' to create an ad or order';

  @override
  String get more_details => 'More details';

  @override
  String get exit => 'Exit';

  @override
  String get change_executor => 'Change executor';

  @override
  String get change_store => 'Change store';

  @override
  String get add_contact => 'Add contact';

  @override
  String get add_image => 'Add image';

  @override
  String get add_service => 'Add category service';

  @override
  String get add_order_category => 'Add order category';

  @override
  String get select => 'Select';

  @override
  String get contact_name => 'Contact name';

  @override
  String placed_projects(int count) {
    return 'Placed projects: $count';
  }

  @override
  String get customer2 => 'Customer: ';

  @override
  String get no_description => 'No description';

  @override
  String get customer => 'Customer';

  @override
  String get select_category => 'Select category';

  @override
  String get select_city => 'Select city';

  @override
  String get add_at_least_one_contact => 'Add at least one contact';

  @override
  String get contacts_are_not_fully_filled_out =>
      'Contacts are not fully filled out';

  @override
  String get add_at_least_one_service => 'Add at least one service';

  @override
  String get category_is_not_filled_out => 'Category is not filled out';

  @override
  String get type_is_not_specified => 'Type is not specified';

  @override
  String get bIN_is_not_filled => 'BIN/IIN is not filled';

  @override
  String get bIN_is_not_fully_filled => 'BIN/INN is not fully filled';

  @override
  String get bIN_maximum_12_digits => 'BIN/INN maximum 12 digits';

  @override
  String get work_time_is_not_filled => 'Work time is not filled';

  @override
  String get description_exceeds_1000_characters =>
      'Description exceeds 1000 characters';

  @override
  String get not_an_email => 'Not an email';

  @override
  String get email_is_empty => 'Email is empty';

  @override
  String get response_relevance_is_not_filled =>
      'Response relevance is not filled';

  @override
  String get name_is_empty => 'Name is empty';

  @override
  String get passwords_do_not_match => 'Passwords do not match';

  @override
  String get password_must_be_at_least_8_characters =>
      'Password must be at least 8 characters';

  @override
  String get password_is_empty => 'Password is empty';

  @override
  String get phone_number_is_empty => 'Phone number is empty';

  @override
  String get code_is_empty => 'Code is empty';

  @override
  String get code_is_6_characters => 'Code is 6 characters';

  @override
  String get fill_in_the_price => 'Fill in the price';

  @override
  String get header_is_empty => 'Header is empty';

  @override
  String get days_3 => '3 days';

  @override
  String get week => 'week';

  @override
  String get month => 'month';

  @override
  String get by_creation => 'By creation';

  @override
  String get by_date => 'By date';

  @override
  String get by_status => 'By status';

  @override
  String get by_category => 'By category';

  @override
  String get mobile_phone => 'Mobile phone';

  @override
  String get home_phone => 'Home phone';

  @override
  String get additional_data => 'Additional data';

  @override
  String get unknown_error => 'Unknown error';

  @override
  String get network_error =>
      'No connection to the server. Check your internet and try again';

  @override
  String get the_number_of_orders => 'The number of orders';

  @override
  String get city2 => 'City: ';

  @override
  String get bIN2 => 'BIN/IIN: ';

  @override
  String get no_price_list => 'No price list';

  @override
  String get price_list => 'Price list';

  @override
  String get write => 'Write';

  @override
  String get sort => 'Sort';

  @override
  String get contact => 'Contact';

  @override
  String get contacts => 'Contacts';

  @override
  String get failed_to_open_contact => 'Couldn\'t open contact';

  @override
  String get artist2 => 'Artist: ';

  @override
  String get address2 => 'Address: ';

  @override
  String get en => 'English';

  @override
  String get ru => 'Russian';

  @override
  String get kk => 'Kazakh';

  @override
  String get creating_an_service => 'Creating a service';

  @override
  String get create_service => 'Create service';

  @override
  String get service_category => 'Service category';

  @override
  String get order_category => 'Order category';

  @override
  String get period => 'Period';

  @override
  String months_count(num count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString months',
      one: '$countString month',
    );
    return '$_temp0';
  }

  @override
  String get activate_for_free => 'Activate for free';

  @override
  String get buy => 'Buy';

  @override
  String get subscriptionRequested =>
      'Subscription request created. It will be activated once the payment is confirmed.';

  @override
  String subscribed_for_months(num count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'You subscribed for $countString months',
      one: 'You subscribed for $countString month',
    );
    return '$_temp0';
  }

  @override
  String tenge_price(String amount) {
    return '$amount ₸';
  }

  @override
  String get last_3_days => 'Last 3 days';

  @override
  String get last_week => 'Last week';

  @override
  String get last_month => 'Last month';

  @override
  String get all_time => 'All time';

  @override
  String get form_error_bin_empty => 'BIN/IIN is not filled';

  @override
  String get form_error_bin_min => 'BIN/IIN is not fully filled';

  @override
  String get form_error_bin_max => 'BIN/IIN maximum 12 digits';

  @override
  String get form_error_date_offer_empty => 'Work time is not filled';

  @override
  String get form_error_description_empty => 'Description is empty';

  @override
  String get form_error_description_limit =>
      'Description exceeds 1000 characters';

  @override
  String get form_error_email_empty => 'Email is empty';

  @override
  String get form_error_email_invalid => 'Not a valid email';

  @override
  String get form_error_expired_at_empty => 'Response relevance is not filled';

  @override
  String get form_error_name_empty => 'Name is empty';

  @override
  String get form_error_password_empty => 'Password is empty';

  @override
  String get form_error_password_min =>
      'Password must be at least 8 characters';

  @override
  String get form_error_password_confirmation_not_match =>
      'Passwords do not match';

  @override
  String get form_error_phone_empty => 'Phone number is empty';

  @override
  String get form_error_phone_invalid => 'Phone number is incomplete';

  @override
  String get form_error_pincode_empty => 'Code is empty';

  @override
  String get form_error_pincode_min => 'Code must be 6 characters';

  @override
  String get form_error_price_empty => 'Fill in the price';

  @override
  String get form_error_title_empty => 'Title is empty';

  @override
  String get form_error_city_empty => 'Select city';

  @override
  String get form_error_company_type_empty => 'Select type';

  @override
  String get form_error_advert_category_empty => 'Select category';

  @override
  String get form_error_order_category_empty => 'Select category';

  @override
  String get form_error_services_empty => 'Add at least one service';

  @override
  String get my_reviews => 'My Reviews';

  @override
  String get no_reviews_yet => 'No reviews yet';

  @override
  String get reviews => 'Reviews';

  @override
  String get store_reviews => 'Store reviews';

  @override
  String get chat_unknown_companion => 'Unknown companion';

  @override
  String get chatDelete => 'Delete chat';

  @override
  String get chatDeleteTitle => 'Delete chat?';

  @override
  String get chatDeleteBody =>
      'The conversation disappears only for you. If the other person writes again, the chat comes back with the new messages.';

  @override
  String get orderCompleteTitle => 'Finish the work?';

  @override
  String get orderCompleteBody =>
      'The order becomes «Completed». This cannot be undone.';

  @override
  String get chatDeleted => 'Chat deleted';

  @override
  String get file_open_error => 'Could not open the file';

  @override
  String get file => 'File';

  @override
  String get photo => 'Photo';

  @override
  String get camera => 'Camera';

  @override
  String get userProfileTitle => 'Profile';

  @override
  String get userProfileNotFound => 'User not found';

  @override
  String get userProfileTabAdverts => 'Adverts';

  @override
  String get userProfileTabServices => 'Services';

  @override
  String get userProfileTabOrders => 'Orders';

  @override
  String get userProfileEmpty => 'Nothing here yet';

  @override
  String get userProfileRetry => 'Retry';

  @override
  String get userProfileLoadError => 'Failed to load';

  @override
  String userProfileCompletedOrders(int count) {
    return 'Completed orders: $count';
  }

  @override
  String userProfileMemberSince(String date) {
    return 'With us since $date';
  }

  @override
  String chatOrderGreeting(String order) {
    return 'Hello, I\'m writing about the order \"$order\"';
  }

  @override
  String subscriptionActiveUntil(String date) {
    return 'Subscription active until $date';
  }

  @override
  String get subscriptionActiveHint =>
      'Responding to orders, calls, chat and service adverts are available.';

  @override
  String get subscriptionInactive => 'Subscription is not active';

  @override
  String get subscriptionInactiveHint =>
      'Pick a period below. The subscription is enabled once the payment is confirmed.';

  @override
  String get subscriptionExecutorBenefitsTitle =>
      'What the executor subscription gives you';

  @override
  String get subscriptionStoreBenefitsTitle =>
      'What the store subscription gives you';

  @override
  String get subscriptionExecutorBenefit1Title => 'Responding to an order';

  @override
  String get subscriptionExecutorBenefit1Text =>
      'The “Offer services” button on an order works only with an active subscription.';

  @override
  String get subscriptionExecutorBenefit2Title => 'Calls and chat';

  @override
  String get subscriptionExecutorBenefit2Text =>
      'Calling the phone number and messaging the customer, the advert author and a user profile.';

  @override
  String get subscriptionExecutorBenefit3Title => 'Service adverts';

  @override
  String get subscriptionExecutorBenefit3Text =>
      'Creating and editing adverts of the “service” type.';

  @override
  String get subscriptionStoreBenefit1Title => 'Store in the catalogue';

  @override
  String get subscriptionStoreBenefit1Text =>
      'Without an active subscription the store is not shown in the metal rolling section.';

  @override
  String get subscriptionStoreBenefit2Title => 'Service adverts';

  @override
  String get subscriptionStoreBenefit2Text =>
      'Creating and editing adverts of the “service” type.';

  @override
  String get subscriptionChoosePeriod => 'Choose a period';

  @override
  String subscriptionPerMonth(String amount) {
    return '≈ $amount ₸ per month';
  }

  @override
  String subscriptionBadgeBest(String percent) {
    return '−$percent% per month';
  }

  @override
  String get subscriptionBadgeFree => 'Free';

  @override
  String get subscriptionFootnote =>
      'Subscriptions renew automatically until you cancel them in settings at least 24 hours before the period ends. Payment via manager is renewed manually.';

  @override
  String get subscriptionFootnoteIos =>
      'App Store subscriptions renew automatically until you cancel them in account settings at least 24 hours before the period ends. Payment via manager is renewed manually.';

  @override
  String get subscriptionFootnoteAndroid =>
      'Subscriptions renew automatically until you cancel them in store settings at least 24 hours before the period ends. Payment via manager is renewed manually.';

  @override
  String get paymentMethodAppStore => 'App Store';

  @override
  String get paymentMethodGooglePlay => 'Google';

  @override
  String paymentPayIn(String store) {
    return 'Pay in $store';
  }

  @override
  String get paymentOr => 'or';

  @override
  String paymentManagerRequest(String price) {
    return 'Request via manager · $price';
  }

  @override
  String get paymentCancelHintIos =>
      'Cancel anytime in iPhone Settings → Apple ID → Subscriptions.';

  @override
  String get paymentCancelHintAndroid =>
      'Cancel anytime in account settings → Payments & subscriptions.';

  @override
  String get subscriptionPaymentProcessing =>
      'Payment is being processed. The subscription will turn on within a minute.';

  @override
  String get subscriptionPurchaseFailed =>
      'Couldn\'t complete the subscription. Please try again.';

  @override
  String get subscriptionStoreUnavailable =>
      'The store isn\'t returning subscriptions right now. Purchase is temporarily unavailable.';

  @override
  String get subscriptionRestore => 'Restore purchases';

  @override
  String get subscriptionTerms => 'Subscription terms';

  @override
  String get subscriptionPlansEmpty => 'No plans available yet';

  @override
  String get subscriptionNoFaces =>
      'Subscriptions are available to executors and stores. Fill in your executor or store profile to pick a plan.';

  @override
  String cardDays(String days) {
    return '$days d.';
  }

  @override
  String get deadlineLabel => 'Deadline';

  @override
  String get offersLabel => 'Offers';

  @override
  String priceFromAmount(String amount) {
    return 'from $amount ₸';
  }

  @override
  String get sellerLabel => 'Seller';

  @override
  String get executorLabel => 'Executor';

  @override
  String get photosLabel => 'Photos';

  @override
  String get publishedLabel => 'Published';

  @override
  String get settingsGroupAppearance => 'Appearance';

  @override
  String get settingsGroupNotifications => 'Notifications';

  @override
  String get settingsGroupApp => 'Application';

  @override
  String get linkOpenError => 'Could not open the link';

  @override
  String get storeLabel => 'Store';

  @override
  String get addressLabel => 'Address';

  @override
  String get binLabel => 'BIN/IIN';

  @override
  String get typeLabel => 'Type';

  @override
  String get pricesLabel => 'Price lists';

  @override
  String get chipPrice => 'Price list';

  @override
  String get chipPhone => 'Phone';

  @override
  String get no_contacts_yet => 'No contacts listed';

  @override
  String get metricOrders => 'orders';

  @override
  String get metricRating => 'rating';

  @override
  String get metricServices => 'services';

  @override
  String get requisitesLabel => 'Details';

  @override
  String get writeMessage => 'Message';

  @override
  String get offersTitle => 'Offers';

  @override
  String get noOffersYet => 'No one has responded yet';

  @override
  String get offerExpired => 'Expired';

  @override
  String get commentLabel => 'Comment';

  @override
  String get conditionsLabel => 'Terms';

  @override
  String get executionDateLabel => 'Completion date';

  @override
  String get accountTab => 'Account';

  @override
  String get securityLabel => 'Security';

  @override
  String get changePhotoLabel => 'Change photo';

  @override
  String subscriptionUntil(String date) {
    return 'Subscription until $date';
  }

  @override
  String get subscriptionNone => 'No subscription';

  @override
  String showAllCount(String count) {
    return 'Show all $count';
  }

  @override
  String reviewsCount(String count) {
    return '$count reviews';
  }

  @override
  String get login_subtitle => 'Phone number and password';

  @override
  String get create_account => 'Create account';

  @override
  String get register_user_subtitle => 'A few fields and you can post orders';

  @override
  String get sms_code_title => 'SMS code';

  @override
  String code_sent_to(String phone) {
    return 'Sent to $phone';
  }

  @override
  String get change_number => 'Change number';

  @override
  String resend_code_in(String time) {
    return 'Send the code again in $time';
  }

  @override
  String get store_registration_subtitle =>
      'Your shop will appear in search for buyers in your city';

  @override
  String get executor_registration_subtitle =>
      'Customers will find you by services and city';

  @override
  String get map_point => 'Point on the map';

  @override
  String get store_location_hint =>
      'Buyers look for warehouses near them. We will read the coordinates once, when you submit the form.';

  @override
  String get change_store_subtitle =>
      'Buyers will see the changes in search and on your shop page right away';

  @override
  String get save_changes => 'Save';

  @override
  String get change_executor_subtitle =>
      'Customers will see the changes in contractor search and in your offers';

  @override
  String get change_phone_subtitle =>
      'We will send a code to the new number. Enter your current password to confirm';

  @override
  String get change_password_subtitle =>
      'Enter your current password and choose a new one';

  @override
  String get offerPriceTypeLabel => 'Price is for';

  @override
  String get offerPriceTotal => 'for the whole job';

  @override
  String get offerPricePerUnit => 'per unit';

  @override
  String get offer_create_title => 'Your offer';

  @override
  String get offer_create_subtitle =>
      'The customer will see the price, timing and comment and can choose you as the contractor';

  @override
  String get pushBannerTitle => 'Notifications are off';

  @override
  String get pushBannerText =>
      'Turn them on so you don\'t miss offers, messages and order status changes';

  @override
  String get pushBannerSystemText =>
      'Notifications are blocked in your phone settings. Allow them so you don\'t miss offers, messages and order status changes';

  @override
  String get pushBannerEnable => 'Turn on';

  @override
  String get pushBannerAllow => 'Allow';

  @override
  String get pushBannerOpenSettings => 'Open settings';

  @override
  String get viewMyOffer => 'Offer';

  @override
  String get alreadyResponded => 'You have already responded to this order';

  @override
  String get executor_location_hint =>
      'Customers look for contractors near them. We will read the coordinates once, when you submit the form.';

  @override
  String get form_error_contacts_empty => 'Add at least one contact';

  @override
  String get form_error_contacts_incomplete =>
      'Contacts are not fully filled out';

  @override
  String get fileDownloadFailed => 'Failed to download file';

  @override
  String metricOrdersCount(String count) {
    return '$count orders';
  }

  @override
  String metricOrdersCountDot(String count) {
    return '· $count orders';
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
      'Orders placed on the platform. Open a card, compare offers from executors with their price and lead time, and pick the best one.';

  @override
  String get aboutStoresText =>
      'Companies selling finished products: price lists, addresses, contacts and ratings.';

  @override
  String get aboutAdsText =>
      'The marketplace: ads for selling goods and offering mechanical engineering services.';

  @override
  String get aboutProfileText =>
      'Your details, your customer, executor and store roles, and order history.';

  @override
  String get aboutCreateTitle => 'The “+” button';

  @override
  String get aboutCreateText =>
      'Creates something new: an order to find executors, a service category, or an ad.';

  @override
  String get settingsGroupSupport => 'Support';

  @override
  String get supportTitle => 'Report a problem';

  @override
  String get supportIntro =>
      'Tell us what happened. The message goes to our support team, and we will reply here in the app.';

  @override
  String get supportDescriptionHint => 'What were you doing and what happened?';

  @override
  String get supportAttach => 'Screenshots (up to 3)';

  @override
  String get supportSubmit => 'Send';

  @override
  String get supportSentTitle => 'Thanks, we got it';

  @override
  String get supportSentBody =>
      'Our support team will read your message and reply in the app. You will get a push notification.';

  @override
  String get supportSentDone => 'Done';

  @override
  String get supportTicketsTitle => 'My requests';

  @override
  String get supportTicketsEmpty => 'You have no requests yet';

  @override
  String get supportReplyLabel => 'Support reply';

  @override
  String get supportStatusOpen => 'Open';

  @override
  String get supportStatusAnswered => 'Answered';

  @override
  String get supportStatusClosed => 'Closed';

  @override
  String get safetyReport => 'Report';

  @override
  String get safetyReportHint => 'Moderators review reports within 24 hours';

  @override
  String get safetyBlock => 'Block';

  @override
  String get safetyBlockHint =>
      'Neither of you will be able to message or respond to each other';

  @override
  String get safetyReportTitle => 'What\'s wrong?';

  @override
  String get safetyReasonSpam => 'Spam or advertising';

  @override
  String get safetyReasonAbuse => 'Insults, threats or harassment';

  @override
  String get safetyReasonInappropriate => 'Objectionable content';

  @override
  String get safetyReasonFake => 'Fake profile or scam';

  @override
  String get safetyReasonOther => 'Something else';

  @override
  String get safetyReasonRequired => 'Choose a reason';

  @override
  String get safetyCommentHint => 'What happened — optional';

  @override
  String get safetyReportSubmit => 'Send report';

  @override
  String get safetyReportSent =>
      'Report sent. We will review it within 24 hours';

  @override
  String get safetyBlockTitle => 'Block this user?';

  @override
  String get safetyBlockBody =>
      'Neither of you will be able to message the other or respond to each other\'s orders. You can unblock them in Settings.';

  @override
  String get safetyBlockDone => 'User blocked';

  @override
  String get safetyUnblockDone => 'User unblocked';

  @override
  String get safetyBlockedTitle => 'Blocked users';

  @override
  String get safetyBlockedEmpty => 'You haven\'t blocked anyone';

  @override
  String get safetyUnblock => 'Unblock';

  @override
  String get safetyBlockedContactHint => 'You have blocked this user';

  @override
  String supportMinLength(int count) {
    return 'At least $count characters';
  }

  @override
  String get filter_with_photo => 'With photo only';

  @override
  String get filter_without_offers => 'No offers yet';

  @override
  String get filter_budget => 'Budget';

  @override
  String get filter_max_days => 'Deadline up to, days';

  @override
  String get filter_rating_min => 'Rating from';

  @override
  String get filter_store_name => 'Store name';

  @override
  String get filter_search_hint => 'Title or description';

  @override
  String get filter_reset => 'Reset';

  @override
  String get sort_direction => 'Direction';

  @override
  String get sort_desc => 'Descending';

  @override
  String get sort_asc => 'Ascending';

  @override
  String get sort_newest => 'Newest first';

  @override
  String get sort_oldest => 'Oldest first';

  @override
  String get sort_cheap => 'Cheapest first';

  @override
  String get sort_expensive => 'Most expensive first';

  @override
  String get sort_by_rating => 'By rating';

  @override
  String get sort_by_name => 'By name';

  @override
  String get by_price => 'By budget';

  @override
  String get by_deadline => 'By deadline';

  @override
  String category_all_in(String name) {
    return 'All in «$name»';
  }

  @override
  String get category_nothing_found => 'Nothing found';

  @override
  String get choose_services => 'Choose services';

  @override
  String select_count(int count) {
    return 'Select ($count)';
  }

  @override
  String subscriptionTrialBadge(String period) {
    return '$period free';
  }

  @override
  String subscriptionTrialTerms(String period, String price) {
    return 'First $period free, then $price. You will only be charged if you don\'t cancel before the trial ends.';
  }

  @override
  String get subscriptionTryFree => 'Try for free';

  @override
  String subscriptionThen(String price) {
    return 'then $price';
  }

  @override
  String get serviceCategories => 'Service categories';

  @override
  String get form_error_categories_empty => 'Select at least one category';

  @override
  String get phoneLabel => 'Phone';

  @override
  String get phoneSignInHint => 'Sign in to see the number';

  @override
  String get phoneSubscriptionHint =>
      'The number opens with an executor subscription';

  @override
  String get blockedByMeHint => 'You have blocked this user';

  @override
  String get blockedMeHint => 'This user has restricted contact with you';

  @override
  String get priceTenge => 'Price, ₸';

  @override
  String app_version(String version) {
    return 'Version $version';
  }

  @override
  String get deleteListingTitle => 'Delete this listing?';

  @override
  String get deleteListingBody =>
      'It will be moved to the archive. This cannot be undone.';

  @override
  String get server_error => 'Server error. Please try again later';

  @override
  String get session_expired => 'Session expired, please sign in again';

  @override
  String get unsavedTitle => 'Leave without saving?';

  @override
  String get unsavedBody => 'The data you entered will be lost.';

  @override
  String get unsavedLeave => 'Leave';

  @override
  String get listEmpty => 'Nothing here yet';

  @override
  String get myOrdersEmpty =>
      'You have no orders yet. Tap “+” below to create your first one.';

  @override
  String get respondedEmpty =>
      'You haven’t responded to any orders yet. Find one in the Orders tab.';

  @override
  String get tapToRetry => 'Not sent, tap to retry';

  @override
  String get storeAdverts => 'Store listings';

  @override
  String get recoveryPhoneSubtitle =>
      'Enter the phone number your account is registered to — we will text you a code.';

  @override
  String recoveryCodeSubtitle(String phone) {
    return 'The code was sent to $phone. Enter it and choose a new password.';
  }
}
