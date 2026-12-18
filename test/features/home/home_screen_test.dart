import 'package:flutter/gestures.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:portfolio_badrakova/core/config/app_config.dart';
import 'package:portfolio_badrakova/core/routes/app_router.dart';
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

  Future<void> pumpApp(
    WidgetTester tester, {
    required Size size,
    Locale locale = const Locale('ru'),
    bool disableAnimations = false,
  }) async {
    tester.view.physicalSize = size;
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(
      MaterialApp.router(
        locale: locale,
        localizationsDelegates: const [
          AppLocalizations.delegate,
          ...GlobalMaterialLocalizations.delegates,
        ],
        supportedLocales: AppLocalizations.supportedLocales,
        routerConfig: AppRouter().config(),
        builder: disableAnimations
            ? (context, child) => MediaQuery(
                data: MediaQuery.of(context).copyWith(disableAnimations: true),
                child: child!,
              )
            : null,
      ),
    );
    await tester.pump();
  }

  Future<void> finishEntrance(WidgetTester tester) async {
    await tester.pump(const Duration(milliseconds: 1300));
  }

  Future<void> unmount(WidgetTester tester) async {
    await tester.pumpWidget(const SizedBox.shrink());
  }

  Future<void> settleTab(WidgetTester tester) async {
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));
  }

  testWidgets('широкий экран показывает hero по FigCraft', (tester) async {
    await pumpApp(tester, size: const Size(1440, 900));
    await finishEntrance(tester);

    expect(find.byType(HudAppBar), findsOneWidget);
    expect(find.byType(HudNavBar), findsNothing);
    expect(find.text(AppConfig.ownerLastName), findsOneWidget);
    expect(find.text(AppConfig.ownerFirstName), findsOneWidget);
    expect(
      find.text('СОБИРАЮ ИНТЕРФЕЙСЫ, КОТОРЫЕ НЕ ЛОМАЮТСЯ.'),
      findsOneWidget,
    );
    expect(find.text('СМОТРЕТЬ КЕЙСЫ ↘'), findsOneWidget);
    expect(find.text('СВЯЗАТЬСЯ ↗'), findsOneWidget);
    expect(find.text('2+'), findsOneWidget);
    expect(find.text('04'), findsOneWidget);
    expect(find.text('B1'), findsOneWidget);
    expect(find.text('> SYS.LOG // 2026'), findsOneWidget);
    expect(find.byKey(const ValueKey('home-hero-visual')), findsOneWidget);
    expect(find.text('PAINTER.EXE'), findsOneWidget);
    expect(tester.takeException(), isNull);

    await unmount(tester);
  });

  testWidgets('узкие экраны показывают мобильный стек с featured-карточкой', (
    tester,
  ) async {
    for (final size in [const Size(390, 844), const Size(768, 1024)]) {
      await pumpApp(tester, size: size);
      await finishEntrance(tester);

      expect(find.byType(HudNavBar), findsOneWidget);
      expect(find.byType(HudAppBar), findsNothing);
      expect(find.byKey(const ValueKey('home-featured-card')), findsOneWidget);
      expect(find.byKey(const ValueKey('home-hero-visual')), findsNothing);
      expect(find.byKey(const ValueKey('hero-reticle-cursor')), findsNothing);
      expect(find.text('СМОТРЕТЬ КЕЙСЫ ↘'), findsOneWidget);
      expect(find.text('СВЯЗАТЬСЯ ↗'), findsOneWidget);
      expect(tester.takeException(), isNull);

      await unmount(tester);
    }
  });

  testWidgets('hero не переполняется на ширине 1200 и 1440', (tester) async {
    for (final size in [const Size(1200, 900), const Size(1440, 900)]) {
      await pumpApp(tester, size: size);
      await finishEntrance(tester);

      expect(find.byKey(const ValueKey('home-hero-visual')), findsOneWidget);
      expect(tester.takeException(), isNull);

      await unmount(tester);
    }
  });

  testWidgets('CTA переключает разделы Projects и Contact', (tester) async {
    await pumpApp(tester, size: const Size(1440, 900));
    await finishEntrance(tester);

    await tester.tap(find.byKey(const ValueKey('home-cta-projects')));
    await settleTab(tester);
    expect(find.text('Projects Screen'), findsOneWidget);

    await unmount(tester);

    await pumpApp(tester, size: const Size(1440, 900));
    await finishEntrance(tester);

    await tester.tap(find.byKey(const ValueKey('home-cta-contact')));
    await settleTab(tester);
    expect(find.text('Contact Screen'), findsOneWidget);

    await unmount(tester);
  });

  testWidgets('входная glitch-анимация запускается и завершается', (
    tester,
  ) async {
    await pumpApp(tester, size: const Size(1440, 900));

    expect(find.byKey(const ValueKey('glitch-copy-cyan')), findsOneWidget);
    expect(find.byKey(const ValueKey('glitch-copy-red')), findsOneWidget);
    expect(
      find.ancestor(
        of: find.byKey(const ValueKey('home-cta-projects')),
        matching: find.byType(Opacity),
      ),
      findsWidgets,
    );

    await tester.pump(const Duration(milliseconds: 600));
    expect(find.byKey(const ValueKey('glitch-copy-cyan')), findsNothing);

    await tester.pump(const Duration(milliseconds: 700));
    expect(find.byKey(const ValueKey('glitch-copy-cyan')), findsNothing);
    expect(find.byKey(const ValueKey('glitch-copy-red')), findsNothing);
    expect(find.byKey(const ValueKey('glitch-main')), findsOneWidget);
    expect(
      find.ancestor(
        of: find.byKey(const ValueKey('home-cta-projects')),
        matching: find.byType(Opacity),
      ),
      findsNothing,
    );

    await tester.pump(const Duration(seconds: 1));
    expect(find.byKey(const ValueKey('glitch-copy-cyan')), findsNothing);
    expect(find.byKey(const ValueKey('glitch-main')), findsOneWidget);

    await unmount(tester);
  });

  testWidgets('reduce motion показывает контент сразу и отключает эффекты', (
    tester,
  ) async {
    await pumpApp(
      tester,
      size: const Size(1440, 900),
      disableAnimations: true,
    );
    await tester.pump();

    expect(find.byKey(const ValueKey('glitch-copy-cyan')), findsNothing);
    expect(find.byKey(const ValueKey('glitch-copy-red')), findsNothing);
    expect(
      find.ancestor(
        of: find.byKey(const ValueKey('home-cta-projects')),
        matching: find.byType(Opacity),
      ),
      findsNothing,
    );
    expect(find.byKey(const ValueKey('hero-sweep')), findsNothing);

    await tester.tap(find.byKey(const ValueKey('home-cta-projects')));
    await settleTab(tester);
    expect(find.text('Projects Screen'), findsOneWidget);

    await unmount(tester);
  });

  testWidgets('hover показывает ретикл и наклоняет мокап, уход возвращает нейтраль', (
    tester,
  ) async {
    await pumpApp(tester, size: const Size(1440, 900));
    await finishEntrance(tester);

    final initialTilt = tester
        .widget<Transform>(find.byKey(const ValueKey('hero-phone-tilt')))
        .transform
        .storage
        .toList();

    final visualCenter = tester.getCenter(
      find.byKey(const ValueKey('hero-visual-area')),
    );
    final gesture = await tester.createGesture(kind: PointerDeviceKind.mouse);
    await gesture.addPointer(location: visualCenter);
    await tester.pump();
    await gesture.moveTo(visualCenter + const Offset(40, 30));
    await tester.pump();

    expect(find.byKey(const ValueKey('hero-reticle-cursor')), findsOneWidget);

    await tester.pump(const Duration(milliseconds: 220));
    final movedTilt = tester
        .widget<Transform>(find.byKey(const ValueKey('hero-phone-tilt')))
        .transform
        .storage
        .toList();
    expect(movedTilt, isNot(equals(initialTilt)));

    await gesture.removePointer();
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 220));

    expect(find.byKey(const ValueKey('hero-reticle-cursor')), findsNothing);
    final restoredTilt = tester
        .widget<Transform>(find.byKey(const ValueKey('hero-phone-tilt')))
        .transform
        .storage
        .toList();
    expect(restoredTilt, equals(initialTilt));

    await unmount(tester);
  });

  testWidgets('подписи первого экрана локализованы для en', (tester) async {
    await pumpApp(
      tester,
      size: const Size(1440, 900),
      locale: const Locale('en'),
    );
    await finishEntrance(tester);

    expect(find.text('VIEW CASES ↘'), findsOneWidget);
    expect(find.text('GET IN TOUCH ↗'), findsOneWidget);
    expect(
      find.text("I BUILD INTERFACES THAT DON'T BREAK."),
      findsOneWidget,
    );
    expect(find.text(AppConfig.ownerLastName), findsOneWidget);
    expect(find.text(AppConfig.ownerFirstName), findsOneWidget);

    await unmount(tester);
  });

  testWidgets('размонтирование освобождает контроллеры и тикеры', (
    tester,
  ) async {
    await pumpApp(tester, size: const Size(1440, 900));
    await finishEntrance(tester);

    await unmount(tester);
    await tester.pump(const Duration(seconds: 2));

    expect(tester.takeException(), isNull);
  });
}
