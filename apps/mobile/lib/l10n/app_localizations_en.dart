// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appName => 'Darul Irfan Contributions';

  @override
  String get demoBanner => 'Demo mode — no real payments';

  @override
  String get institution => 'Darul Irfan Islamic Academy';

  @override
  String get location => 'Pandikkad, Kerala';

  @override
  String get homeIntro =>
      'Support learning through a clear, one-time contribution.';

  @override
  String get contribute => 'Contribute';

  @override
  String get general => 'General contribution';

  @override
  String get sponsorship => 'Student sponsorship';

  @override
  String get about => 'About & contact';

  @override
  String get recent => 'Recent on this device';

  @override
  String get oneTime => 'This is a one-time contribution.';

  @override
  String get continuePayment => 'Continue to payment';

  @override
  String get donorName => 'Donor name';

  @override
  String get optionalEmail => 'Email (optional)';

  @override
  String get optionalPhone => 'Phone (optional)';

  @override
  String get customAmount => 'Custom amount';

  @override
  String get paymentPending => 'Verifying payment';

  @override
  String get paymentCaptured => 'Confirmed';

  @override
  String get paymentIncomplete => 'Not completed';
}
