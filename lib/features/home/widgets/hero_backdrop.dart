import 'package:material_ui/material_ui.dart';
import 'package:portfolio_badrakova/core/ui/theme/theme.dart';

/// Фон первого экрана: сетка, сканлайны и неоновые свечения.
final class HeroBackdrop extends StatelessWidget {
  const HeroBackdrop({super.key, this.glow});

  /// Необязательная пульсация свечений 0..1. При `null` свечения статичны.
  final Animation<double>? glow;

  @override
  Widget build(BuildContext context) {
    final hud = HudPalette.dark;
    final pulse = glow ?? const AlwaysStoppedAnimation<double>(0.5);

    return IgnorePointer(
      child: Stack(
        fit: StackFit.expand,
        children: [
          CustomPaint(
            key: const ValueKey('home-backdrop'),
            painter: _BackdropPainter(
              lineColor: hud.text.withValues(alpha: 0.04),
              scanColor: hud.background.withValues(alpha: 0.35),
            ),
          ),
          AnimatedBuilder(
            animation: pulse,
            builder: (context, _) {
              final value = pulse.value;
              return Stack(
                fit: StackFit.expand,
                children: [
                  Positioned(
                    left: -140,
                    top: -180,
                    width: 620,
                    height: 540,
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        gradient: RadialGradient(
                          colors: [
                            hud.secondary.withValues(
                              alpha: 0.13 + 0.08 * value,
                            ),
                            Colors.transparent,
                          ],
                        ),
                      ),
                    ),
                  ),
                  Positioned(
                    right: -120,
                    top: -160,
                    width: 540,
                    height: 520,
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        gradient: RadialGradient(
                          colors: [
                            hud.primary.withValues(
                              alpha: 0.10 + 0.07 * value,
                            ),
                            Colors.transparent,
                          ],
                        ),
                      ),
                    ),
                  ),
                  Positioned(
                    right: 80,
                    bottom: -200,
                    width: 520,
                    height: 460,
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        gradient: RadialGradient(
                          colors: [
                            hud.accent.withValues(
                              alpha: 0.10 + 0.05 * value,
                            ),
                            Colors.transparent,
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              );
            },
          ),
        ],
      ),
    );
  }
}

final class _BackdropPainter extends CustomPainter {
  const _BackdropPainter({required this.lineColor, required this.scanColor});

  final Color lineColor;
  final Color scanColor;

  @override
  void paint(Canvas canvas, Size size) {
    final gridPaint = Paint()
      ..color = lineColor
      ..strokeWidth = 1;
    for (double x = 0; x <= size.width; x += 96) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), gridPaint);
    }
    for (double y = 0; y <= size.height; y += 86) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), gridPaint);
    }

    final scanPaint = Paint()
      ..color = scanColor
      ..strokeWidth = 1;
    for (double y = 0; y <= size.height; y += 8) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), scanPaint);
    }
  }

  @override
  bool shouldRepaint(covariant _BackdropPainter oldDelegate) {
    return oldDelegate.lineColor != lineColor ||
        oldDelegate.scanColor != scanColor;
  }
}
