import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:portfolio_badrakova/core/ui/widgets/scanline_reveal.dart';

void main() {
  Widget wrap(Widget child) => MaterialApp(
    home: Scaffold(body: Center(child: child)),
  );

  testWidgets('в процессе раскрытия видна сканлайн-линия и неполная прозрачность', (
    tester,
  ) async {
    await tester.pumpWidget(
      wrap(
        const ScanlineReveal(
          progress: 0.5,
          child: Text('HERO BLOCK'),
        ),
      ),
    );

    expect(find.text('HERO BLOCK'), findsOneWidget);
    expect(find.byKey(const ValueKey('scanline-sweep')), findsOneWidget);
    final opacity = tester.widget<Opacity>(
      find.ancestor(of: find.text('HERO BLOCK'), matching: find.byType(Opacity)),
    );
    expect(opacity.opacity, lessThan(1));
  });

  testWidgets('в конце раскрытия блок без обёрток и линии', (tester) async {
    await tester.pumpWidget(
      wrap(
        const ScanlineReveal(
          progress: 1,
          child: Text('HERO BLOCK'),
        ),
      ),
    );

    expect(find.text('HERO BLOCK'), findsOneWidget);
    expect(find.byKey(const ValueKey('scanline-sweep')), findsNothing);
    expect(
      find.ancestor(of: find.text('HERO BLOCK'), matching: find.byType(Opacity)),
      findsNothing,
    );
  });

  testWidgets('при выключенной анимации блок сразу в финальном состоянии', (
    tester,
  ) async {
    await tester.pumpWidget(
      wrap(
        const ScanlineReveal(
          progress: 0,
          enabled: false,
          child: Text('HERO BLOCK'),
        ),
      ),
    );

    expect(find.text('HERO BLOCK'), findsOneWidget);
    expect(find.byKey(const ValueKey('scanline-sweep')), findsNothing);
    expect(
      find.ancestor(of: find.text('HERO BLOCK'), matching: find.byType(Opacity)),
      findsNothing,
    );
  });
}
