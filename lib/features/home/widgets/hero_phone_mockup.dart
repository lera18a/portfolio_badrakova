import 'package:material_ui/material_ui.dart';
import 'package:portfolio_badrakova/core/ui/theme/theme.dart';
import 'package:portfolio_badrakova/features/home/widgets/home_styles.dart';
import 'package:portfolio_badrakova/l10n/l10n.dart';

/// Мокап приложения `PAINTER.EXE` для HUD-визуала первого экрана.
final class HeroPhoneMockup extends StatelessWidget {
  const HeroPhoneMockup({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final hud = HudPalette.dark;
    final screenTop = Color.lerp(hud.surfaceRaised, hud.accent, 0.16)!;
    final palette = [
      hud.text,
      hud.primary,
      hud.secondary,
      hud.danger,
      hud.accent,
      hud.success,
    ];

    return SizedBox(
      width: 264,
      height: 474,
      child: Container(
        padding: const EdgeInsets.all(8),
        decoration: ShapeDecoration(
          color: hud.surfaceRaised,
          shape: BeveledRectangleBorder(
            borderRadius: BorderRadius.circular(28),
            side: BorderSide(color: hud.primary, width: 1.8),
          ),
          shadows: [
            BoxShadow(
              color: hud.background.withValues(alpha: 0.7),
              blurRadius: 50,
              offset: const Offset(0, 24),
            ),
          ],
        ),
        child: Container(
          clipBehavior: Clip.antiAlias,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(22),
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [screenTop, hud.background],
            ),
          ),
          padding: const EdgeInsets.fromLTRB(14, 12, 14, 10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('9:41', style: HomeStyles.phoneTime),
                  Text('5G', style: HomeStyles.phoneG5),
                ],
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  Text(
                    l10n.homeVisualPhoneTitle,
                    style: HomeStyles.phoneTitle,
                  ),
                  const Spacer(),
                  Container(
                    width: 6,
                    height: 6,
                    decoration: BoxDecoration(
                      color: hud.danger,
                      shape: BoxShape.circle,
                    ),
                  ),
                  const SizedBox(width: 4),
                  Text(l10n.homePhoneRec, style: HomeStyles.phoneRec),
                ],
              ),
              const SizedBox(height: 8),
              Container(
                height: 232,
                width: double.infinity,
                clipBehavior: Clip.antiAlias,
                decoration: ShapeDecoration(
                  color: hud.surface,
                  shape: BeveledRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                    side: BorderSide(color: hud.border),
                  ),
                ),
                child: Stack(
                  children: [
                    Positioned.fill(
                      child: CustomPaint(painter: _PhoneCanvasPainter(hud: hud)),
                    ),
                    Positioned(
                      right: 12,
                      bottom: 10,
                      child: Text(
                        'X:148 Y:104',
                        style: HomeStyles.phoneCanvasLabel,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  for (var i = 0; i < palette.length; i++)
                    Padding(
                      padding: const EdgeInsets.only(right: 9),
                      child: Container(
                        width: 20,
                        height: 20,
                        decoration: BoxDecoration(
                          color: palette[i],
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: i == 1
                                ? hud.text.withValues(alpha: 0.7)
                                : Colors.transparent,
                            width: 1.2,
                          ),
                        ),
                      ),
                    ),
                ],
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  Container(
                    width: 86,
                    height: 28,
                    alignment: Alignment.center,
                    decoration: ShapeDecoration(
                      color: hud.primary,
                      shape: BeveledRectangleBorder(
                        borderRadius: BorderRadius.circular(6),
                      ),
                    ),
                    child: Text(
                      l10n.homePhoneBrush,
                      style: HomeStyles.phoneToolActive,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Container(
                    width: 82,
                    height: 28,
                    alignment: Alignment.center,
                    decoration: ShapeDecoration(
                      shape: BeveledRectangleBorder(
                        borderRadius: BorderRadius.circular(6),
                        side: BorderSide(
                          color: hud.text.withValues(alpha: 0.25),
                        ),
                      ),
                    ),
                    child: Text(
                      l10n.homePhoneEraser,
                      style: HomeStyles.phoneTool,
                    ),
                  ),
                  const Spacer(),
                  Container(
                    width: 24,
                    height: 24,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: hud.text.withValues(alpha: 0.4),
                        width: 1.4,
                      ),
                    ),
                    child: Container(
                      width: 5,
                      height: 5,
                      decoration: BoxDecoration(
                        color: hud.text,
                        shape: BoxShape.circle,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Container(
                width: double.infinity,
                height: 38,
                alignment: Alignment.center,
                decoration: ShapeDecoration(
                  color: hud.primary,
                  shape: BeveledRectangleBorder(
                    borderRadius: BorderRadius.circular(9),
                  ),
                ),
                child: Text(l10n.homePhoneSave, style: HomeStyles.phoneSave),
              ),
              const SizedBox(height: 6),
              Text(l10n.homePhoneSync, style: HomeStyles.phoneSync),
            ],
          ),
        ),
      ),
    );
  }
}

final class _PhoneCanvasPainter extends CustomPainter {
  const _PhoneCanvasPainter({required this.hud});

  final HudPalette hud;

  @override
  void paint(Canvas canvas, Size size) {
    final grid = Paint()
      ..color = hud.text.withValues(alpha: 0.05)
      ..strokeWidth = 1;
    for (double x = 0; x <= size.width; x += size.width / 3) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), grid);
    }
    for (double y = 0; y <= size.height; y += size.height / 3) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), grid);
    }

    Paint stroke(Color color, double width) => Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = width
      ..strokeCap = StrokeCap.round;

    final w = size.width;
    final h = size.height;

    final s1 = Path()
      ..moveTo(w * 0.1, h * 0.28)
      ..cubicTo(w * 0.22, h * 0.06, w * 0.38, h * 0.08, w * 0.52, h * 0.3)
      ..cubicTo(w * 0.64, h * 0.48, w * 0.78, h * 0.44, w * 0.9, h * 0.14);
    canvas.drawPath(s1, stroke(hud.accent, 12));

    final s2 = Path()
      ..moveTo(w * 0.06, h * 0.54)
      ..cubicTo(w * 0.2, h * 0.4, w * 0.36, h * 0.72, w * 0.52, h * 0.54)
      ..cubicTo(w * 0.68, h * 0.38, w * 0.82, h * 0.46, w * 0.94, h * 0.58);
    canvas.drawPath(s2, stroke(hud.secondary, 14));

    final s3 = Path()
      ..moveTo(w * 0.14, h * 0.82)
      ..cubicTo(w * 0.28, h * 0.68, w * 0.44, h * 0.9, w * 0.62, h * 0.78);
    canvas.drawPath(s3, stroke(hud.primary, 11));

    final s4 = Path()
      ..moveTo(w * 0.74, h * 0.2)
      ..cubicTo(w * 0.83, h * 0.26, w * 0.83, h * 0.44, w * 0.74, h * 0.56);
    canvas.drawPath(s4, stroke(hud.text, 5));

    canvas.drawCircle(
      Offset(w * 0.86, h * 0.46),
      13,
      Paint()..color = hud.danger,
    );
    canvas.drawCircle(
      Offset(w * 0.78, h * 0.36),
      4,
      Paint()..color = hud.text,
    );
  }

  @override
  bool shouldRepaint(covariant _PhoneCanvasPainter oldDelegate) {
    return oldDelegate.hud != hud;
  }
}
