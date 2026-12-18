import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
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

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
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
    Locale('ru'),
  ];

  /// Подпись вкладки Home в верхней HUD-панели
  ///
  /// In ru, this message translates to:
  /// **'01.ГЛАВНАЯ'**
  String get hudTabHome;

  /// Подпись вкладки Projects в верхней HUD-панели
  ///
  /// In ru, this message translates to:
  /// **'02.КЕЙСЫ'**
  String get hudTabProjects;

  /// Подпись вкладки About в верхней HUD-панели
  ///
  /// In ru, this message translates to:
  /// **'03.ПРОФИЛЬ'**
  String get hudTabAbout;

  /// Подпись вкладки Contact в верхней HUD-панели
  ///
  /// In ru, this message translates to:
  /// **'04.UPLINK'**
  String get hudTabContact;

  /// Статус в верхней HUD-панели
  ///
  /// In ru, this message translates to:
  /// **'OPEN TO OFFER'**
  String get hudStatusOpenToOffer;

  /// Подпись часового пояса под часами
  ///
  /// In ru, this message translates to:
  /// **'MSK / UTC+3'**
  String get hudClockZone;

  /// No description provided for @homeKicker.
  ///
  /// In ru, this message translates to:
  /// **'[ // FLUTTER-РАЗРАБОТЧИК ]'**
  String get homeKicker;

  /// No description provided for @homeAvailability.
  ///
  /// In ru, this message translates to:
  /// **'ОТКРЫТА К ПРЕДЛОЖЕНИЯМ · МОСКВА / МИНСК / УДАЛЁННО'**
  String get homeAvailability;

  /// No description provided for @homeHeadline.
  ///
  /// In ru, this message translates to:
  /// **'СОБИРАЮ ИНТЕРФЕЙСЫ, КОТОРЫЕ НЕ ЛОМАЮТСЯ.'**
  String get homeHeadline;

  /// No description provided for @homeDescription.
  ///
  /// In ru, this message translates to:
  /// **'Проектирую и собираю мобильные приложения на Flutter: чистая архитектура, быстрый отклик и анимации, которые работают на 60 fps.'**
  String get homeDescription;

  /// No description provided for @homeCtaProjects.
  ///
  /// In ru, this message translates to:
  /// **'СМОТРЕТЬ КЕЙСЫ ↘'**
  String get homeCtaProjects;

  /// No description provided for @homeCtaContact.
  ///
  /// In ru, this message translates to:
  /// **'СВЯЗАТЬСЯ ↗'**
  String get homeCtaContact;

  /// No description provided for @homePressEnter.
  ///
  /// In ru, this message translates to:
  /// **'PRESS ENTER ↵'**
  String get homePressEnter;

  /// No description provided for @homeStatYearsKicker.
  ///
  /// In ru, this message translates to:
  /// **'EXP.YEARS'**
  String get homeStatYearsKicker;

  /// No description provided for @homeStatYearsLabel.
  ///
  /// In ru, this message translates to:
  /// **'ГОДА ВО FLUTTER'**
  String get homeStatYearsLabel;

  /// No description provided for @homeStatMissionsKicker.
  ///
  /// In ru, this message translates to:
  /// **'MISSIONS'**
  String get homeStatMissionsKicker;

  /// No description provided for @homeStatMissionsLabel.
  ///
  /// In ru, this message translates to:
  /// **'ПРОЕКТА В ПОРТФОЛИО'**
  String get homeStatMissionsLabel;

  /// No description provided for @homeStatLangKicker.
  ///
  /// In ru, this message translates to:
  /// **'LANG.LEVEL'**
  String get homeStatLangKicker;

  /// No description provided for @homeStatLangLabel.
  ///
  /// In ru, this message translates to:
  /// **'ENGLISH · ЧИТАЮ ДОКИ'**
  String get homeStatLangLabel;

  /// No description provided for @homeConsoleTitle.
  ///
  /// In ru, this message translates to:
  /// **'> SYS.LOG // 2026'**
  String get homeConsoleTitle;

  /// No description provided for @homeConsoleLoaded.
  ///
  /// In ru, this message translates to:
  /// **'> PROFILE: LOADED ✓   > MISSIONS: 4/4 ✓   > MOTION: 60 FPS ✓'**
  String get homeConsoleLoaded;

  /// No description provided for @homeConsoleReady.
  ///
  /// In ru, this message translates to:
  /// **'> READY FOR NEW CHALLENGES_'**
  String get homeConsoleReady;

  /// No description provided for @homeFeaturedBadge.
  ///
  /// In ru, this message translates to:
  /// **'MISSION_01 // FEATURED'**
  String get homeFeaturedBadge;

  /// No description provided for @homeFeaturedTitle.
  ///
  /// In ru, this message translates to:
  /// **'PAINTER'**
  String get homeFeaturedTitle;

  /// No description provided for @homeFeaturedSubtitle.
  ///
  /// In ru, this message translates to:
  /// **'Рисуй. Сохраняй. Делись.'**
  String get homeFeaturedSubtitle;

  /// No description provided for @homeFeaturedStatus.
  ///
  /// In ru, this message translates to:
  /// **'DEPLOYED'**
  String get homeFeaturedStatus;

  /// No description provided for @homeFeaturedStack.
  ///
  /// In ru, this message translates to:
  /// **'Flutter · Firebase · BLoC'**
  String get homeFeaturedStack;

  /// No description provided for @homeVisualOperatorStatus.
  ///
  /// In ru, this message translates to:
  /// **'OPERATOR STATUS'**
  String get homeVisualOperatorStatus;

  /// No description provided for @homeVisualOperatorValue.
  ///
  /// In ru, this message translates to:
  /// **'OPEN TO OFFER'**
  String get homeVisualOperatorValue;

  /// No description provided for @homeVisualOperatorId.
  ///
  /// In ru, this message translates to:
  /// **'ID 2709-2001'**
  String get homeVisualOperatorId;

  /// No description provided for @homeVisualFrameRate.
  ///
  /// In ru, this message translates to:
  /// **'FRAME RATE'**
  String get homeVisualFrameRate;

  /// No description provided for @homeVisualFps.
  ///
  /// In ru, this message translates to:
  /// **'FPS'**
  String get homeVisualFps;

  /// No description provided for @homeVisualFirestoreTitle.
  ///
  /// In ru, this message translates to:
  /// **'CLOUD FIRESTORE'**
  String get homeVisualFirestoreTitle;

  /// No description provided for @homeVisualFirestoreSubtitle.
  ///
  /// In ru, this message translates to:
  /// **'REAL-TIME // SYNC 12 ms'**
  String get homeVisualFirestoreSubtitle;

  /// No description provided for @homeVisualStackTitle.
  ///
  /// In ru, this message translates to:
  /// **'STACK'**
  String get homeVisualStackTitle;

  /// No description provided for @homeVisualStackValue.
  ///
  /// In ru, this message translates to:
  /// **'BLoC'**
  String get homeVisualStackValue;

  /// No description provided for @homeVisualStackSubtitle.
  ///
  /// In ru, this message translates to:
  /// **'+ CUBIT'**
  String get homeVisualStackSubtitle;

  /// No description provided for @homeVisualTiltHint.
  ///
  /// In ru, this message translates to:
  /// **'HOVER КАРТОЧКУ → 3D TILT'**
  String get homeVisualTiltHint;

  /// No description provided for @homeVisualLocation.
  ///
  /// In ru, this message translates to:
  /// **'LOC: MSK / MINSK'**
  String get homeVisualLocation;

  /// No description provided for @homeVisualTarget.
  ///
  /// In ru, this message translates to:
  /// **'TARGET ACQUIRED'**
  String get homeVisualTarget;

  /// No description provided for @homeVisualSync.
  ///
  /// In ru, this message translates to:
  /// **'SYNC 98.2%'**
  String get homeVisualSync;

  /// No description provided for @homeVisualPhoneTitle.
  ///
  /// In ru, this message translates to:
  /// **'PAINTER.EXE'**
  String get homeVisualPhoneTitle;

  /// No description provided for @homePhoneBrush.
  ///
  /// In ru, this message translates to:
  /// **'КИСТЬ'**
  String get homePhoneBrush;

  /// No description provided for @homePhoneEraser.
  ///
  /// In ru, this message translates to:
  /// **'ЛАСТИК'**
  String get homePhoneEraser;

  /// No description provided for @homePhoneSave.
  ///
  /// In ru, this message translates to:
  /// **'СОХРАНИТЬ В ОБЛАКО'**
  String get homePhoneSave;

  /// No description provided for @homePhoneSync.
  ///
  /// In ru, this message translates to:
  /// **'SYNC: FIRESTORE // 12 ms'**
  String get homePhoneSync;

  /// No description provided for @homePhoneRec.
  ///
  /// In ru, this message translates to:
  /// **'REC'**
  String get homePhoneRec;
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
      <String>['en', 'ru'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'ru':
      return AppLocalizationsRu();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
