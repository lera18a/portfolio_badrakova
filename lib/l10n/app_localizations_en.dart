// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get hudTabHome => '01.HOME';

  @override
  String get hudTabProjects => '02.WORKS';

  @override
  String get hudTabAbout => '03.PROFILE';

  @override
  String get hudTabContact => '04.UPLINK';

  @override
  String get hudStatusOpenToOffer => 'OPEN TO OFFER';

  @override
  String get hudClockZone => 'MSK / UTC+3';
}
