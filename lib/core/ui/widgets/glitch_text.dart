import 'package:material_ui/material_ui.dart';
import 'package:portfolio_badrakova/core/ui/theme/theme.dart';

/// Заголовок с кратковременным RGB-сдвигом и срезами строк.
///
/// [progress] — значение входной анимации 0..1: глитч активен только в начале
/// (первые ~420 ms), затем остаётся чистый основной текст.
final class GlitchText extends StatelessWidget {
  const GlitchText({
    super.key,
    required this.text,
    required this.style,
    this.progress = 1,
    this.enabled = true,
    this.textAlign,
    this.maxLines,
  });

  static const double _glitchFraction = 0.35;

  final String text;
  final TextStyle style;
  final double progress;
  final bool enabled;
  final TextAlign? textAlign;
  final int? maxLines;

  double get _intensity {
    if (!enabled || progress >= _glitchFraction) {
      return 0;
    }
    final t = (progress / _glitchFraction).clamp(0.0, 1.0);
    return 1 - Curves.easeOut.transform(t);
  }

  @override
  Widget build(BuildContext context) {
    final hud = HudPalette.dark;
    final k = _intensity;
    final mainText = Text(
      text,
      key: const ValueKey('glitch-main'),
      style: style,
      textAlign: textAlign,
      maxLines: maxLines,
      overflow: maxLines != null ? TextOverflow.ellipsis : null,
    );

    if (k <= 0) {
      return mainText;
    }

    final shiftX = 4 * k;
    final shiftY = 2 * k;

    return Stack(
      clipBehavior: Clip.none,
      alignment: Alignment.topLeft,
      children: [
        Transform.translate(
          offset: Offset(-shiftX, shiftY),
          child: Opacity(
            opacity: 0.55 * k,
            child: Text(
              text,
              key: const ValueKey('glitch-copy-cyan'),
              style: style.copyWith(color: hud.secondary),
              textAlign: textAlign,
              maxLines: maxLines,
              overflow: maxLines != null ? TextOverflow.ellipsis : null,
            ),
          ),
        ),
        Transform.translate(
          offset: Offset(shiftX, -shiftY),
          child: Opacity(
            opacity: 0.5 * k,
            child: Text(
              text,
              key: const ValueKey('glitch-copy-red'),
              style: style.copyWith(color: hud.danger),
              textAlign: textAlign,
              maxLines: maxLines,
              overflow: maxLines != null ? TextOverflow.ellipsis : null,
            ),
          ),
        ),
        mainText,
        Positioned.fill(
          child: IgnorePointer(
            child: CustomPaint(
              key: const ValueKey('glitch-slices'),
              painter: _GlitchSlicesPainter(
                intensity: k,
                colorA: hud.secondary,
                colorB: hud.danger,
              ),
            ),
          ),
        ),
      ],
    );
  }
}

final class _GlitchSlicesPainter extends CustomPainter {
  const _GlitchSlicesPainter({
    required this.intensity,
    required this.colorA,
    required this.colorB,
  });

  final double intensity;
  final Color colorA;
  final Color colorB;

  @override
  void paint(Canvas canvas, Size size) {
    final k = intensity.clamp(0.0, 1.0);
    final paintA = Paint()
      ..color = colorA.withValues(alpha: 0.35 * k);
    final paintB = Paint()
      ..color = colorB.withValues(alpha: 0.3 * k);

    final y1 = size.height * (0.28 + 0.04 * (1 - k));
    final y2 = size.height * (0.62 - 0.03 * (1 - k));
    final barHeight = (size.height * 0.07).clamp(5.0, 10.0);

    canvas.drawRect(
      Rect.fromLTWH(size.width * 0.06 * k, y1, size.width * 0.58, barHeight),
      paintA,
    );
    canvas.drawRect(
      Rect.fromLTWH(size.width * 0.22, y2, size.width * (0.4 + 0.18 * k), barHeight),
      paintB,
    );
  }

  @override
  bool shouldRepaint(covariant _GlitchSlicesPainter oldDelegate) {
    return oldDelegate.intensity != intensity ||
        oldDelegate.colorA != colorA ||
        oldDelegate.colorB != colorB;
  }
}
