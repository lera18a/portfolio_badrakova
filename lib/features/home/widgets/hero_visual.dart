import 'dart:math' as math;

import 'package:flutter/gestures.dart';
import 'package:material_ui/material_ui.dart';
import 'package:portfolio_badrakova/core/ui/theme/theme.dart';
import 'package:portfolio_badrakova/features/home/widgets/hero_phone_mockup.dart';
import 'package:portfolio_badrakova/features/home/widgets/home_styles.dart';
import 'package:portfolio_badrakova/l10n/l10n.dart';

/// HUD-визуал первого экрана: ретикл, мокап PAINTER.EXE, плавающие панели.
///
/// Поддерживает hover-ретикл с лагом и 3D-наклон мокапа на широких экранах
/// с мышью. Все циклы приходят снаружи как [Animation] (null — статичный режим).
final class HeroVisual extends StatefulWidget {
  const HeroVisual({
    super.key,
    this.spin,
    this.sweep,
    this.glow,
    this.float,
    this.hoverEnabled = true,
  });

  final Animation<double>? spin;
  final Animation<double>? sweep;
  final Animation<double>? glow;
  final Animation<double>? float;
  final bool hoverEnabled;

  @override
  State<HeroVisual> createState() => _HeroVisualState();
}

final class _HeroVisualState extends State<HeroVisual> {
  static const Size _visualSize = Size(560, 640);

  bool _pointerInside = false;
  Offset _pointer = Offset.zero;
  Offset _normalized = Offset.zero;

  void _setPointer(Offset localPosition) {
    if (!widget.hoverEnabled) {
      return;
    }
    final pos = Offset(
      localPosition.dx.clamp(0.0, _visualSize.width),
      localPosition.dy.clamp(0.0, _visualSize.height),
    );
    setState(() {
      _pointerInside = true;
      _pointer = pos;
      _normalized = Offset(
        ((pos.dx / _visualSize.width) * 2 - 1).clamp(-1.0, 1.0),
        ((pos.dy / _visualSize.height) * 2 - 1).clamp(-1.0, 1.0),
      );
    });
  }

  void _handleEnter(PointerEnterEvent event) {
    if (event.kind == PointerDeviceKind.mouse) {
      _setPointer(event.localPosition);
    }
  }

  void _handleHover(PointerHoverEvent event) {
    if (event.kind == PointerDeviceKind.mouse) {
      _setPointer(event.localPosition);
    }
  }

