// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get onboarding_title => 'Welcome \n E-Approval Mobile';

  @override
  String get welcome_to_kb => 'Welcome to';

  @override
  String get error_nip => '*NIP cannot be empty';

  @override
  String get error_pass => '*Password cannot be empty';

  @override
  String get forgot_text => 'Forgot Password';

  @override
  String get forgot_desc =>
      'This message will be sent to your email for verification forgot password in the form of a link. Please check your email now';

  @override
  String get email => 'Input E-Mail';

  @override
  String get verif_email => 'Send Verification Email';

  @override
  String get sign_in => 'Sign In';

  @override
  String get nip_text => 'NIP/ID Employee';

  @override
  String get enter_pass => 'Enter Your Password';

  @override
  String get greeting_text => 'Good Evening';

  @override
  String get approval_text => 'Approval Request';

  @override
  String get log_out => 'Sign Out';

  @override
  String get description_approval =>
      'Marcokolo has applied for leave and needs approval, click for more details';

  @override
  String get approve_text => 'Approve';

  @override
  String get reject => 'reject';
}
