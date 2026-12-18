import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:portfolio_badrakova/core/config/app_config.dart';
import 'package:portfolio_badrakova/core/ui/theme/theme.dart';
import 'package:portfolio_badrakova/features/main/appBar/hud_app_bar.dart';
import 'package:portfolio_badrakova/l10n/app_localizations.dart';

Future<void> _loadInterFont() async {
  final loader = FontLoader('Inter')
    ..addFont(rootBundle.load('assets/fonts/Inter_18pt-Regular.ttf'))
    ..addFont(rootBundle.load('assets/fonts/Inter_18pt-Italic.ttf'))
    ..addFont(rootBundle.load('assets/fonts/Inter_18pt-SemiBold.ttf'))
    ..addFont(rootBundle.load('assets/fonts/Inter_18pt-Bold.ttf'))
    ..addFont(rootBundle.load('assets/fonts/Inter_18pt-BoldItalic.ttf'));
  await loader.load();
}

void main() {
  const ru = Locale('ru');
  const en = Locale('en');

  setUpAll(_loadInterFont);

  Widget buildSubject({
    required int currentIndex,
    ValueChanged<int>? onTabSelected,
    DateTime Function()? now,
    Locale locale = ru,
    double width = 1440,
  }) {
    return MaterialApp(
      locale: locale,
      localizationsDelegates: const [
        AppLocalizations.delegate,
        ...GlobalMaterialLocalizations.delegates,
      ],
      supportedLocales: AppLocalizations.supportedLocales,
      home: Scaffold(
        backgroundColor: HudPalette.dark.background,
        body: Align(
          alignment: Alignment.topLeft,
          child: SizedBox(
            width: width,
            child: HudAppBar(
              currentIndex: currentIndex,
              onTabSelected: onTabSelected ?? (_) {},
              now: now,
            ),
          ),
        ),
      ),
    );
  }

  Future<void> pumpBar(
    WidgetTester tester, {
    required int currentIndex,
    ValueChanged<int>? onTabSelected,
    DateTime Function()? now,
    Locale locale = ru,
    double width = 1440,
  }) async {
    tester.view.physicalSize = Size(width, 600);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    await tester.pumpWidget(
      buildSubject(
        currentIndex: currentIndex,
        onTabSelected: onTabSelected,
        now: now,
        locale: locale,
        width: width,
      ),
    );
    await tester.pump();
  }

  Future<void> unmount(WidgetTester tester) async {
    await tester.pumpWidget(const SizedBox.shrink());
  }

  testWidgets(
    'широкая панель содержит все элементы FigCraft и выделяет активную вкладку',
    (tester) async {
      await pumpBar(
        tester,
        currentIndex: 0,
        now: () => DateTime.utc(2026, 12, 15, 18, 7, 44),
      );

      expect(find.text(AppConfig.appName), findsOneWidget);
      expect(find.text(AppConfig.buildLabel), findsOneWidget);
      expect(find.text('01.ГЛАВНАЯ'), findsOneWidget);
      expect(find.text('02.КЕЙСЫ'), findsOneWidget);
      expect(find.text('03.ПРОФИЛЬ'), findsOneWidget);
      expect(find.text('04.UPLINK'), findsOneWidget);
      expect(find.text('OPEN TO OFFER'), findsOneWidget);
      expect(find.text('MSK / UTC+3'), findsOneWidget);
      expect(find.text('21:07:44'), findsOneWidget);

      final active = tester.widget<Text>(find.text('01.ГЛАВНАЯ'));
      final inactive = tester.widget<Text>(find.text('02.КЕЙСЫ'));
      expect(active.style?.color, HudPalette.dark.primary);
      expect(inactive.style?.color, HudPalette.dark.textMuted);

      await unmount(tester);
    },
  );

  testWidgets('тап по вкладке вызывает onTabSelected с её индексом', (
    tester,
  ) async {
    int? selectedIndex;
    await pumpBar(
      tester,
      currentIndex: 0,
      onTabSelected: (index) => selectedIndex = index,
    );

    await tester.tap(find.byKey(const ValueKey('hud-tab-1')));
    await tester.pump();

    expect(selectedIndex, 1);

    await unmount(tester);
  });

  testWidgets('панель не переполняется на ширине 1200 и 1440', (tester) async {
    for (final width in [1200.0, 1440.0]) {
      await pumpBar(tester, currentIndex: 0, width: width);
      expect(tester.takeException(), isNull);
      await unmount(tester);
    }
  });

  testWidgets('часы показывают время Москвы и обновляются раз в секунду', (
    tester,
  ) async {
    var current = DateTime.utc(2026, 12, 15, 18, 7, 44);
    await pumpBar(tester, currentIndex: 0, now: () => current);

    expect(find.text('21:07:44'), findsOneWidget);
    expect(find.text('MSK / UTC+3'), findsOneWidget);

    current = current.add(const Duration(seconds: 1));
    await tester.pump(const Duration(seconds: 1));

    expect(find.text('21:07:45'), findsOneWidget);

    await unmount(tester);
  });

  testWidgets('таймер часов отменяется при удалении панели', (tester) async {
    await pumpBar(
      tester,
      currentIndex: 0,
      now: () => DateTime.utc(2026, 12, 15, 18, 7, 44),
    );

    await unmount(tester);
    await tester.pump(const Duration(seconds: 2));

    expect(tester.takeException(), isNull);
  });

  testWidgets('подписи панели локализованы для ru и en', (tester) async {
    await pumpBar(tester, currentIndex: 0, locale: ru);
    expect(find.text('01.ГЛАВНАЯ'), findsOneWidget);
    expect(find.text('02.КЕЙСЫ'), findsOneWidget);
    expect(find.text('OPEN TO OFFER'), findsOneWidget);
    expect(find.text('MSK / UTC+3'), findsOneWidget);
    await unmount(tester);

    await pumpBar(tester, currentIndex: 0, locale: en);
    expect(find.text('01.HOME'), findsOneWidget);
    expect(find.text('02.WORKS'), findsOneWidget);
    expect(find.text('03.PROFILE'), findsOneWidget);
    expect(find.text('04.UPLINK'), findsOneWidget);
    expect(find.text(AppConfig.appName), findsOneWidget);
    expect(find.text(AppConfig.buildLabel), findsOneWidget);
    await unmount(tester);
  });

  testWidgets('вкладки имеют область нажатия не меньше 44×44', (
    tester,
  ) async {
    await pumpBar(tester, currentIndex: 0);

    final activeSize = tester.getSize(find.byKey(const ValueKey('hud-tab-0')));
    expect(activeSize.height, greaterThanOrEqualTo(44));
    expect(activeSize.width, greaterThanOrEqualTo(44));

    await unmount(tester);
  });
}