  void _handleExit(PointerExitEvent event) {
    if (event.kind != PointerDeviceKind.mouse) {
      return;
    }
    setState(() {
      _pointerInside = false;
      _normalized = Offset.zero;
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final hud = HudPalette.dark;
    final animations = <Listenable>[
      if (widget.spin != null) widget.spin!,
      if (widget.sweep != null) widget.sweep!,
      if (widget.glow != null) widget.glow!,
      if (widget.float != null) widget.float!,
    ];

    return FittedBox(
      fit: BoxFit.scaleDown,
      child: SizedBox(
        width: _visualSize.width,
        height: _visualSize.height,
        child: MouseRegion(
          key: const ValueKey('hero-visual-area'),
          onEnter: _handleEnter,
          onHover: _handleHover,
          onExit: _handleExit,
          child: AnimatedBuilder(
            animation: Listenable.merge(animations),
            builder: (context, _) {
              final spin = widget.spin?.value ?? 0;
              final sweep = widget.sweep?.value ?? 0;
              final glow = widget.glow?.value ?? 0.5;
              final floatProgress = widget.float?.value ?? 0.5;
              final floatY = (floatProgress - 0.5) * 12;

              return Stack(
                clipBehavior: Clip.none,
                children: [
                  Positioned(
                    left: 80,
                    top: 64,
                    width: 400,
                    height: 400,
                    child: RepaintBoundary(
                      child: CustomPaint(
                        key: const ValueKey('hero-reticle'),
                        painter: _HeroReticlePainter(
                          hud: hud,
                          spin: spin,
                          glow: glow,
                        ),
                      ),
                    ),
                  ),
                  if (widget.sweep != null)
                    Positioned(
                      left: 24,
                      top: 96,
                      width: 512,
                      height: 520,
                      child: IgnorePointer(
                        child: RepaintBoundary(
                          child: CustomPaint(
                            key: const ValueKey('hero-sweep'),
                            painter: _VisualSweepPainter(
                              progress: sweep,
                              color: hud.secondary,
                            ),
                          ),
                        ),
                      ),
                    ),
                  Positioned(
                    left: 28,
                    top: 10,
                    child: Text(
                      l10n.homeVisualTarget,
                      style: HomeStyles.visualTarget,
                    ),
                  ),
                  Positioned(
                    right: 26,
                    top: 10,
                    child: Text(
                      l10n.homeVisualSync,
                      style: HomeStyles.visualSync,
                    ),
                  ),
                  Positioned(
                    left: 8,
                    top: 44,
                    child: _VisualPanel(
                      width: 196,
                      height: 80,
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            l10n.homeVisualOperatorStatus,
                            style: HomeStyles.visualLabel,
                          ),
                          const SizedBox(height: 3),
                          Row(
                            children: [
                              Container(
                                width: 7,
                                height: 7,
                                decoration: BoxDecoration(
                                  color: hud.success,
                                  shape: BoxShape.circle,
                                ),
                              ),
                              const SizedBox(width: 6),
                              Text(
                                l10n.homeVisualOperatorValue,
                                style: HomeStyles.visualStatusValue,
                              ),
                            ],
                          ),
                          const SizedBox(height: 3),
                          Text(
                            l10n.homeVisualOperatorId,
                            style: HomeStyles.visualDim,
                          ),
                        ],
                      ),
                    ),
                  ),
                  Positioned(
                    left: 424,
                    top: 78,
                    child: _VisualPanel(
                      width: 128,
                      height: 92,
                      borderColor: hud.primary,
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            l10n.homeVisualFrameRate,
                            style: HomeStyles.visualLabel,
                          ),
                          const SizedBox(height: 2),
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              Text('60', style: HomeStyles.visualFpsValue),
                              const SizedBox(width: 5),
                              Padding(
                                padding: const EdgeInsets.only(bottom: 4),
                                child: Text(
                                  l10n.homeVisualFps,
                                  style: HomeStyles.visualFpsLabel,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 5),
                          ClipRRect(
                            borderRadius: BorderRadius.circular(2),
                            child: SizedBox(
                              height: 4,
                              child: Row(
                                children: [
                                  Expanded(
                                    flex: 9,
                                    child: Container(color: hud.primary),
                                  ),
                                  Expanded(
                                    flex: 1,
                                    child: Container(color: hud.borderStrong),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  Positioned(
                    left: 0,
                    top: 356,
                    child: _VisualPanel(
                      width: 208,
                      height: 82,
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Container(
                                width: 8,
                                height: 8,
                                decoration: BoxDecoration(
                                  color: hud.secondary,
                                  shape: BoxShape.circle,
                                ),
                              ),
                              const SizedBox(width: 7),
                              Text(
                                l10n.homeVisualFirestoreTitle,
                                style: HomeStyles.visualCyanTitle,
                              ),
                            ],
                          ),
                          const SizedBox(height: 5),
                          Text(
                            l10n.homeVisualFirestoreSubtitle,
                            style: HomeStyles.visualCyanSubtitle,
                          ),
                          const SizedBox(height: 6),
                          Container(
                            width: 76,
                            height: 2,
                            color: hud.secondary,
                          ),
                        ],
                      ),
                    ),
                  ),
                  Positioned(
                    left: 430,
                    top: 366,
                    child: _VisualPanel(
                      width: 122,
                      height: 112,
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            l10n.homeVisualStackTitle,
                            style: HomeStyles.visualLabel,
                          ),
                          const SizedBox(height: 2),
                          Text(
                            l10n.homeVisualStackValue,
                            style: HomeStyles.visualStackValue,
                          ),
                          const SizedBox(height: 1),
                          Text(
                            l10n.homeVisualStackSubtitle,
                            style: HomeStyles.visualStackSubtitle,
                          ),
                          const SizedBox(height: 6),
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              for (final height in [7.0, 11.0, 15.0, 20.0])
                                Padding(
                                  padding: const EdgeInsets.only(right: 3),
                                  child: Container(
                                    width: 12,
                                    height: height,
                                    decoration: BoxDecoration(
                                      color: hud.danger,
                                      borderRadius: BorderRadius.circular(2),
                                    ),
                                  ),
                                ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                  Positioned(
                    left: 8,
                    top: 588,
                    child: _VisualPanel(
                      width: 240,
                      height: 42,
                      borderColor: hud.primary,
                      padding: EdgeInsets.zero,
                      child: Center(
                        child: Text(
                          l10n.homeVisualTiltHint,
                          style: HomeStyles.visualHint,
                        ),
                      ),
                    ),
                  ),
                  Positioned(
                    left: 352,
                    top: 588,
                    child: _VisualPanel(
                      width: 188,
                      height: 42,
                      padding: EdgeInsets.zero,
                      child: Center(
                        child: Text(
                          l10n.homeVisualLocation,
                          style: HomeStyles.visualLocation,
                        ),
                      ),
                    ),
                  ),
                  Positioned(
                    left: 448,
                    top: 482,
                    child: Row(
                      children: [
                        for (var i = 0; i < 12; i++)
                          Padding(
                            padding: const EdgeInsets.only(right: 2),
                            child: Container(
                              width: 1.0 + (i % 3),
                              height: 34,
                              color: i % 4 == 0
                                  ? hud.primary
                                  : hud.text.withValues(alpha: 0.7),
                            ),
                          ),
                      ],
                    ),
                  ),
                  Positioned(
                    left: 152,
                    top: 96,
                    child: TweenAnimationBuilder<Offset>(
                      tween: Tween<Offset>(end: _normalized),
                      duration: const Duration(milliseconds: 160),
                      curve: Curves.easeOutCubic,
                      builder: (context, tilt, child) {
                        final matrix = Matrix4.identity()
                          ..setEntry(3, 2, 0.001)
                          ..rotateX(-tilt.dy * 8 * math.pi / 180)
                          ..rotateY(tilt.dx * 8 * math.pi / 180);
                        return Transform(
                          key: const ValueKey('hero-phone-tilt'),
                          alignment: Alignment.center,
                          transform: matrix,
                          child: child,
                        );
                      },
                      child: Transform.translate(
                        offset: Offset(0, floatY),
                        child: const RepaintBoundary(child: HeroPhoneMockup()),
                      ),
                    ),
                  ),
                  if (_pointerInside && widget.hoverEnabled)
                    Positioned.fill(
                      child: IgnorePointer(
                        child: TweenAnimationBuilder<Offset>(
                          tween: Tween<Offset>(
                            begin: _pointer,
                            end: _pointer,
                          ),
                          duration: const Duration(milliseconds: 180),
                          curve: Curves.easeOutCubic,
                          builder: (context, position, _) {
                            return Stack(
                              children: [
                                Positioned(
                                  left: position.dx - 20,
                                  top: position.dy - 20,
                                  child: const _ReticleCursor(),
                                ),
                              ],
                            );
                          },
                        ),
                      ),
                    ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}

final class _ReticleCursor extends StatelessWidget {
  const _ReticleCursor();

  @override
  Widget build(BuildContext context) {
    final hud = HudPalette.dark;
    return Container(
      key: const ValueKey('hero-reticle-cursor'),
      width: 40,
      height: 40,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(color: hud.secondary, width: 1.4),
      ),
      child: CustomPaint(painter: _CursorPainter(hud: hud)),
    );
  }
}

final class _CursorPainter extends CustomPainter {
  const _CursorPainter({required this.hud});

  final HudPalette hud;

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final line = Paint()
      ..color = hud.secondary
      ..strokeWidth = 1.2;
    canvas.drawLine(
      Offset(center.dx, 6),
      Offset(center.dx, size.height - 6),
      line,
    );
    canvas.drawLine(
      Offset(6, center.dy),
      Offset(size.width - 6, center.dy),
      line,
    );
    canvas.drawCircle(center, 3, Paint()..color = hud.primary);
  }

  @override
  bool shouldRepaint(covariant _CursorPainter oldDelegate) =>
      oldDelegate.hud != hud;
}

final class _VisualPanel extends StatelessWidget {
  const _VisualPanel({
    required this.width,
    required this.height,
    required this.child,
    this.borderColor,
    this.padding = const EdgeInsets.all(12),
  });

  final double width;
  final double height;
  final Widget child;
  final Color? borderColor;
  final EdgeInsets padding;

  @override
  Widget build(BuildContext context) {
    final hud = HudPalette.dark;
    return Container(
      width: width,
      height: height,
      padding: padding,
      decoration: ShapeDecoration(
        color: hud.surface,
        shape: BeveledRectangleBorder(
          borderRadius: BorderRadius.circular(10),
          side: BorderSide(color: borderColor ?? hud.borderStrong),
        ),
        shadows: [
          BoxShadow(
            color: hud.background.withValues(alpha: 0.5),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: child,
    );
  }
}

final class _HeroReticlePainter extends CustomPainter {
  const _HeroReticlePainter({
    required this.hud,
    required this.spin,
    required this.glow,
  });

  final HudPalette hud;
  final double spin;
  final double glow;

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final pulse = 0.75 + 0.25 * glow;

    Paint ring(Color color, double width, double alpha) => Paint()
      ..color = color.withValues(alpha: alpha * pulse)
      ..style = PaintingStyle.stroke
      ..strokeWidth = width;

    canvas.drawCircle(center, 180, ring(hud.primary, 1.6, 0.28));
    canvas.drawCircle(center, 140, ring(hud.secondary, 1.2, 0.26));
    canvas.drawCircle(center, 96, ring(hud.danger, 1.2, 0.28));

    final tickPaint = Paint()
      ..color = hud.primary.withValues(alpha: 0.55)
      ..strokeWidth = 2
      ..strokeCap = StrokeCap.round;
    final cyanPaint = Paint()
      ..color = hud.secondary.withValues(alpha: 0.5)
      ..strokeWidth = 2
      ..strokeCap = StrokeCap.round;

    for (var i = 0; i < 16; i++) {
      final angle = (i / 16) * 2 * math.pi + spin * 2 * math.pi;
      final outer = 180.0;
      final inner = i % 4 == 0 ? 162.0 : 170.0;
      final direction = Offset(math.cos(angle), math.sin(angle));
      canvas.drawLine(
        center + direction * inner,
        center + direction * outer,
        i % 4 == 0 ? tickPaint : cyanPaint,
      );
    }

    final cross = Paint()
      ..color = hud.text.withValues(alpha: 0.08)
      ..strokeWidth = 1;
    canvas.drawLine(
      Offset(0, center.dy),
      Offset(size.width, center.dy),
      cross,
    );
    canvas.drawLine(
      Offset(center.dx, 0),
      Offset(center.dx, size.height),
      cross,
    );
  }

  @override
  bool shouldRepaint(covariant _HeroReticlePainter oldDelegate) {
    return oldDelegate.spin != spin ||
        oldDelegate.glow != glow ||
        oldDelegate.hud != hud;
  }
}

final class _VisualSweepPainter extends CustomPainter {
  const _VisualSweepPainter({required this.progress, required this.color});

  final double progress;
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final y = size.height * progress.clamp(0.0, 1.0);
    final glow = Paint()..color = color.withValues(alpha: 0.08);
    final line = Paint()
      ..color = color.withValues(alpha: 0.26)
      ..strokeWidth = 1.5;
    canvas.drawRect(Rect.fromLTWH(0, y - 6, size.width, 12), glow);
    canvas.drawLine(Offset(0, y), Offset(size.width, y), line);
  }

  @override
  bool shouldRepaint(covariant _VisualSweepPainter oldDelegate) {
    return oldDelegate.progress != progress || oldDelegate.color != color;
  }
}
