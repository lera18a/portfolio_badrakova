import 'package:material_ui/material_ui.dart';
import 'package:portfolio_badrakova/core/ui/theme/theme.dart';

/// Появление блока с fade + подъёмом и пробегающей сканлайн-линией.
///
/// [progress] — значение анимации 0..1. При `progress >= 1` или `enabled == false`
/// возвращает [child] без обёрток и без линии.
final class ScanlineReveal extends StatelessWidget {
  const ScanlineReveal({
    super.key,
    required this.child,
    this.progress = 1,
    this.enabled = true,
    this.slideOffset = 16,
    this.lineColor,
  });

  final Widget child;
  final double progress;
  final bool enabled;
  final double slideOffset;
  final Color? lineColor;

  @override
  Widget build(BuildContext context) {
    final t = enabled ? progress.clamp(0.0, 1.0) : 1.0;
    if (t >= 1.0) {
      return child;
    }

    final opacity = Curves.easeOutCubic.transform(t);
    final dy = (1 - opacity) * slideOffset;
    final color = lineColor ?? HudPalette.dark.secondary;

    return Stack(
      clipBehavior: Clip.none,
      children: [
        Opacity(
          opacity: opacity,
          child: Transform.translate(offset: Offset(0, dy), child: child),
        ),
        Positioned.fill(
          child: IgnorePointer(
            child: CustomPaint(
              key: const ValueKey('scanline-sweep'),
              painter: _ScanlinePainter(progress: t, color: color),
            ),
          ),
        ),
      ],
    );
  }
}

final class _ScanlinePainter extends CustomPainter {
  const _ScanlinePainter({required this.progress, required this.color});

  final double progress;
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final y = (size.height * progress).clamp(0.0, size.height);
    final glowPaint = Paint()
      ..color = color.withValues(alpha: 0.18);
    final linePaint = Paint()
      ..color = color.withValues(alpha: 0.85);

    canvas.drawRect(Rect.fromLTWH(0, y - 5, size.width, 10), glowPaint);
    canvas.drawRect(Rect.fromLTWH(0, y - 1, size.width, 2), linePaint);
  }

  @override
  bool shouldRepaint(covariant _ScanlinePainter oldDelegate) {
    return oldDelegate.progress != progress || oldDelegate.color != color;
  }
}
