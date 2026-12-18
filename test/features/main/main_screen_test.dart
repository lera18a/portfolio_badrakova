import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:portfolio_badrakova/core/routes/app_router.dart';
import 'package:portfolio_badrakova/features/home/home_screen.dart';
import 'package:portfolio_badrakova/features/main/appBar/hud_app_bar.dart';
import 'package:portfolio_badrakova/features/main/hud_nav_bar.dart';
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
  setUpAll(_loadInterFont);

  Future<void> pumpApp(WidgetTester tester, {required Size size}) async {
    tester.view.physicalSize = size;
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(
      MaterialApp.router(
        locale: const Locale('ru'),
        localizationsDelegates: const [
          AppLocalizations.delegate,
          ...GlobalMaterialLocalizations.delegates,
        ],
        supportedLocales: AppLocalizations.supportedLocales,
        routerConfig: AppRouter().config(),
      ),
    );
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 100));
  }

  Future<void> unmount(WidgetTester tester) async {
    await tester.pumpWidget(const SizedBox.shrink());
  }

  Future<void> settleNavigation(WidgetTester tester) async {
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));
  }

  testWidgets('на широком экране показывается только верхняя панель', (
    tester,
  ) async {
    await pumpApp(tester, size: const Size(1440, 900));

    expect(find.byType(HudAppBar), findsOneWidget);
    expect(find.byType(HudNavBar), findsNothing);
    expect(find.byType(HomeScreen), findsOneWidget);
    expect(tester.takeException(), isNull);

    await unmount(tester);
  });

  testWidgets('на узких экранах показывается только нижняя навигация', (
    tester,
  ) async {
    for (final size in [const Size(390, 844), const Size(768, 1024)]) {
      await pumpApp(tester, size: size);

      expect(find.byType(HudNavBar), findsOneWidget);
      expect(find.byType(HudAppBar), findsNothing);
      expect(find.text('01.ГЛАВНАЯ'), findsOneWidget);
      expect(find.text('02.КЕЙСЫ'), findsOneWidget);
      expect(find.text('03.ПРОФИЛЬ'), findsOneWidget);
      expect(find.text('04.UPLINK'), findsOneWidget);
      expect(tester.takeException(), isNull);

      await unmount(tester);
    }
  });

  testWidgets(
    'верхняя вкладка переключает раздел и состояние сохраняется при resize',
    (tester) async {
      await pumpApp(tester, size: const Size(1440, 900));

      await tester.tap(find.byKey(const ValueKey('hud-tab-1')));
      await settleNavigation(tester);

      expect(find.text('Projects Screen'), findsOneWidget);
      expect(tester.widget<HudAppBar>(find.byType(HudAppBar)).currentIndex, 1);

      tester.view.physicalSize = const Size(390, 844);
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 100));

      expect(find.byType(HudAppBar), findsNothing);
      expect(find.byType(HudNavBar), findsOneWidget);
      expect(find.text('Projects Screen'), findsOneWidget);
      expect(tester.widget<HudNavBar>(find.byType(HudNavBar)).currentIndex, 1);

      tester.view.physicalSize = const Size(1440, 900);
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 100));

      expect(find.byType(HudAppBar), findsOneWidget);
      expect(find.byType(HudNavBar), findsNothing);
      expect(tester.widget<HudAppBar>(find.byType(HudAppBar)).currentIndex, 1);

      await unmount(tester);
    },
  );

  testWidgets('нижняя навигация переключает раздел на мобильном', (
    tester,
  ) async {
    await pumpApp(tester, size: const Size(390, 844));

    await tester.tap(find.text('03.ПРОФИЛЬ'));
    await settleNavigation(tester);

    expect(find.text('ABOUT SCREEN'), findsOneWidget);
    expect(tester.widget<HudNavBar>(find.byType(HudNavBar)).currentIndex, 2);

    await unmount(tester);
  });
}
