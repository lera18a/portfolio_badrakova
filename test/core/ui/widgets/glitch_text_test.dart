import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:portfolio_badrakova/core/ui/widgets/glitch_text.dart';

void main() {
  Widget wrap(Widget child) => MaterialApp(
    home: Scaffold(body: Center(child: child)),
  );

  const style = TextStyle(fontSize: 32, fontWeight: FontWeight.w700);

  testWidgets('в начале анимации видны RGB-дубли и срезы', (tester) async {
    await tester.pumpWidget(
      wrap(const GlitchText(text: 'BADRAKOVA', style: style, progress: 0)),
    );

    expect(find.byKey(const ValueKey('glitch-main')), findsOneWidget);
    expect(find.byKey(const ValueKey('glitch-copy-cyan')), findsOneWidget);
    expect(find.byKey(const ValueKey('glitch-copy-red')), findsOneWidget);
    expect(find.byKey(const ValueKey('glitch-slices')), findsOneWidget);
  });

  testWidgets('в конце анимации остаётся только основной текст', (tester) async {
    await tester.pumpWidget(
      wrap(const GlitchText(text: 'BADRAKOVA', style: style, progress: 1)),
    );

    expect(find.text('BADRAKOVA'), findsOneWidget);
    expect(find.byKey(const ValueKey('glitch-copy-cyan')), findsNothing);
    expect(find.byKey(const ValueKey('glitch-copy-red')), findsNothing);
    expect(find.byKey(const ValueKey('glitch-slices')), findsNothing);
  });

  testWidgets('при выключенной анимации дубли не показываются', (tester) async {
    await tester.pumpWidget(
      wrap(
        const GlitchText(
          text: 'BADRAKOVA',
          style: style,
          progress: 0,
          enabled: false,
        ),
      ),
    );

    expect(find.text('BADRAKOVA'), findsOneWidget);
    expect(find.byKey(const ValueKey('glitch-copy-cyan')), findsNothing);
    expect(find.byKey(const ValueKey('glitch-copy-red')), findsNothing);
    expect(find.byKey(const ValueKey('glitch-slices')), findsNothing);
  });
}
