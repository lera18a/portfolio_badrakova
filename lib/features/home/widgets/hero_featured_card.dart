import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';
import 'package:portfolio_badrakova/core/ui/theme/theme.dart';
import 'package:portfolio_badrakova/features/home/widgets/home_styles.dart';
import 'package:portfolio_badrakova/l10n/l10n.dart';

/// Featured-карточка Painter для узких экранов.
final class HeroFeaturedCard extends StatelessWidget {
  const HeroFeaturedCard({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final hud = HudPalette.dark;
    final topTint = Color.lerp(hud.surfaceRaised, hud.accent, 0.22)!;

    return Container(
      width: double.infinity,
      height: 186,
      padding: const EdgeInsets.all(16),
      decoration: ShapeDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [topTint, hud.surfaceRaised, hud.background],
        ),
        shape: BeveledRectangleBorder(
          borderRadius: BorderRadius.circular(18),
          side: BorderSide(
            color: hud.accent.withValues(alpha: 0.65),
            width: 1.4,
          ),
        ),
        shadows: [
          BoxShadow(
            color: hud.background.withValues(alpha: 0.6),
            blurRadius: 28,
            offset: const Offset(0, 12),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 5,
                ),
                decoration: BoxDecoration(
                  color: hud.text.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(13),
                ),
                child: Text(
                  l10n.homeFeaturedBadge,
                  style: HomeStyles.featuredBadge,
                ),
              ),
              const Spacer(),
              Container(
                width: 6,
                height: 6,
                decoration: BoxDecoration(
                  color: hud.success,
                  shape: BoxShape.circle,
                ),
              ),
              const SizedBox(width: 5),
              Text(
                l10n.homeFeaturedStatus,
                style: HomeStyles.featuredStatus,
              ),
              const SizedBox(width: 10),
              Container(
                width: 32,
                height: 32,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: hud.primary,
                  shape: BoxShape.circle,
                ),
                child: Text(
                  '↗',
                  style: TextStyle(
                    fontFamily: 'Inter',
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                    color: hud.background,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Expanded(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Expanded(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        l10n.homeFeaturedTitle,
                        style: HomeStyles.featuredTitle,
                      ),
                      const SizedBox(height: 2),
                      Text(
                        l10n.homeFeaturedSubtitle,
                        style: HomeStyles.featuredSubtitle,
                      ),
                      const SizedBox(height: 12),
                      Text(
                        l10n.homeFeaturedStack,
                        style: HomeStyles.featuredStack,
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 10),
                Transform.rotate(
                  angle: 6 * math.pi / 180,
                  child: Container(
                    width: 92,
                    height: 98,
                    decoration: ShapeDecoration(
                      color: hud.text,
                      shape: BeveledRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    child: CustomPaint(
                      painter: _FeaturedCanvasPainter(hud: hud),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

final class _FeaturedCanvasPainter extends CustomPainter {
  const _FeaturedCanvasPainter({required this.hud});

  final HudPalette hud;

  @override
  void paint(Canvas canvas, Size size) {
    Paint stroke(Color color, double width) => Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = width
      ..strokeCap = StrokeCap.round;

    final s1 = Path()
      ..moveTo(size.width * 0.14, size.height * 0.28)
      ..cubicTo(
        size.width * 0.25,
        size.height * 0.08,
        size.width * 0.38,
        size.height * 0.1,
        size.width * 0.52,
        size.height * 0.3,
      )
      ..cubicTo(
        size.width * 0.64,
        size.height * 0.48,
        size.width * 0.78,
        size.height * 0.36,
        size.width * 0.88,
        size.height * 0.16,
      );
    canvas.drawPath(s1, stroke(hud.accent, 5.5));

    final s2 = Path()
      ..moveTo(size.width * 0.1, size.height * 0.52)
      ..cubicTo(
        size.width * 0.24,
        size.height * 0.38,
        size.width * 0.4,
        size.height * 0.7,
        size.width * 0.56,
        size.height * 0.52,
      )
      ..cubicTo(
        size.width * 0.7,
        size.height * 0.38,
        size.width * 0.84,
        size.height * 0.44,
        size.width * 0.92,
        size.height * 0.6,
      );
    canvas.drawPath(s2, stroke(hud.secondary, 6));

    final s3 = Path()
      ..moveTo(size.width * 0.2, size.height * 0.78)
      ..cubicTo(
        size.width * 0.32,
        size.height * 0.66,
        size.width * 0.46,
        size.height * 0.86,
        size.width * 0.64,
        size.height * 0.76,
      );
    canvas.drawPath(s3, stroke(hud.primary, 5));

    canvas.drawCircle(
      Offset(size.width * 0.74, size.height * 0.48),
      7,
      Paint()..color = hud.danger,
    );
  }

  @override
  bool shouldRepaint(covariant _FeaturedCanvasPainter oldDelegate) {
    return oldDelegate.hud != hud;
  }
}
