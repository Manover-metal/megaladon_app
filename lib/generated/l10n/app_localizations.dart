import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_kk.dart';
import 'app_localizations_ru.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
      : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegates.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
    delegate,
    ...GlobalMaterialLocalizations.delegates,
  ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('kk'),
    Locale('ru')
  ];

  /// No description provided for @advertStatusModerate.
  ///
  /// In en, this message translates to:
  /// **'Under review'**
  String get advertStatusModerate;

  /// No description provided for @advertStatusRejected.
  ///
  /// In en, this message translates to:
  /// **'Rejected'**
  String get advertStatusRejected;

  /// No description provided for @advertModerateTitle.
  ///
  /// In en, this message translates to:
  /// **'Listing is under review'**
  String get advertModerateTitle;

  /// No description provided for @advertModerateHint.
  ///
  /// In en, this message translates to:
  /// **'It will appear on the marketplace after moderation, usually within 24 hours.'**
  String get advertModerateHint;

  /// No description provided for @advertRejectedTitle.
  ///
  /// In en, this message translates to:
  /// **'Listing rejected'**
  String get advertRejectedTitle;

  /// No description provided for @advertRejectedReason.
  ///
  /// In en, this message translates to:
  /// **'Reason: {reason}. Edit the listing and save it to send it for review again.'**
  String advertRejectedReason(String reason);

  /// No description provided for @advertRejectedHint.
  ///
  /// In en, this message translates to:
  /// **'Edit the listing and save it to send it for review again.'**
  String get advertRejectedHint;

  /// No description provided for @pushNotificationsTitle.
  ///
  /// In en, this message translates to:
  /// **'Push notifications'**
  String get pushNotificationsTitle;

  /// No description provided for @pushNotificationsOn.
  ///
  /// In en, this message translates to:
  /// **'Notifications enabled'**
  String get pushNotificationsOn;

  /// No description provided for @pushNotificationsOff.
  ///
  /// In en, this message translates to:
  /// **'Notifications disabled'**
  String get pushNotificationsOff;

  /// No description provided for @pushNotificationsLoading.
  ///
  /// In en, this message translates to:
  /// **'Loading…'**
  String get pushNotificationsLoading;

  /// No description provided for @pushNotificationsLoadError.
  ///
  /// In en, this message translates to:
  /// **'Failed to load status'**
  String get pushNotificationsLoadError;

  /// No description provided for @retry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get retry;

  /// No description provided for @main_screen.
  ///
  /// In en, this message translates to:
  /// **'Main'**
  String get main_screen;

  /// No description provided for @element.
  ///
  /// In en, this message translates to:
  /// **'Element'**
  String get element;

  /// No description provided for @project.
  ///
  /// In en, this message translates to:
  /// **'Project'**
  String get project;

  /// No description provided for @product.
  ///
  /// In en, this message translates to:
  /// **'Product'**
  String get product;

  /// No description provided for @category.
  ///
  /// In en, this message translates to:
  /// **'Category'**
  String get category;

  /// No description provided for @create.
  ///
  /// In en, this message translates to:
  /// **'Create'**
  String get create;

  /// No description provided for @update.
  ///
  /// In en, this message translates to:
  /// **'Update'**
  String get update;

  /// No description provided for @add_title.
  ///
  /// In en, this message translates to:
  /// **'Add'**
  String get add_title;

  /// No description provided for @create_title.
  ///
  /// In en, this message translates to:
  /// **'Create'**
  String get create_title;

  /// No description provided for @name_field.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get name_field;

  /// No description provided for @description_field.
  ///
  /// In en, this message translates to:
  /// **'Description'**
  String get description_field;

  /// No description provided for @type.
  ///
  /// In en, this message translates to:
  /// **'Type'**
  String get type;

  /// No description provided for @edit.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get edit;

  /// No description provided for @edit_profile.
  ///
  /// In en, this message translates to:
  /// **'Edit profile'**
  String get edit_profile;

  /// No description provided for @delete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get delete;

  /// No description provided for @copy.
  ///
  /// In en, this message translates to:
  /// **'Copy'**
  String get copy;

  /// No description provided for @cut.
  ///
  /// In en, this message translates to:
  /// **'Cut'**
  String get cut;

  /// No description provided for @orders.
  ///
  /// In en, this message translates to:
  /// **'Orders'**
  String get orders;

  /// No description provided for @theshops.
  ///
  /// In en, this message translates to:
  /// **'Rolled metal'**
  String get theshops;

  /// No description provided for @tabOrders.
  ///
  /// In en, this message translates to:
  /// **'Orders'**
  String get tabOrders;

  /// No description provided for @tabStores.
  ///
  /// In en, this message translates to:
  /// **'Metal'**
  String get tabStores;

  /// No description provided for @tabAds.
  ///
  /// In en, this message translates to:
  /// **'Ads'**
  String get tabAds;

  /// No description provided for @tabProfile.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get tabProfile;

  /// No description provided for @all.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get all;

  /// No description provided for @active.
  ///
  /// In en, this message translates to:
  /// **'Active'**
  String get active;

  /// No description provided for @moderate.
  ///
  /// In en, this message translates to:
  /// **'On moderation'**
  String get moderate;

  /// No description provided for @completed.
  ///
  /// In en, this message translates to:
  /// **'Completed'**
  String get completed;

  /// No description provided for @status.
  ///
  /// In en, this message translates to:
  /// **'Status'**
  String get status;

  /// No description provided for @in_rocessing.
  ///
  /// In en, this message translates to:
  /// **'In rocessing'**
  String get in_rocessing;

  /// No description provided for @in_work.
  ///
  /// In en, this message translates to:
  /// **'In work'**
  String get in_work;

  /// No description provided for @archive.
  ///
  /// In en, this message translates to:
  /// **'Archive'**
  String get archive;

  /// No description provided for @field_of_activity.
  ///
  /// In en, this message translates to:
  /// **'Field of activity'**
  String get field_of_activity;

  /// No description provided for @rating.
  ///
  /// In en, this message translates to:
  /// **'Rating '**
  String get rating;

  /// No description provided for @noRatings.
  ///
  /// In en, this message translates to:
  /// **'No ratings'**
  String get noRatings;

  /// No description provided for @comment_optional.
  ///
  /// In en, this message translates to:
  /// **'Comment (optional)'**
  String get comment_optional;

  /// No description provided for @location.
  ///
  /// In en, this message translates to:
  /// **'City'**
  String get location;

  /// No description provided for @create_an_order.
  ///
  /// In en, this message translates to:
  /// **'Create an order'**
  String get create_an_order;

  /// No description provided for @select_a_category.
  ///
  /// In en, this message translates to:
  /// **'Select a category'**
  String get select_a_category;

  /// No description provided for @job_title.
  ///
  /// In en, this message translates to:
  /// **'Job title'**
  String get job_title;

  /// No description provided for @description_of_work.
  ///
  /// In en, this message translates to:
  /// **'Description of work'**
  String get description_of_work;

  /// No description provided for @choose_city.
  ///
  /// In en, this message translates to:
  /// **'Choose city'**
  String get choose_city;

  /// No description provided for @city_selection_title.
  ///
  /// In en, this message translates to:
  /// **'Select a city'**
  String get city_selection_title;

  /// No description provided for @company_type_selection_title.
  ///
  /// In en, this message translates to:
  /// **'Select a type'**
  String get company_type_selection_title;

  /// No description provided for @search.
  ///
  /// In en, this message translates to:
  /// **'Search'**
  String get search;

  /// No description provided for @desired_budget.
  ///
  /// In en, this message translates to:
  /// **'Desired budget (optional)'**
  String get desired_budget;

  /// No description provided for @execution_days_label.
  ///
  /// In en, this message translates to:
  /// **'Execution period (in days)'**
  String get execution_days_label;

  /// No description provided for @form_error_execution_days_empty.
  ///
  /// In en, this message translates to:
  /// **'Specify the execution period in days'**
  String get form_error_execution_days_empty;

  /// No description provided for @allowed_budget.
  ///
  /// In en, this message translates to:
  /// **'Allowed budget (optional)'**
  String get allowed_budget;

  /// No description provided for @attach_files.
  ///
  /// In en, this message translates to:
  /// **'Attach files'**
  String get attach_files;

  /// No description provided for @add_file.
  ///
  /// In en, this message translates to:
  /// **'Add file'**
  String get add_file;

  /// No description provided for @create_order.
  ///
  /// In en, this message translates to:
  /// **'Create order'**
  String get create_order;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @creating_an_ad.
  ///
  /// In en, this message translates to:
  /// **'Creating an ad'**
  String get creating_an_ad;

  /// No description provided for @headline.
  ///
  /// In en, this message translates to:
  /// **'Headline'**
  String get headline;

  /// No description provided for @description_of_your_offer.
  ///
  /// In en, this message translates to:
  /// **'Description of your offer'**
  String get description_of_your_offer;

  /// No description provided for @price.
  ///
  /// In en, this message translates to:
  /// **'Price'**
  String get price;

  /// No description provided for @create_ad.
  ///
  /// In en, this message translates to:
  /// **'Create ad'**
  String get create_ad;

  /// No description provided for @name.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get name;

  /// No description provided for @telephone.
  ///
  /// In en, this message translates to:
  /// **'Telephone'**
  String get telephone;

  /// No description provided for @artist_data.
  ///
  /// In en, this message translates to:
  /// **'Artist data'**
  String get artist_data;

  /// No description provided for @organization.
  ///
  /// In en, this message translates to:
  /// **'Name organization'**
  String get organization;

  /// No description provided for @address.
  ///
  /// In en, this message translates to:
  /// **'Address'**
  String get address;

  /// No description provided for @services.
  ///
  /// In en, this message translates to:
  /// **'Services'**
  String get services;

  /// No description provided for @service.
  ///
  /// In en, this message translates to:
  /// **'Service'**
  String get service;

  /// No description provided for @subscription.
  ///
  /// In en, this message translates to:
  /// **'Subscription'**
  String get subscription;

  /// No description provided for @subscriptions.
  ///
  /// In en, this message translates to:
  /// **'Subscriptions'**
  String get subscriptions;

  /// No description provided for @store_data.
  ///
  /// In en, this message translates to:
  /// **'Store data'**
  String get store_data;

  /// No description provided for @description.
  ///
  /// In en, this message translates to:
  /// **'Description'**
  String get description;

  /// No description provided for @email.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get email;

  /// No description provided for @website.
  ///
  /// In en, this message translates to:
  /// **'Website'**
  String get website;

  /// No description provided for @price_lists.
  ///
  /// In en, this message translates to:
  /// **'Price lists'**
  String get price_lists;

  /// No description provided for @authorization.
  ///
  /// In en, this message translates to:
  /// **'Authorization'**
  String get authorization;

  /// No description provided for @your_phone_number.
  ///
  /// In en, this message translates to:
  /// **'Your phone number'**
  String get your_phone_number;

  /// No description provided for @your_password.
  ///
  /// In en, this message translates to:
  /// **'Your password'**
  String get your_password;

  /// No description provided for @forgot_your_password.
  ///
  /// In en, this message translates to:
  /// **'Forgot your password ?'**
  String get forgot_your_password;

  /// No description provided for @sign_in.
  ///
  /// In en, this message translates to:
  /// **'Sign in'**
  String get sign_in;

  /// No description provided for @you_need_to_log_into_the_application.
  ///
  /// In en, this message translates to:
  /// **'You need to log into the application{suffix}'**
  String you_need_to_log_into_the_application(String suffix);

  /// No description provided for @registration.
  ///
  /// In en, this message translates to:
  /// **'Registration'**
  String get registration;

  /// No description provided for @continueAction.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get continueAction;

  /// No description provided for @for_this_request_ended.
  ///
  /// In en, this message translates to:
  /// **' for this request ended'**
  String get for_this_request_ended;

  /// No description provided for @what_is_your_name.
  ///
  /// In en, this message translates to:
  /// **'What is your name'**
  String get what_is_your_name;

  /// No description provided for @choose_password.
  ///
  /// In en, this message translates to:
  /// **'Choose password'**
  String get choose_password;

  /// No description provided for @confirm_the_password.
  ///
  /// In en, this message translates to:
  /// **'Confirm the password'**
  String get confirm_the_password;

  /// No description provided for @register.
  ///
  /// In en, this message translates to:
  /// **'Register'**
  String get register;

  /// No description provided for @registerAsExecutor.
  ///
  /// In en, this message translates to:
  /// **'Register as Executor'**
  String get registerAsExecutor;

  /// No description provided for @ad.
  ///
  /// In en, this message translates to:
  /// **'Ad'**
  String get ad;

  /// No description provided for @no_attached_files.
  ///
  /// In en, this message translates to:
  /// **'No attached files'**
  String get no_attached_files;

  /// No description provided for @attached_files.
  ///
  /// In en, this message translates to:
  /// **'Attached files'**
  String get attached_files;

  /// No description provided for @price_up_to.
  ///
  /// In en, this message translates to:
  /// **'Price: up to '**
  String get price_up_to;

  /// No description provided for @priceUpToAmount.
  ///
  /// In en, this message translates to:
  /// **'Price: up to {amount} ₸'**
  String priceUpToAmount(String amount);

  /// No description provided for @priceAmount.
  ///
  /// In en, this message translates to:
  /// **'{amount} ₸'**
  String priceAmount(String amount);

  /// No description provided for @call.
  ///
  /// In en, this message translates to:
  /// **'Call'**
  String get call;

  /// No description provided for @ask_a_question_in_the_chat.
  ///
  /// In en, this message translates to:
  /// **'Ask a question in the chat'**
  String get ask_a_question_in_the_chat;

  /// No description provided for @chat_companion_deleted.
  ///
  /// In en, this message translates to:
  /// **'The user has deleted their account'**
  String get chat_companion_deleted;

  /// No description provided for @my_announcement.
  ///
  /// In en, this message translates to:
  /// **'My announcements'**
  String get my_announcement;

  /// No description provided for @ads.
  ///
  /// In en, this message translates to:
  /// **'Ads'**
  String get ads;

  /// No description provided for @marketplace.
  ///
  /// In en, this message translates to:
  /// **'Marketplace'**
  String get marketplace;

  /// No description provided for @artist_registration.
  ///
  /// In en, this message translates to:
  /// **'Artist registration'**
  String get artist_registration;

  /// No description provided for @bIN.
  ///
  /// In en, this message translates to:
  /// **'BIN/IIN'**
  String get bIN;

  /// No description provided for @full_address.
  ///
  /// In en, this message translates to:
  /// **'Full address'**
  String get full_address;

  /// No description provided for @by_clicking_on_the_Continue_button_you_accept.
  ///
  /// In en, this message translates to:
  /// **'By continuing, you accept '**
  String get by_clicking_on_the_Continue_button_you_accept;

  /// No description provided for @user_Agreement_Terms.
  ///
  /// In en, this message translates to:
  /// **'user agreement terms'**
  String get user_Agreement_Terms;

  /// No description provided for @privacy_policy.
  ///
  /// In en, this message translates to:
  /// **'Privacy policy'**
  String get privacy_policy;

  /// No description provided for @user_agreement.
  ///
  /// In en, this message translates to:
  /// **'User agreement'**
  String get user_agreement;

  /// No description provided for @shop_registration.
  ///
  /// In en, this message translates to:
  /// **'Shop registration'**
  String get shop_registration;

  /// No description provided for @names.
  ///
  /// In en, this message translates to:
  /// **'Names'**
  String get names;

  /// No description provided for @type_of_business.
  ///
  /// In en, this message translates to:
  /// **'Type of business'**
  String get type_of_business;

  /// No description provided for @city.
  ///
  /// In en, this message translates to:
  /// **'City'**
  String get city;

  /// No description provided for @password_recovery.
  ///
  /// In en, this message translates to:
  /// **'Password recovery'**
  String get password_recovery;

  /// No description provided for @send_password.
  ///
  /// In en, this message translates to:
  /// **'Send password'**
  String get send_password;

  /// No description provided for @change_password.
  ///
  /// In en, this message translates to:
  /// **'Change password'**
  String get change_password;

  /// No description provided for @enter_6digit_code_from_SMS.
  ///
  /// In en, this message translates to:
  /// **'Enter 6-digit code from SMS'**
  String get enter_6digit_code_from_SMS;

  /// No description provided for @confirm.
  ///
  /// In en, this message translates to:
  /// **'Confirm'**
  String get confirm;

  /// No description provided for @send_code_again.
  ///
  /// In en, this message translates to:
  /// **'Send code again'**
  String get send_code_again;

  /// No description provided for @code_sent_again.
  ///
  /// In en, this message translates to:
  /// **'Code sent again'**
  String get code_sent_again;

  /// No description provided for @send_the_code.
  ///
  /// In en, this message translates to:
  /// **'Send the code'**
  String get send_the_code;

  /// No description provided for @reset_password.
  ///
  /// In en, this message translates to:
  /// **'Reset password'**
  String get reset_password;

  /// No description provided for @chat.
  ///
  /// In en, this message translates to:
  /// **'Chat'**
  String get chat;

  /// No description provided for @noMessagesInChat.
  ///
  /// In en, this message translates to:
  /// **'No messages in this chat yet'**
  String get noMessagesInChat;

  /// No description provided for @chats.
  ///
  /// In en, this message translates to:
  /// **'Chats'**
  String get chats;

  /// No description provided for @executor.
  ///
  /// In en, this message translates to:
  /// **'Executor: '**
  String get executor;

  /// No description provided for @additional_Phone.
  ///
  /// In en, this message translates to:
  /// **'Additional phone'**
  String get additional_Phone;

  /// No description provided for @edit_ad.
  ///
  /// In en, this message translates to:
  /// **'Edit ad'**
  String get edit_ad;

  /// No description provided for @editService.
  ///
  /// In en, this message translates to:
  /// **'Edit service'**
  String get editService;

  /// No description provided for @response_to_order.
  ///
  /// In en, this message translates to:
  /// **'Response to order №'**
  String get response_to_order;

  /// No description provided for @responseToOrderId.
  ///
  /// In en, this message translates to:
  /// **'Response to order №{id}'**
  String responseToOrderId(String id);

  /// No description provided for @responseSent.
  ///
  /// In en, this message translates to:
  /// **'Response sent'**
  String get responseSent;

  /// No description provided for @actual_until.
  ///
  /// In en, this message translates to:
  /// **'Actual until'**
  String get actual_until;

  /// No description provided for @time_to_work.
  ///
  /// In en, this message translates to:
  /// **'Time to work'**
  String get time_to_work;

  /// No description provided for @respond.
  ///
  /// In en, this message translates to:
  /// **'Respond'**
  String get respond;

  /// No description provided for @header.
  ///
  /// In en, this message translates to:
  /// **'Header'**
  String get header;

  /// No description provided for @change_order.
  ///
  /// In en, this message translates to:
  /// **'Change order'**
  String get change_order;

  /// No description provided for @artists_suggestion.
  ///
  /// In en, this message translates to:
  /// **'Suggestion'**
  String get artists_suggestion;

  /// No description provided for @price2.
  ///
  /// In en, this message translates to:
  /// **'Price: '**
  String get price2;

  /// No description provided for @terms.
  ///
  /// In en, this message translates to:
  /// **'Terms: '**
  String get terms;

  /// No description provided for @createChat.
  ///
  /// In en, this message translates to:
  /// **'Create chat'**
  String get createChat;

  /// No description provided for @location2.
  ///
  /// In en, this message translates to:
  /// **'City: '**
  String get location2;

  /// No description provided for @description2.
  ///
  /// In en, this message translates to:
  /// **'Description: '**
  String get description2;

  /// No description provided for @executorSuggestedPrice.
  ///
  /// In en, this message translates to:
  /// **'Executor\'s suggested price: '**
  String get executorSuggestedPrice;

  /// No description provided for @executionDate.
  ///
  /// In en, this message translates to:
  /// **'Execution date: '**
  String get executionDate;

  /// No description provided for @cityName.
  ///
  /// In en, this message translates to:
  /// **'city {name}'**
  String cityName(String name);

  /// No description provided for @set_as_executor.
  ///
  /// In en, this message translates to:
  /// **'Assign'**
  String get set_as_executor;

  /// No description provided for @order.
  ///
  /// In en, this message translates to:
  /// **'Order №'**
  String get order;

  /// No description provided for @orderWithId.
  ///
  /// In en, this message translates to:
  /// **'Order №{id}'**
  String orderWithId(String id);

  /// No description provided for @desired_budget_up_to.
  ///
  /// In en, this message translates to:
  /// **'Desired budget: up to '**
  String get desired_budget_up_to;

  /// No description provided for @desiredBudgetUpToAmount.
  ///
  /// In en, this message translates to:
  /// **'Desired budget: up to {amount} ₸'**
  String desiredBudgetUpToAmount(String amount);

  /// No description provided for @executionDaysValue.
  ///
  /// In en, this message translates to:
  /// **'Execution period: {days} days'**
  String executionDaysValue(String days);

  /// No description provided for @valid_to.
  ///
  /// In en, this message translates to:
  /// **'Valid to: '**
  String get valid_to;

  /// No description provided for @validToAmount.
  ///
  /// In en, this message translates to:
  /// **'Valid to: {amount} ₸'**
  String validToAmount(String amount);

  /// No description provided for @offer_services.
  ///
  /// In en, this message translates to:
  /// **'Offer services'**
  String get offer_services;

  /// No description provided for @respond_requires_auth_and_executor.
  ///
  /// In en, this message translates to:
  /// **'To respond, log in or sign up and become an executor'**
  String get respond_requires_auth_and_executor;

  /// No description provided for @respond_requires_executor.
  ///
  /// In en, this message translates to:
  /// **'To respond, you need to become an executor'**
  String get respond_requires_executor;

  /// No description provided for @respond_requires_subscription.
  ///
  /// In en, this message translates to:
  /// **'Responding and chatting with the customer require an executor subscription'**
  String get respond_requires_subscription;

  /// No description provided for @contact_requires_subscription.
  ///
  /// In en, this message translates to:
  /// **'Calling and chatting require an executor subscription'**
  String get contact_requires_subscription;

  /// No description provided for @discuss_in_chat.
  ///
  /// In en, this message translates to:
  /// **'Discuss in chat'**
  String get discuss_in_chat;

  /// No description provided for @offers.
  ///
  /// In en, this message translates to:
  /// **'Offers: '**
  String get offers;

  /// No description provided for @offersCount.
  ///
  /// In en, this message translates to:
  /// **'Offers ({count} new)'**
  String offersCount(String count);

  /// No description provided for @offersWithCount.
  ///
  /// In en, this message translates to:
  /// **'Offers: {count}'**
  String offersWithCount(String count);

  /// No description provided for @discuss_in_chat2.
  ///
  /// In en, this message translates to:
  /// **'Discuss in chat (5 new)'**
  String get discuss_in_chat2;

  /// No description provided for @to_finish_work.
  ///
  /// In en, this message translates to:
  /// **'To finish work'**
  String get to_finish_work;

  /// No description provided for @my_orders.
  ///
  /// In en, this message translates to:
  /// **'My orders'**
  String get my_orders;

  /// No description provided for @as_a_user.
  ///
  /// In en, this message translates to:
  /// **'As a user'**
  String get as_a_user;

  /// No description provided for @as_a_executor.
  ///
  /// In en, this message translates to:
  /// **'As an executor'**
  String get as_a_executor;

  /// No description provided for @asAStore.
  ///
  /// In en, this message translates to:
  /// **'As a store'**
  String get asAStore;

  /// No description provided for @feedback_on_order.
  ///
  /// In en, this message translates to:
  /// **'Feedback on order'**
  String get feedback_on_order;

  /// No description provided for @feedbackOnOrderId.
  ///
  /// In en, this message translates to:
  /// **'Feedback on order №{id}'**
  String feedbackOnOrderId(String id);

  /// No description provided for @leave_feedback.
  ///
  /// In en, this message translates to:
  /// **'Leave feedback'**
  String get leave_feedback;

  /// No description provided for @back.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get back;

  /// No description provided for @password_changed_successfully.
  ///
  /// In en, this message translates to:
  /// **'Password changed successfully'**
  String get password_changed_successfully;

  /// No description provided for @phone_number_changed_successfully.
  ///
  /// In en, this message translates to:
  /// **'Phone number changed successfully'**
  String get phone_number_changed_successfully;

  /// No description provided for @change_phone_number.
  ///
  /// In en, this message translates to:
  /// **'Change phone number'**
  String get change_phone_number;

  /// No description provided for @old_phone.
  ///
  /// In en, this message translates to:
  /// **'Old phone'**
  String get old_phone;

  /// No description provided for @code.
  ///
  /// In en, this message translates to:
  /// **'Code'**
  String get code;

  /// No description provided for @new_phone.
  ///
  /// In en, this message translates to:
  /// **'New phone'**
  String get new_phone;

  /// No description provided for @submit_Code.
  ///
  /// In en, this message translates to:
  /// **'Submit code'**
  String get submit_Code;

  /// No description provided for @rate.
  ///
  /// In en, this message translates to:
  /// **'Rate'**
  String get rate;

  /// No description provided for @send.
  ///
  /// In en, this message translates to:
  /// **'Send'**
  String get send;

  /// No description provided for @storeRated.
  ///
  /// In en, this message translates to:
  /// **'You rated the store'**
  String get storeRated;

  /// No description provided for @profile.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get profile;

  /// No description provided for @add_price.
  ///
  /// In en, this message translates to:
  /// **'Add price'**
  String get add_price;

  /// No description provided for @settings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settings;

  /// No description provided for @language.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get language;

  /// No description provided for @theme.
  ///
  /// In en, this message translates to:
  /// **'Theme'**
  String get theme;

  /// No description provided for @theme_dark.
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get theme_dark;

  /// No description provided for @theme_light.
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get theme_light;

  /// No description provided for @theme_system.
  ///
  /// In en, this message translates to:
  /// **'System'**
  String get theme_system;

  /// No description provided for @about_the_application.
  ///
  /// In en, this message translates to:
  /// **'About the application'**
  String get about_the_application;

  /// No description provided for @delete_account.
  ///
  /// In en, this message translates to:
  /// **'Delete account'**
  String get delete_account;

  /// No description provided for @delete_account_warning.
  ///
  /// In en, this message translates to:
  /// **'This action is irreversible. Your account will be deleted and you will be logged out. Enter your password to confirm.'**
  String get delete_account_warning;

  /// No description provided for @account_deleted_successfully.
  ///
  /// In en, this message translates to:
  /// **'Account deleted'**
  String get account_deleted_successfully;

  /// No description provided for @introOrders.
  ///
  /// In en, this message translates to:
  /// **'A list of orders placed on the platform to find the best offer from executors.'**
  String get introOrders;

  /// No description provided for @introStores.
  ///
  /// In en, this message translates to:
  /// **'A list of companies selling finished products.'**
  String get introStores;

  /// No description provided for @introAds.
  ///
  /// In en, this message translates to:
  /// **'A list of ads for selling goods or providing mechanical engineering services.'**
  String get introAds;

  /// No description provided for @introProfile.
  ///
  /// In en, this message translates to:
  /// **'User profile.'**
  String get introProfile;

  /// No description provided for @change_artist_details.
  ///
  /// In en, this message translates to:
  /// **'Change artist details'**
  String get change_artist_details;

  /// No description provided for @rating2.
  ///
  /// In en, this message translates to:
  /// **'Rating: '**
  String get rating2;

  /// No description provided for @filter.
  ///
  /// In en, this message translates to:
  /// **'Filter'**
  String get filter;

  /// No description provided for @price_from.
  ///
  /// In en, this message translates to:
  /// **'Price from: '**
  String get price_from;

  /// No description provided for @price_to.
  ///
  /// In en, this message translates to:
  /// **'To: '**
  String get price_to;

  /// No description provided for @from.
  ///
  /// In en, this message translates to:
  /// **'From'**
  String get from;

  /// No description provided for @to.
  ///
  /// In en, this message translates to:
  /// **'To'**
  String get to;

  /// No description provided for @last_period.
  ///
  /// In en, this message translates to:
  /// **'For the last period'**
  String get last_period;

  /// No description provided for @apply.
  ///
  /// In en, this message translates to:
  /// **'Apply'**
  String get apply;

  /// No description provided for @order2.
  ///
  /// In en, this message translates to:
  /// **'Order'**
  String get order2;

  /// No description provided for @to_create_an_ad_or_order.
  ///
  /// In en, this message translates to:
  /// **' to create an ad or order'**
  String get to_create_an_ad_or_order;

  /// No description provided for @more_details.
  ///
  /// In en, this message translates to:
  /// **'More details'**
  String get more_details;

  /// No description provided for @exit.
  ///
  /// In en, this message translates to:
  /// **'Exit'**
  String get exit;

  /// No description provided for @change_executor.
  ///
  /// In en, this message translates to:
  /// **'Change executor'**
  String get change_executor;

  /// No description provided for @change_store.
  ///
  /// In en, this message translates to:
  /// **'Change store'**
  String get change_store;

  /// No description provided for @add_contact.
  ///
  /// In en, this message translates to:
  /// **'Add contact'**
  String get add_contact;

  /// No description provided for @add_image.
  ///
  /// In en, this message translates to:
  /// **'Add image'**
  String get add_image;

  /// No description provided for @add_service.
  ///
  /// In en, this message translates to:
  /// **'Add category service'**
  String get add_service;

  /// No description provided for @add_order_category.
  ///
  /// In en, this message translates to:
  /// **'Add order category'**
  String get add_order_category;

  /// No description provided for @select.
  ///
  /// In en, this message translates to:
  /// **'Select'**
  String get select;

  /// No description provided for @contact_name.
  ///
  /// In en, this message translates to:
  /// **'Contact name'**
  String get contact_name;

  /// No description provided for @placed_projects.
  ///
  /// In en, this message translates to:
  /// **'Placed projects: {count}'**
  String placed_projects(int count);

  /// No description provided for @customer2.
  ///
  /// In en, this message translates to:
  /// **'Customer: '**
  String get customer2;

  /// No description provided for @no_description.
  ///
  /// In en, this message translates to:
  /// **'No description'**
  String get no_description;

  /// No description provided for @customer.
  ///
  /// In en, this message translates to:
  /// **'Customer'**
  String get customer;

  /// No description provided for @select_category.
  ///
  /// In en, this message translates to:
  /// **'Select category'**
  String get select_category;

  /// No description provided for @select_city.
  ///
  /// In en, this message translates to:
  /// **'Select city'**
  String get select_city;

  /// No description provided for @add_at_least_one_contact.
  ///
  /// In en, this message translates to:
  /// **'Add at least one contact'**
  String get add_at_least_one_contact;

  /// No description provided for @contacts_are_not_fully_filled_out.
  ///
  /// In en, this message translates to:
  /// **'Contacts are not fully filled out'**
  String get contacts_are_not_fully_filled_out;

  /// No description provided for @add_at_least_one_service.
  ///
  /// In en, this message translates to:
  /// **'Add at least one service'**
  String get add_at_least_one_service;

  /// No description provided for @category_is_not_filled_out.
  ///
  /// In en, this message translates to:
  /// **'Category is not filled out'**
  String get category_is_not_filled_out;

  /// No description provided for @type_is_not_specified.
  ///
  /// In en, this message translates to:
  /// **'Type is not specified'**
  String get type_is_not_specified;

  /// No description provided for @bIN_is_not_filled.
  ///
  /// In en, this message translates to:
  /// **'BIN/IIN is not filled'**
  String get bIN_is_not_filled;

  /// No description provided for @bIN_is_not_fully_filled.
  ///
  /// In en, this message translates to:
  /// **'BIN/INN is not fully filled'**
  String get bIN_is_not_fully_filled;

  /// No description provided for @bIN_maximum_12_digits.
  ///
  /// In en, this message translates to:
  /// **'BIN/INN maximum 12 digits'**
  String get bIN_maximum_12_digits;

  /// No description provided for @work_time_is_not_filled.
  ///
  /// In en, this message translates to:
  /// **'Work time is not filled'**
  String get work_time_is_not_filled;

  /// No description provided for @description_exceeds_1000_characters.
  ///
  /// In en, this message translates to:
  /// **'Description exceeds 1000 characters'**
  String get description_exceeds_1000_characters;

  /// No description provided for @not_an_email.
  ///
  /// In en, this message translates to:
  /// **'Not an email'**
  String get not_an_email;

  /// No description provided for @email_is_empty.
  ///
  /// In en, this message translates to:
  /// **'Email is empty'**
  String get email_is_empty;

  /// No description provided for @response_relevance_is_not_filled.
  ///
  /// In en, this message translates to:
  /// **'Response relevance is not filled'**
  String get response_relevance_is_not_filled;

  /// No description provided for @name_is_empty.
  ///
  /// In en, this message translates to:
  /// **'Name is empty'**
  String get name_is_empty;

  /// No description provided for @passwords_do_not_match.
  ///
  /// In en, this message translates to:
  /// **'Passwords do not match'**
  String get passwords_do_not_match;

  /// No description provided for @password_must_be_at_least_8_characters.
  ///
  /// In en, this message translates to:
  /// **'Password must be at least 8 characters'**
  String get password_must_be_at_least_8_characters;

  /// No description provided for @password_is_empty.
  ///
  /// In en, this message translates to:
  /// **'Password is empty'**
  String get password_is_empty;

  /// No description provided for @phone_number_is_empty.
  ///
  /// In en, this message translates to:
  /// **'Phone number is empty'**
  String get phone_number_is_empty;

  /// No description provided for @code_is_empty.
  ///
  /// In en, this message translates to:
  /// **'Code is empty'**
  String get code_is_empty;

  /// No description provided for @code_is_6_characters.
  ///
  /// In en, this message translates to:
  /// **'Code is 6 characters'**
  String get code_is_6_characters;

  /// No description provided for @fill_in_the_price.
  ///
  /// In en, this message translates to:
  /// **'Fill in the price'**
  String get fill_in_the_price;

  /// No description provided for @header_is_empty.
  ///
  /// In en, this message translates to:
  /// **'Header is empty'**
  String get header_is_empty;

  /// No description provided for @days_3.
  ///
  /// In en, this message translates to:
  /// **'3 days'**
  String get days_3;

  /// No description provided for @week.
  ///
  /// In en, this message translates to:
  /// **'week'**
  String get week;

  /// No description provided for @month.
  ///
  /// In en, this message translates to:
  /// **'month'**
  String get month;

  /// No description provided for @by_creation.
  ///
  /// In en, this message translates to:
  /// **'By creation'**
  String get by_creation;

  /// No description provided for @by_date.
  ///
  /// In en, this message translates to:
  /// **'By date'**
  String get by_date;

  /// No description provided for @by_status.
  ///
  /// In en, this message translates to:
  /// **'By status'**
  String get by_status;

  /// No description provided for @by_category.
  ///
  /// In en, this message translates to:
  /// **'By category'**
  String get by_category;

  /// No description provided for @mobile_phone.
  ///
  /// In en, this message translates to:
  /// **'Mobile phone'**
  String get mobile_phone;

  /// No description provided for @home_phone.
  ///
  /// In en, this message translates to:
  /// **'Home phone'**
  String get home_phone;

  /// No description provided for @additional_data.
  ///
  /// In en, this message translates to:
  /// **'Additional data'**
  String get additional_data;

  /// No description provided for @unknown_error.
  ///
  /// In en, this message translates to:
  /// **'Unknown error'**
  String get unknown_error;

  /// No description provided for @network_error.
  ///
  /// In en, this message translates to:
  /// **'No connection to the server. Check your internet and try again'**
  String get network_error;

  /// No description provided for @the_number_of_orders.
  ///
  /// In en, this message translates to:
  /// **'The number of orders'**
  String get the_number_of_orders;

  /// No description provided for @city2.
  ///
  /// In en, this message translates to:
  /// **'City: '**
  String get city2;

  /// No description provided for @bIN2.
  ///
  /// In en, this message translates to:
  /// **'BIN/IIN: '**
  String get bIN2;

  /// No description provided for @no_price_list.
  ///
  /// In en, this message translates to:
  /// **'No price list'**
  String get no_price_list;

  /// No description provided for @price_list.
  ///
  /// In en, this message translates to:
  /// **'Price list'**
  String get price_list;

  /// No description provided for @write.
  ///
  /// In en, this message translates to:
  /// **'Write'**
  String get write;

  /// No description provided for @sort.
  ///
  /// In en, this message translates to:
  /// **'Sort'**
  String get sort;

  /// No description provided for @contact.
  ///
  /// In en, this message translates to:
  /// **'Contact'**
  String get contact;

  /// No description provided for @contacts.
  ///
  /// In en, this message translates to:
  /// **'Contacts'**
  String get contacts;

  /// No description provided for @failed_to_open_contact.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t open contact'**
  String get failed_to_open_contact;

  /// No description provided for @artist2.
  ///
  /// In en, this message translates to:
  /// **'Artist: '**
  String get artist2;

  /// No description provided for @address2.
  ///
  /// In en, this message translates to:
  /// **'Address: '**
  String get address2;

  /// No description provided for @en.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get en;

  /// No description provided for @ru.
  ///
  /// In en, this message translates to:
  /// **'Russian'**
  String get ru;

  /// No description provided for @kk.
  ///
  /// In en, this message translates to:
  /// **'Kazakh'**
  String get kk;

  /// No description provided for @creating_an_service.
  ///
  /// In en, this message translates to:
  /// **'Creating a service'**
  String get creating_an_service;

  /// No description provided for @create_service.
  ///
  /// In en, this message translates to:
  /// **'Create service'**
  String get create_service;

  /// No description provided for @service_category.
  ///
  /// In en, this message translates to:
  /// **'Service category'**
  String get service_category;

  /// No description provided for @order_category.
  ///
  /// In en, this message translates to:
  /// **'Order category'**
  String get order_category;

  /// No description provided for @period.
  ///
  /// In en, this message translates to:
  /// **'Period'**
  String get period;

  /// No description provided for @months_count.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{{count} month} other{{count} months}}'**
  String months_count(num count);

  /// No description provided for @activate_for_free.
  ///
  /// In en, this message translates to:
  /// **'Activate for free'**
  String get activate_for_free;

  /// No description provided for @buy.
  ///
  /// In en, this message translates to:
  /// **'Buy'**
  String get buy;

  /// No description provided for @subscriptionRequested.
  ///
  /// In en, this message translates to:
  /// **'Subscription request created. It will be activated once the payment is confirmed.'**
  String get subscriptionRequested;

  /// No description provided for @subscribed_for_months.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{You subscribed for {count} month} other{You subscribed for {count} months}}'**
  String subscribed_for_months(num count);

  /// No description provided for @tenge_price.
  ///
  /// In en, this message translates to:
  /// **'{amount} ₸'**
  String tenge_price(String amount);

  /// No description provided for @last_3_days.
  ///
  /// In en, this message translates to:
  /// **'Last 3 days'**
  String get last_3_days;

  /// No description provided for @last_week.
  ///
  /// In en, this message translates to:
  /// **'Last week'**
  String get last_week;

  /// No description provided for @last_month.
  ///
  /// In en, this message translates to:
  /// **'Last month'**
  String get last_month;

  /// No description provided for @all_time.
  ///
  /// In en, this message translates to:
  /// **'All time'**
  String get all_time;

  /// No description provided for @form_error_bin_empty.
  ///
  /// In en, this message translates to:
  /// **'BIN/IIN is not filled'**
  String get form_error_bin_empty;

  /// No description provided for @form_error_bin_min.
  ///
  /// In en, this message translates to:
  /// **'BIN/IIN is not fully filled'**
  String get form_error_bin_min;

  /// No description provided for @form_error_bin_max.
  ///
  /// In en, this message translates to:
  /// **'BIN/IIN maximum 12 digits'**
  String get form_error_bin_max;

  /// No description provided for @form_error_date_offer_empty.
  ///
  /// In en, this message translates to:
  /// **'Work time is not filled'**
  String get form_error_date_offer_empty;

  /// No description provided for @form_error_description_empty.
  ///
  /// In en, this message translates to:
  /// **'Description is empty'**
  String get form_error_description_empty;

  /// No description provided for @form_error_description_limit.
  ///
  /// In en, this message translates to:
  /// **'Description exceeds 1000 characters'**
  String get form_error_description_limit;

  /// No description provided for @form_error_email_empty.
  ///
  /// In en, this message translates to:
  /// **'Email is empty'**
  String get form_error_email_empty;

  /// No description provided for @form_error_email_invalid.
  ///
  /// In en, this message translates to:
  /// **'Not a valid email'**
  String get form_error_email_invalid;

  /// No description provided for @form_error_expired_at_empty.
  ///
  /// In en, this message translates to:
  /// **'Response relevance is not filled'**
  String get form_error_expired_at_empty;

  /// No description provided for @form_error_name_empty.
  ///
  /// In en, this message translates to:
  /// **'Name is empty'**
  String get form_error_name_empty;

  /// No description provided for @form_error_password_empty.
  ///
  /// In en, this message translates to:
  /// **'Password is empty'**
  String get form_error_password_empty;

  /// No description provided for @form_error_password_min.
  ///
  /// In en, this message translates to:
  /// **'Password must be at least 8 characters'**
  String get form_error_password_min;

  /// No description provided for @form_error_password_confirmation_not_match.
  ///
  /// In en, this message translates to:
  /// **'Passwords do not match'**
  String get form_error_password_confirmation_not_match;

  /// No description provided for @form_error_phone_empty.
  ///
  /// In en, this message translates to:
  /// **'Phone number is empty'**
  String get form_error_phone_empty;

  /// No description provided for @form_error_phone_invalid.
  ///
  /// In en, this message translates to:
  /// **'Phone number is incomplete'**
  String get form_error_phone_invalid;

  /// No description provided for @form_error_pincode_empty.
  ///
  /// In en, this message translates to:
  /// **'Code is empty'**
  String get form_error_pincode_empty;

  /// No description provided for @form_error_pincode_min.
  ///
  /// In en, this message translates to:
  /// **'Code must be 6 characters'**
  String get form_error_pincode_min;

  /// No description provided for @form_error_price_empty.
  ///
  /// In en, this message translates to:
  /// **'Fill in the price'**
  String get form_error_price_empty;

  /// No description provided for @form_error_title_empty.
  ///
  /// In en, this message translates to:
  /// **'Title is empty'**
  String get form_error_title_empty;

  /// No description provided for @form_error_city_empty.
  ///
  /// In en, this message translates to:
  /// **'Select city'**
  String get form_error_city_empty;

  /// No description provided for @form_error_company_type_empty.
  ///
  /// In en, this message translates to:
  /// **'Select type'**
  String get form_error_company_type_empty;

  /// No description provided for @form_error_advert_category_empty.
  ///
  /// In en, this message translates to:
  /// **'Select category'**
  String get form_error_advert_category_empty;

  /// No description provided for @form_error_order_category_empty.
  ///
  /// In en, this message translates to:
  /// **'Select category'**
  String get form_error_order_category_empty;

  /// No description provided for @form_error_services_empty.
  ///
  /// In en, this message translates to:
  /// **'Add at least one service'**
  String get form_error_services_empty;

  /// No description provided for @my_reviews.
  ///
  /// In en, this message translates to:
  /// **'My Reviews'**
  String get my_reviews;

  /// No description provided for @no_reviews_yet.
  ///
  /// In en, this message translates to:
  /// **'No reviews yet'**
  String get no_reviews_yet;

  /// No description provided for @reviews.
  ///
  /// In en, this message translates to:
  /// **'Reviews'**
  String get reviews;

  /// No description provided for @store_reviews.
  ///
  /// In en, this message translates to:
  /// **'Store reviews'**
  String get store_reviews;

  /// No description provided for @chat_unknown_companion.
  ///
  /// In en, this message translates to:
  /// **'Unknown companion'**
  String get chat_unknown_companion;

  /// No description provided for @chatDelete.
  ///
  /// In en, this message translates to:
  /// **'Delete chat'**
  String get chatDelete;

  /// No description provided for @chatDeleteTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete chat?'**
  String get chatDeleteTitle;

  /// No description provided for @chatDeleteBody.
  ///
  /// In en, this message translates to:
  /// **'The conversation disappears only for you. If the other person writes again, the chat comes back with the new messages.'**
  String get chatDeleteBody;

  /// No description provided for @orderCompleteTitle.
  ///
  /// In en, this message translates to:
  /// **'Finish the work?'**
  String get orderCompleteTitle;

  /// No description provided for @orderCompleteBody.
  ///
  /// In en, this message translates to:
  /// **'The order becomes «Completed». This cannot be undone.'**
  String get orderCompleteBody;

  /// No description provided for @chatDeleted.
  ///
  /// In en, this message translates to:
  /// **'Chat deleted'**
  String get chatDeleted;

  /// No description provided for @file_open_error.
  ///
  /// In en, this message translates to:
  /// **'Could not open the file'**
  String get file_open_error;

  /// No description provided for @file.
  ///
  /// In en, this message translates to:
  /// **'File'**
  String get file;

  /// No description provided for @photo.
  ///
  /// In en, this message translates to:
  /// **'Photo'**
  String get photo;

  /// No description provided for @camera.
  ///
  /// In en, this message translates to:
  /// **'Camera'**
  String get camera;

  /// No description provided for @userProfileTitle.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get userProfileTitle;

  /// No description provided for @userProfileNotFound.
  ///
  /// In en, this message translates to:
  /// **'User not found'**
  String get userProfileNotFound;

  /// No description provided for @userProfileTabAdverts.
  ///
  /// In en, this message translates to:
  /// **'Adverts'**
  String get userProfileTabAdverts;

  /// No description provided for @userProfileTabServices.
  ///
  /// In en, this message translates to:
  /// **'Services'**
  String get userProfileTabServices;

  /// No description provided for @userProfileTabOrders.
  ///
  /// In en, this message translates to:
  /// **'Orders'**
  String get userProfileTabOrders;

  /// No description provided for @userProfileEmpty.
  ///
  /// In en, this message translates to:
  /// **'Nothing here yet'**
  String get userProfileEmpty;

  /// No description provided for @userProfileRetry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get userProfileRetry;

  /// No description provided for @userProfileLoadError.
  ///
  /// In en, this message translates to:
  /// **'Failed to load'**
  String get userProfileLoadError;

  /// No description provided for @userProfileCompletedOrders.
  ///
  /// In en, this message translates to:
  /// **'Completed orders: {count}'**
  String userProfileCompletedOrders(int count);

  /// No description provided for @userProfileMemberSince.
  ///
  /// In en, this message translates to:
  /// **'With us since {date}'**
  String userProfileMemberSince(String date);

  /// No description provided for @chatOrderGreeting.
  ///
  /// In en, this message translates to:
  /// **'Hello, I\'m writing about the order \"{order}\"'**
  String chatOrderGreeting(String order);

  /// No description provided for @subscriptionActiveUntil.
  ///
  /// In en, this message translates to:
  /// **'Subscription active until {date}'**
  String subscriptionActiveUntil(String date);

  /// No description provided for @subscriptionActiveHint.
  ///
  /// In en, this message translates to:
  /// **'Responding to orders, calls, chat and service adverts are available.'**
  String get subscriptionActiveHint;

  /// No description provided for @subscriptionInactive.
  ///
  /// In en, this message translates to:
  /// **'Subscription is not active'**
  String get subscriptionInactive;

  /// No description provided for @subscriptionInactiveHint.
  ///
  /// In en, this message translates to:
  /// **'Pick a period below. The subscription is enabled once the payment is confirmed.'**
  String get subscriptionInactiveHint;

  /// No description provided for @subscriptionExecutorBenefitsTitle.
  ///
  /// In en, this message translates to:
  /// **'What the executor subscription gives you'**
  String get subscriptionExecutorBenefitsTitle;

  /// No description provided for @subscriptionStoreBenefitsTitle.
  ///
  /// In en, this message translates to:
  /// **'What the store subscription gives you'**
  String get subscriptionStoreBenefitsTitle;

  /// No description provided for @subscriptionExecutorBenefit1Title.
  ///
  /// In en, this message translates to:
  /// **'Responding to an order'**
  String get subscriptionExecutorBenefit1Title;

  /// No description provided for @subscriptionExecutorBenefit1Text.
  ///
  /// In en, this message translates to:
  /// **'The “Offer services” button on an order works only with an active subscription.'**
  String get subscriptionExecutorBenefit1Text;

  /// No description provided for @subscriptionExecutorBenefit2Title.
  ///
  /// In en, this message translates to:
  /// **'Calls and chat'**
  String get subscriptionExecutorBenefit2Title;

  /// No description provided for @subscriptionExecutorBenefit2Text.
  ///
  /// In en, this message translates to:
  /// **'Calling the phone number and messaging the customer, the advert author and a user profile.'**
  String get subscriptionExecutorBenefit2Text;

  /// No description provided for @subscriptionExecutorBenefit3Title.
  ///
  /// In en, this message translates to:
  /// **'Service adverts'**
  String get subscriptionExecutorBenefit3Title;

  /// No description provided for @subscriptionExecutorBenefit3Text.
  ///
  /// In en, this message translates to:
  /// **'Creating and editing adverts of the “service” type.'**
  String get subscriptionExecutorBenefit3Text;

  /// No description provided for @subscriptionStoreBenefit1Title.
  ///
  /// In en, this message translates to:
  /// **'Store in the catalogue'**
  String get subscriptionStoreBenefit1Title;

  /// No description provided for @subscriptionStoreBenefit1Text.
  ///
  /// In en, this message translates to:
  /// **'Without an active subscription the store is not shown in the metal rolling section.'**
  String get subscriptionStoreBenefit1Text;

  /// No description provided for @subscriptionStoreBenefit2Title.
  ///
  /// In en, this message translates to:
  /// **'Service adverts'**
  String get subscriptionStoreBenefit2Title;

  /// No description provided for @subscriptionStoreBenefit2Text.
  ///
  /// In en, this message translates to:
  /// **'Creating and editing adverts of the “service” type.'**
  String get subscriptionStoreBenefit2Text;

  /// No description provided for @subscriptionChoosePeriod.
  ///
  /// In en, this message translates to:
  /// **'Choose a period'**
  String get subscriptionChoosePeriod;

  /// No description provided for @subscriptionPerMonth.
  ///
  /// In en, this message translates to:
  /// **'≈ {amount} ₸ per month'**
  String subscriptionPerMonth(String amount);

  /// No description provided for @subscriptionBadgeBest.
  ///
  /// In en, this message translates to:
  /// **'−{percent}% per month'**
  String subscriptionBadgeBest(String percent);

  /// No description provided for @subscriptionBadgeFree.
  ///
  /// In en, this message translates to:
  /// **'Free'**
  String get subscriptionBadgeFree;

  /// No description provided for @subscriptionFootnote.
  ///
  /// In en, this message translates to:
  /// **'Subscriptions renew automatically until you cancel them in settings at least 24 hours before the period ends. Payment via manager is renewed manually.'**
  String get subscriptionFootnote;

  /// No description provided for @subscriptionFootnoteIos.
  ///
  /// In en, this message translates to:
  /// **'App Store subscriptions renew automatically until you cancel them in account settings at least 24 hours before the period ends. Payment via manager is renewed manually.'**
  String get subscriptionFootnoteIos;

  /// No description provided for @subscriptionFootnoteAndroid.
  ///
  /// In en, this message translates to:
  /// **'Subscriptions renew automatically until you cancel them in store settings at least 24 hours before the period ends. Payment via manager is renewed manually.'**
  String get subscriptionFootnoteAndroid;

  /// No description provided for @paymentMethodAppStore.
  ///
  /// In en, this message translates to:
  /// **'App Store'**
  String get paymentMethodAppStore;

  /// No description provided for @paymentMethodGooglePlay.
  ///
  /// In en, this message translates to:
  /// **'Google'**
  String get paymentMethodGooglePlay;

  /// No description provided for @paymentPayIn.
  ///
  /// In en, this message translates to:
  /// **'Pay in {store}'**
  String paymentPayIn(String store);

  /// No description provided for @paymentOr.
  ///
  /// In en, this message translates to:
  /// **'or'**
  String get paymentOr;

  /// No description provided for @paymentManagerRequest.
  ///
  /// In en, this message translates to:
  /// **'Request via manager · {price}'**
  String paymentManagerRequest(String price);

  /// No description provided for @paymentCancelHintIos.
  ///
  /// In en, this message translates to:
  /// **'Cancel anytime in iPhone Settings → Apple ID → Subscriptions.'**
  String get paymentCancelHintIos;

  /// No description provided for @paymentCancelHintAndroid.
  ///
  /// In en, this message translates to:
  /// **'Cancel anytime in account settings → Payments & subscriptions.'**
  String get paymentCancelHintAndroid;

  /// No description provided for @subscriptionPaymentProcessing.
  ///
  /// In en, this message translates to:
  /// **'Payment is being processed. The subscription will turn on within a minute.'**
  String get subscriptionPaymentProcessing;

  /// No description provided for @subscriptionPurchaseFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t complete the subscription. Please try again.'**
  String get subscriptionPurchaseFailed;

  /// No description provided for @subscriptionStoreUnavailable.
  ///
  /// In en, this message translates to:
  /// **'The store isn\'t returning subscriptions right now. Purchase is temporarily unavailable.'**
  String get subscriptionStoreUnavailable;

  /// No description provided for @subscriptionRestore.
  ///
  /// In en, this message translates to:
  /// **'Restore purchases'**
  String get subscriptionRestore;

  /// No description provided for @subscriptionTerms.
  ///
  /// In en, this message translates to:
  /// **'Subscription terms'**
  String get subscriptionTerms;

  /// No description provided for @subscriptionPlansEmpty.
  ///
  /// In en, this message translates to:
  /// **'No plans available yet'**
  String get subscriptionPlansEmpty;

  /// No description provided for @subscriptionNoFaces.
  ///
  /// In en, this message translates to:
  /// **'Subscriptions are available to executors and stores. Fill in your executor or store profile to pick a plan.'**
  String get subscriptionNoFaces;

  /// No description provided for @cardDays.
  ///
  /// In en, this message translates to:
  /// **'{days} d.'**
  String cardDays(String days);

  /// No description provided for @deadlineLabel.
  ///
  /// In en, this message translates to:
  /// **'Deadline'**
  String get deadlineLabel;

  /// No description provided for @offersLabel.
  ///
  /// In en, this message translates to:
  /// **'Offers'**
  String get offersLabel;

  /// No description provided for @priceFromAmount.
  ///
  /// In en, this message translates to:
  /// **'from {amount} ₸'**
  String priceFromAmount(String amount);

  /// No description provided for @sellerLabel.
  ///
  /// In en, this message translates to:
  /// **'Seller'**
  String get sellerLabel;

  /// No description provided for @executorLabel.
  ///
  /// In en, this message translates to:
  /// **'Executor'**
  String get executorLabel;

  /// No description provided for @photosLabel.
  ///
  /// In en, this message translates to:
  /// **'Photos'**
  String get photosLabel;

  /// No description provided for @publishedLabel.
  ///
  /// In en, this message translates to:
  /// **'Published'**
  String get publishedLabel;

  /// No description provided for @settingsGroupAppearance.
  ///
  /// In en, this message translates to:
  /// **'Appearance'**
  String get settingsGroupAppearance;

  /// No description provided for @settingsGroupNotifications.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get settingsGroupNotifications;

  /// No description provided for @settingsGroupApp.
  ///
  /// In en, this message translates to:
  /// **'Application'**
  String get settingsGroupApp;

  /// No description provided for @linkOpenError.
  ///
  /// In en, this message translates to:
  /// **'Could not open the link'**
  String get linkOpenError;

  /// No description provided for @storeLabel.
  ///
  /// In en, this message translates to:
  /// **'Store'**
  String get storeLabel;

  /// No description provided for @addressLabel.
  ///
  /// In en, this message translates to:
  /// **'Address'**
  String get addressLabel;

  /// No description provided for @binLabel.
  ///
  /// In en, this message translates to:
  /// **'BIN/IIN'**
  String get binLabel;

  /// No description provided for @typeLabel.
  ///
  /// In en, this message translates to:
  /// **'Type'**
  String get typeLabel;

  /// No description provided for @pricesLabel.
  ///
  /// In en, this message translates to:
  /// **'Price lists'**
  String get pricesLabel;

  /// No description provided for @chipPrice.
  ///
  /// In en, this message translates to:
  /// **'Price list'**
  String get chipPrice;

  /// No description provided for @chipPhone.
  ///
  /// In en, this message translates to:
  /// **'Phone'**
  String get chipPhone;

  /// No description provided for @no_contacts_yet.
  ///
  /// In en, this message translates to:
  /// **'No contacts listed'**
  String get no_contacts_yet;

  /// No description provided for @metricOrders.
  ///
  /// In en, this message translates to:
  /// **'orders'**
  String get metricOrders;

  /// No description provided for @metricRating.
  ///
  /// In en, this message translates to:
  /// **'rating'**
  String get metricRating;

  /// No description provided for @metricServices.
  ///
  /// In en, this message translates to:
  /// **'services'**
  String get metricServices;

  /// No description provided for @requisitesLabel.
  ///
  /// In en, this message translates to:
  /// **'Details'**
  String get requisitesLabel;

  /// No description provided for @writeMessage.
  ///
  /// In en, this message translates to:
  /// **'Message'**
  String get writeMessage;

  /// No description provided for @offersTitle.
  ///
  /// In en, this message translates to:
  /// **'Offers'**
  String get offersTitle;

  /// No description provided for @noOffersYet.
  ///
  /// In en, this message translates to:
  /// **'No one has responded yet'**
  String get noOffersYet;

  /// No description provided for @offerExpired.
  ///
  /// In en, this message translates to:
  /// **'Expired'**
  String get offerExpired;

  /// No description provided for @commentLabel.
  ///
  /// In en, this message translates to:
  /// **'Comment'**
  String get commentLabel;

  /// No description provided for @conditionsLabel.
  ///
  /// In en, this message translates to:
  /// **'Terms'**
  String get conditionsLabel;

  /// No description provided for @executionDateLabel.
  ///
  /// In en, this message translates to:
  /// **'Completion date'**
  String get executionDateLabel;

  /// No description provided for @accountTab.
  ///
  /// In en, this message translates to:
  /// **'Account'**
  String get accountTab;

  /// No description provided for @securityLabel.
  ///
  /// In en, this message translates to:
  /// **'Security'**
  String get securityLabel;

  /// No description provided for @changePhotoLabel.
  ///
  /// In en, this message translates to:
  /// **'Change photo'**
  String get changePhotoLabel;

  /// No description provided for @subscriptionUntil.
  ///
  /// In en, this message translates to:
  /// **'Subscription until {date}'**
  String subscriptionUntil(String date);

  /// No description provided for @subscriptionNone.
  ///
  /// In en, this message translates to:
  /// **'No subscription'**
  String get subscriptionNone;

  /// No description provided for @showAllCount.
  ///
  /// In en, this message translates to:
  /// **'Show all {count}'**
  String showAllCount(String count);

  /// No description provided for @reviewsCount.
  ///
  /// In en, this message translates to:
  /// **'{count} reviews'**
  String reviewsCount(String count);

  /// No description provided for @login_subtitle.
  ///
  /// In en, this message translates to:
  /// **'Phone number and password'**
  String get login_subtitle;

  /// No description provided for @create_account.
  ///
  /// In en, this message translates to:
  /// **'Create account'**
  String get create_account;

  /// No description provided for @register_user_subtitle.
  ///
  /// In en, this message translates to:
  /// **'A few fields and you can post orders'**
  String get register_user_subtitle;

  /// No description provided for @sms_code_title.
  ///
  /// In en, this message translates to:
  /// **'SMS code'**
  String get sms_code_title;

  /// No description provided for @code_sent_to.
  ///
  /// In en, this message translates to:
  /// **'Sent to {phone}'**
  String code_sent_to(String phone);

  /// No description provided for @change_number.
  ///
  /// In en, this message translates to:
  /// **'Change number'**
  String get change_number;

  /// No description provided for @resend_code_in.
  ///
  /// In en, this message translates to:
  /// **'Send the code again in {time}'**
  String resend_code_in(String time);

  /// No description provided for @store_registration_subtitle.
  ///
  /// In en, this message translates to:
  /// **'Your shop will appear in search for buyers in your city'**
  String get store_registration_subtitle;

  /// No description provided for @executor_registration_subtitle.
  ///
  /// In en, this message translates to:
  /// **'Customers will find you by services and city'**
  String get executor_registration_subtitle;

  /// No description provided for @map_point.
  ///
  /// In en, this message translates to:
  /// **'Point on the map'**
  String get map_point;

  /// No description provided for @store_location_hint.
  ///
  /// In en, this message translates to:
  /// **'Buyers look for warehouses near them. We will read the coordinates once, when you submit the form.'**
  String get store_location_hint;

  /// No description provided for @change_store_subtitle.
  ///
  /// In en, this message translates to:
  /// **'Buyers will see the changes in search and on your shop page right away'**
  String get change_store_subtitle;

  /// No description provided for @save_changes.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get save_changes;

  /// No description provided for @change_executor_subtitle.
  ///
  /// In en, this message translates to:
  /// **'Customers will see the changes in contractor search and in your offers'**
  String get change_executor_subtitle;

  /// No description provided for @change_phone_subtitle.
  ///
  /// In en, this message translates to:
  /// **'We will send a code to the new number. Enter your current password to confirm'**
  String get change_phone_subtitle;

  /// No description provided for @change_password_subtitle.
  ///
  /// In en, this message translates to:
  /// **'Enter your current password and choose a new one'**
  String get change_password_subtitle;

  /// No description provided for @offerPriceTypeLabel.
  ///
  /// In en, this message translates to:
  /// **'Price is for'**
  String get offerPriceTypeLabel;

  /// No description provided for @offerPriceTotal.
  ///
  /// In en, this message translates to:
  /// **'for the whole job'**
  String get offerPriceTotal;

  /// No description provided for @offerPricePerUnit.
  ///
  /// In en, this message translates to:
  /// **'per unit'**
  String get offerPricePerUnit;

  /// No description provided for @offer_create_title.
  ///
  /// In en, this message translates to:
  /// **'Your offer'**
  String get offer_create_title;

  /// No description provided for @offer_create_subtitle.
  ///
  /// In en, this message translates to:
  /// **'The customer will see the price, timing and comment and can choose you as the contractor'**
  String get offer_create_subtitle;

  /// No description provided for @pushBannerTitle.
  ///
  /// In en, this message translates to:
  /// **'Notifications are off'**
  String get pushBannerTitle;

  /// No description provided for @pushBannerText.
  ///
  /// In en, this message translates to:
  /// **'Turn them on so you don\'t miss offers, messages and order status changes'**
  String get pushBannerText;

  /// No description provided for @pushBannerSystemText.
  ///
  /// In en, this message translates to:
  /// **'Notifications are blocked in your phone settings. Allow them so you don\'t miss offers, messages and order status changes'**
  String get pushBannerSystemText;

  /// No description provided for @pushBannerEnable.
  ///
  /// In en, this message translates to:
  /// **'Turn on'**
  String get pushBannerEnable;

  /// No description provided for @pushBannerAllow.
  ///
  /// In en, this message translates to:
  /// **'Allow'**
  String get pushBannerAllow;

  /// No description provided for @pushBannerOpenSettings.
  ///
  /// In en, this message translates to:
  /// **'Open settings'**
  String get pushBannerOpenSettings;

  /// No description provided for @viewMyOffer.
  ///
  /// In en, this message translates to:
  /// **'Offer'**
  String get viewMyOffer;

  /// No description provided for @alreadyResponded.
  ///
  /// In en, this message translates to:
  /// **'You have already responded to this order'**
  String get alreadyResponded;

  /// No description provided for @executor_location_hint.
  ///
  /// In en, this message translates to:
  /// **'Customers look for contractors near them. We will read the coordinates once, when you submit the form.'**
  String get executor_location_hint;

  /// No description provided for @form_error_contacts_empty.
  ///
  /// In en, this message translates to:
  /// **'Add at least one contact'**
  String get form_error_contacts_empty;

  /// No description provided for @form_error_contacts_incomplete.
  ///
  /// In en, this message translates to:
  /// **'Contacts are not fully filled out'**
  String get form_error_contacts_incomplete;

  /// No description provided for @fileDownloadFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to download file'**
  String get fileDownloadFailed;

  /// No description provided for @metricOrdersCount.
  ///
  /// In en, this message translates to:
  /// **'{count} orders'**
  String metricOrdersCount(String count);

  /// No description provided for @metricOrdersCountDot.
  ///
  /// In en, this message translates to:
  /// **'· {count} orders'**
  String metricOrdersCountDot(String count);

  /// No description provided for @dotSeparated.
  ///
  /// In en, this message translates to:
  /// **'{left} · {right}'**
  String dotSeparated(String left, String right);

  /// No description provided for @plusCount.
  ///
  /// In en, this message translates to:
  /// **'+{count}'**
  String plusCount(String count);

  /// No description provided for @aboutOrdersText.
  ///
  /// In en, this message translates to:
  /// **'Orders placed on the platform. Open a card, compare offers from executors with their price and lead time, and pick the best one.'**
  String get aboutOrdersText;

  /// No description provided for @aboutStoresText.
  ///
  /// In en, this message translates to:
  /// **'Companies selling finished products: price lists, addresses, contacts and ratings.'**
  String get aboutStoresText;

  /// No description provided for @aboutAdsText.
  ///
  /// In en, this message translates to:
  /// **'The marketplace: ads for selling goods and offering mechanical engineering services.'**
  String get aboutAdsText;

  /// No description provided for @aboutProfileText.
  ///
  /// In en, this message translates to:
  /// **'Your details, your customer, executor and store roles, and order history.'**
  String get aboutProfileText;

  /// No description provided for @aboutCreateTitle.
  ///
  /// In en, this message translates to:
  /// **'The “+” button'**
  String get aboutCreateTitle;

  /// No description provided for @aboutCreateText.
  ///
  /// In en, this message translates to:
  /// **'Creates something new: an order to find executors, a service category, or an ad.'**
  String get aboutCreateText;

  /// No description provided for @settingsGroupSupport.
  ///
  /// In en, this message translates to:
  /// **'Support'**
  String get settingsGroupSupport;

  /// No description provided for @supportTitle.
  ///
  /// In en, this message translates to:
  /// **'Report a problem'**
  String get supportTitle;

  /// No description provided for @supportIntro.
  ///
  /// In en, this message translates to:
  /// **'Tell us what happened. The message goes to our support team, and we will reply here in the app.'**
  String get supportIntro;

  /// No description provided for @supportDescriptionHint.
  ///
  /// In en, this message translates to:
  /// **'What were you doing and what happened?'**
  String get supportDescriptionHint;

  /// No description provided for @supportAttach.
  ///
  /// In en, this message translates to:
  /// **'Screenshots (up to 3)'**
  String get supportAttach;

  /// No description provided for @supportSubmit.
  ///
  /// In en, this message translates to:
  /// **'Send'**
  String get supportSubmit;

  /// No description provided for @supportSentTitle.
  ///
  /// In en, this message translates to:
  /// **'Thanks, we got it'**
  String get supportSentTitle;

  /// No description provided for @supportSentBody.
  ///
  /// In en, this message translates to:
  /// **'Our support team will read your message and reply in the app. You will get a push notification.'**
  String get supportSentBody;

  /// No description provided for @supportSentDone.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get supportSentDone;

  /// No description provided for @supportTicketsTitle.
  ///
  /// In en, this message translates to:
  /// **'My requests'**
  String get supportTicketsTitle;

  /// No description provided for @supportTicketsEmpty.
  ///
  /// In en, this message translates to:
  /// **'You have no requests yet'**
  String get supportTicketsEmpty;

  /// No description provided for @supportReplyLabel.
  ///
  /// In en, this message translates to:
  /// **'Support reply'**
  String get supportReplyLabel;

  /// No description provided for @supportStatusOpen.
  ///
  /// In en, this message translates to:
  /// **'Open'**
  String get supportStatusOpen;

  /// No description provided for @supportStatusAnswered.
  ///
  /// In en, this message translates to:
  /// **'Answered'**
  String get supportStatusAnswered;

  /// No description provided for @supportStatusClosed.
  ///
  /// In en, this message translates to:
  /// **'Closed'**
  String get supportStatusClosed;

  /// No description provided for @safetyReport.
  ///
  /// In en, this message translates to:
  /// **'Report'**
  String get safetyReport;

  /// No description provided for @safetyReportHint.
  ///
  /// In en, this message translates to:
  /// **'Moderators review reports within 24 hours'**
  String get safetyReportHint;

  /// No description provided for @safetyBlock.
  ///
  /// In en, this message translates to:
  /// **'Block'**
  String get safetyBlock;

  /// No description provided for @safetyBlockHint.
  ///
  /// In en, this message translates to:
  /// **'Neither of you will be able to message or respond to each other'**
  String get safetyBlockHint;

  /// No description provided for @safetyReportTitle.
  ///
  /// In en, this message translates to:
  /// **'What\'s wrong?'**
  String get safetyReportTitle;

  /// No description provided for @safetyReasonSpam.
  ///
  /// In en, this message translates to:
  /// **'Spam or advertising'**
  String get safetyReasonSpam;

  /// No description provided for @safetyReasonAbuse.
  ///
  /// In en, this message translates to:
  /// **'Insults, threats or harassment'**
  String get safetyReasonAbuse;

  /// No description provided for @safetyReasonInappropriate.
  ///
  /// In en, this message translates to:
  /// **'Objectionable content'**
  String get safetyReasonInappropriate;

  /// No description provided for @safetyReasonFake.
  ///
  /// In en, this message translates to:
  /// **'Fake profile or scam'**
  String get safetyReasonFake;

  /// No description provided for @safetyReasonOther.
  ///
  /// In en, this message translates to:
  /// **'Something else'**
  String get safetyReasonOther;

  /// No description provided for @safetyReasonRequired.
  ///
  /// In en, this message translates to:
  /// **'Choose a reason'**
  String get safetyReasonRequired;

  /// No description provided for @safetyCommentHint.
  ///
  /// In en, this message translates to:
  /// **'What happened — optional'**
  String get safetyCommentHint;

  /// No description provided for @safetyReportSubmit.
  ///
  /// In en, this message translates to:
  /// **'Send report'**
  String get safetyReportSubmit;

  /// No description provided for @safetyReportSent.
  ///
  /// In en, this message translates to:
  /// **'Report sent. We will review it within 24 hours'**
  String get safetyReportSent;

  /// No description provided for @safetyBlockTitle.
  ///
  /// In en, this message translates to:
  /// **'Block this user?'**
  String get safetyBlockTitle;

  /// No description provided for @safetyBlockBody.
  ///
  /// In en, this message translates to:
  /// **'Neither of you will be able to message the other or respond to each other\'s orders. You can unblock them in Settings.'**
  String get safetyBlockBody;

  /// No description provided for @safetyBlockDone.
  ///
  /// In en, this message translates to:
  /// **'User blocked'**
  String get safetyBlockDone;

  /// No description provided for @safetyUnblockDone.
  ///
  /// In en, this message translates to:
  /// **'User unblocked'**
  String get safetyUnblockDone;

  /// No description provided for @safetyBlockedTitle.
  ///
  /// In en, this message translates to:
  /// **'Blocked users'**
  String get safetyBlockedTitle;

  /// No description provided for @safetyBlockedEmpty.
  ///
  /// In en, this message translates to:
  /// **'You haven\'t blocked anyone'**
  String get safetyBlockedEmpty;

  /// No description provided for @safetyUnblock.
  ///
  /// In en, this message translates to:
  /// **'Unblock'**
  String get safetyUnblock;

  /// No description provided for @safetyBlockedContactHint.
  ///
  /// In en, this message translates to:
  /// **'You have blocked this user'**
  String get safetyBlockedContactHint;

  /// No description provided for @supportMinLength.
  ///
  /// In en, this message translates to:
  /// **'At least {count} characters'**
  String supportMinLength(int count);

  /// No description provided for @filter_with_photo.
  ///
  /// In en, this message translates to:
  /// **'With photo only'**
  String get filter_with_photo;

  /// No description provided for @filter_without_offers.
  ///
  /// In en, this message translates to:
  /// **'No offers yet'**
  String get filter_without_offers;

  /// No description provided for @filter_budget.
  ///
  /// In en, this message translates to:
  /// **'Budget'**
  String get filter_budget;

  /// No description provided for @filter_max_days.
  ///
  /// In en, this message translates to:
  /// **'Deadline up to, days'**
  String get filter_max_days;

  /// No description provided for @filter_rating_min.
  ///
  /// In en, this message translates to:
  /// **'Rating from'**
  String get filter_rating_min;

  /// No description provided for @filter_store_name.
  ///
  /// In en, this message translates to:
  /// **'Store name'**
  String get filter_store_name;

  /// No description provided for @filter_search_hint.
  ///
  /// In en, this message translates to:
  /// **'Title or description'**
  String get filter_search_hint;

  /// No description provided for @filter_reset.
  ///
  /// In en, this message translates to:
  /// **'Reset'**
  String get filter_reset;

  /// No description provided for @sort_direction.
  ///
  /// In en, this message translates to:
  /// **'Direction'**
  String get sort_direction;

  /// No description provided for @sort_desc.
  ///
  /// In en, this message translates to:
  /// **'Descending'**
  String get sort_desc;

  /// No description provided for @sort_asc.
  ///
  /// In en, this message translates to:
  /// **'Ascending'**
  String get sort_asc;

  /// No description provided for @sort_newest.
  ///
  /// In en, this message translates to:
  /// **'Newest first'**
  String get sort_newest;

  /// No description provided for @sort_oldest.
  ///
  /// In en, this message translates to:
  /// **'Oldest first'**
  String get sort_oldest;

  /// No description provided for @sort_cheap.
  ///
  /// In en, this message translates to:
  /// **'Cheapest first'**
  String get sort_cheap;

  /// No description provided for @sort_expensive.
  ///
  /// In en, this message translates to:
  /// **'Most expensive first'**
  String get sort_expensive;

  /// No description provided for @sort_by_rating.
  ///
  /// In en, this message translates to:
  /// **'By rating'**
  String get sort_by_rating;

  /// No description provided for @sort_by_name.
  ///
  /// In en, this message translates to:
  /// **'By name'**
  String get sort_by_name;

  /// No description provided for @by_price.
  ///
  /// In en, this message translates to:
  /// **'By budget'**
  String get by_price;

  /// No description provided for @by_deadline.
  ///
  /// In en, this message translates to:
  /// **'By deadline'**
  String get by_deadline;

  /// No description provided for @category_all_in.
  ///
  /// In en, this message translates to:
  /// **'All in «{name}»'**
  String category_all_in(String name);

  /// No description provided for @category_nothing_found.
  ///
  /// In en, this message translates to:
  /// **'Nothing found'**
  String get category_nothing_found;

  /// No description provided for @choose_services.
  ///
  /// In en, this message translates to:
  /// **'Choose services'**
  String get choose_services;

  /// No description provided for @select_count.
  ///
  /// In en, this message translates to:
  /// **'Select ({count})'**
  String select_count(int count);

  /// No description provided for @subscriptionTrialBadge.
  ///
  /// In en, this message translates to:
  /// **'{period} free'**
  String subscriptionTrialBadge(String period);

  /// No description provided for @subscriptionTrialTerms.
  ///
  /// In en, this message translates to:
  /// **'First {period} free, then {price}. You will only be charged if you don\'t cancel before the trial ends.'**
  String subscriptionTrialTerms(String period, String price);

  /// No description provided for @subscriptionTryFree.
  ///
  /// In en, this message translates to:
  /// **'Try for free'**
  String get subscriptionTryFree;

  /// No description provided for @subscriptionThen.
  ///
  /// In en, this message translates to:
  /// **'then {price}'**
  String subscriptionThen(String price);

  /// No description provided for @serviceCategories.
  ///
  /// In en, this message translates to:
  /// **'Service categories'**
  String get serviceCategories;

  /// No description provided for @form_error_categories_empty.
  ///
  /// In en, this message translates to:
  /// **'Select at least one category'**
  String get form_error_categories_empty;

  /// No description provided for @phoneLabel.
  ///
  /// In en, this message translates to:
  /// **'Phone'**
  String get phoneLabel;

  /// No description provided for @phoneSignInHint.
  ///
  /// In en, this message translates to:
  /// **'Sign in to see the number'**
  String get phoneSignInHint;

  /// No description provided for @phoneSubscriptionHint.
  ///
  /// In en, this message translates to:
  /// **'The number opens with an executor subscription'**
  String get phoneSubscriptionHint;

  /// No description provided for @blockedByMeHint.
  ///
  /// In en, this message translates to:
  /// **'You have blocked this user'**
  String get blockedByMeHint;

  /// No description provided for @blockedMeHint.
  ///
  /// In en, this message translates to:
  /// **'This user has restricted contact with you'**
  String get blockedMeHint;

  /// No description provided for @priceTenge.
  ///
  /// In en, this message translates to:
  /// **'Price, ₸'**
  String get priceTenge;

  /// No description provided for @app_version.
  ///
  /// In en, this message translates to:
  /// **'Version {version}'**
  String app_version(String version);

  /// No description provided for @deleteListingTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete this listing?'**
  String get deleteListingTitle;

  /// No description provided for @deleteListingBody.
  ///
  /// In en, this message translates to:
  /// **'It will be moved to the archive. This cannot be undone.'**
  String get deleteListingBody;

  /// No description provided for @server_error.
  ///
  /// In en, this message translates to:
  /// **'Server error. Please try again later'**
  String get server_error;

  /// No description provided for @session_expired.
  ///
  /// In en, this message translates to:
  /// **'Session expired, please sign in again'**
  String get session_expired;

  /// No description provided for @unsavedTitle.
  ///
  /// In en, this message translates to:
  /// **'Leave without saving?'**
  String get unsavedTitle;

  /// No description provided for @unsavedBody.
  ///
  /// In en, this message translates to:
  /// **'The data you entered will be lost.'**
  String get unsavedBody;

  /// No description provided for @unsavedLeave.
  ///
  /// In en, this message translates to:
  /// **'Leave'**
  String get unsavedLeave;

  /// No description provided for @listEmpty.
  ///
  /// In en, this message translates to:
  /// **'Nothing here yet'**
  String get listEmpty;

  /// No description provided for @myOrdersEmpty.
  ///
  /// In en, this message translates to:
  /// **'You have no orders yet. Tap “+” below to create your first one.'**
  String get myOrdersEmpty;

  /// No description provided for @respondedEmpty.
  ///
  /// In en, this message translates to:
  /// **'You haven’t responded to any orders yet. Find one in the Orders tab.'**
  String get respondedEmpty;

  /// No description provided for @tapToRetry.
  ///
  /// In en, this message translates to:
  /// **'Not sent, tap to retry'**
  String get tapToRetry;

  /// No description provided for @storeAdverts.
  ///
  /// In en, this message translates to:
  /// **'Store listings'**
  String get storeAdverts;

  /// No description provided for @recoveryPhoneSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Enter the phone number your account is registered to — we will text you a code.'**
  String get recoveryPhoneSubtitle;

  /// No description provided for @recoveryCodeSubtitle.
  ///
  /// In en, this message translates to:
  /// **'The code was sent to {phone}. Enter it and choose a new password.'**
  String recoveryCodeSubtitle(String phone);
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'kk', 'ru'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'kk':
      return AppLocalizationsKk();
    case 'ru':
      return AppLocalizationsRu();
  }

  throw FlutterError(
      'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
      'an issue with the localizations generation tool. Please file an issue '
      'on GitHub with a reproducible sample app and the gen-l10n configuration '
      'that was used.');
}
