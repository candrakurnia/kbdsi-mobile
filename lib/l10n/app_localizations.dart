import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_id.dart';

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
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('id'),
  ];

  /// No description provided for @onboarding_title.
  ///
  /// In en, this message translates to:
  /// **'Welcome \n E-Approval Mobile'**
  String get onboarding_title;

  /// No description provided for @welcome_to_kb.
  ///
  /// In en, this message translates to:
  /// **'Welcome to'**
  String get welcome_to_kb;

  /// No description provided for @error_nip.
  ///
  /// In en, this message translates to:
  /// **'*NIP cannot be empty'**
  String get error_nip;

  /// No description provided for @error_pass.
  ///
  /// In en, this message translates to:
  /// **'*Password cannot be empty'**
  String get error_pass;

  /// No description provided for @forgot_text.
  ///
  /// In en, this message translates to:
  /// **'Forgot Password'**
  String get forgot_text;

  /// No description provided for @forgot_desc.
  ///
  /// In en, this message translates to:
  /// **'This message will be sent to your email for verification forgot password in the form of a link. Please check your email now'**
  String get forgot_desc;

  /// No description provided for @email.
  ///
  /// In en, this message translates to:
  /// **'Input E-Mail'**
  String get email;

  /// No description provided for @verif_email.
  ///
  /// In en, this message translates to:
  /// **'Send Verification Email'**
  String get verif_email;

  /// No description provided for @sign_in.
  ///
  /// In en, this message translates to:
  /// **'Sign In'**
  String get sign_in;

  /// No description provided for @nip_text.
  ///
  /// In en, this message translates to:
  /// **'NIP/ID Employee'**
  String get nip_text;

  /// No description provided for @enter_pass.
  ///
  /// In en, this message translates to:
  /// **'Enter Your Password'**
  String get enter_pass;

  /// No description provided for @greeting_text.
  ///
  /// In en, this message translates to:
  /// **'Good Evening'**
  String get greeting_text;

  /// No description provided for @approval_text.
  ///
  /// In en, this message translates to:
  /// **'Approval Request'**
  String get approval_text;

  /// No description provided for @log_out.
  ///
  /// In en, this message translates to:
  /// **'Sign Out'**
  String get log_out;

  /// No description provided for @description_approval.
  ///
  /// In en, this message translates to:
  /// **'Marcokolo has applied for leave and needs approval, click for more details'**
  String get description_approval;

  /// No description provided for @approve_text.
  ///
  /// In en, this message translates to:
  /// **'Approve'**
  String get approve_text;

  /// No description provided for @reject.
  ///
  /// In en, this message translates to:
  /// **'reject'**
  String get reject;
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
      <String>['en', 'id'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'id':
      return AppLocalizationsId();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
