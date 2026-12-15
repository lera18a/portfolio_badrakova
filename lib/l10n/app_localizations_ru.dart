// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Russian (`ru`).
class AppLocalizationsRu extends AppLocalizations {
  AppLocalizationsRu([String locale = 'ru']) : super(locale);

  @override
  String get hudTabHome => '01.ГЛАВНАЯ';

  @override
  String get hudTabProjects => '02.КЕЙСЫ';

  @override
  String get hudTabAbout => '03.ПРОФИЛЬ';

  @override
  String get hudTabContact => '04.UPLINK';

  @override
  String get hudStatusOpenToOffer => 'OPEN TO OFFER';

  @override
  String get hudClockZone => 'MSK / UTC+3';
}
