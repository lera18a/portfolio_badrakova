import 'package:material_ui/material_ui.dart';
import 'package:portfolio_badrakova/core/ui/theme/theme.dart';

/// Текстовые стили первого экрана (Home).
abstract final class HomeStyles {
  static const String _fontFamily = 'Inter';

  static TextStyle get kicker => _style(
    size: 11.5,
    weight: FontWeight.w600,
    color: HudPalette.dark.primary,
    letterSpacing: 1.8,
  );

  static TextStyle get availability => _style(
    size: 10,
    weight: FontWeight.w600,
    color: HudPalette.dark.textMuted,
    letterSpacing: 1.2,
  );

  static TextStyle glitchTitle({required bool compact}) => _style(
    size: compact ? 54 : 126,
    weight: FontWeight.w700,
    color: HudPalette.dark.text,
    letterSpacing: compact ? -2.2 : -4.6,
    height: compact ? 1.0 : 0.98,
    italic: true,
  );

  static TextStyle personName({required bool compact}) => _style(
    size: compact ? 18 : 30,
    weight: FontWeight.w700,
    color: HudPalette.dark.primary,
    letterSpacing: compact ? 4 : 5,
    italic: true,
  );

  static TextStyle headline({required bool compact}) => _style(
    size: compact ? 20 : 26,
    weight: FontWeight.w700,
    color: HudPalette.dark.text,
    letterSpacing: -0.4,
    height: compact ? 1.16 : 1.2,
    italic: true,
  );

  static TextStyle body({required bool compact}) => _style(
    size: compact ? 13.5 : 16,
    weight: FontWeight.w400,
    color: HudPalette.dark.textMuted,
    height: compact ? 1.5 : 1.65,
  );

  static TextStyle cta({required bool compact, required bool primary}) =>
      _style(
        size: compact ? 12 : 14.5,
        weight: FontWeight.w600,
        color: primary ? HudPalette.dark.background : HudPalette.dark.primary,
        letterSpacing: compact ? 1.0 : 1.2,
      );

  static TextStyle pressEnter({required bool compact}) => _style(
    size: compact ? 9 : 10,
    weight: FontWeight.w600,
    color: HudPalette.dark.textDim,
    letterSpacing: 1.4,
  );

  static TextStyle get statKicker => _style(
    size: 9.5,
    weight: FontWeight.w600,
    color: HudPalette.dark.secondary,
    letterSpacing: 1.6,
  );

  static TextStyle get statKickerCompact => _style(
    size: 8,
    weight: FontWeight.w600,
    color: HudPalette.dark.secondary,
    letterSpacing: 1.0,
  );

  static TextStyle statValue({required bool compact}) => _style(
    size: compact ? 20 : 34,
    weight: FontWeight.w700,
    color: HudPalette.dark.text,
    letterSpacing: compact ? -0.5 : -1.2,
  );

  static TextStyle statLabel({required bool compact}) => _style(
    size: compact ? 8 : 9.5,
    weight: FontWeight.w600,
    color: HudPalette.dark.textMuted,
    letterSpacing: compact ? 0.6 : 1.0,
  );


  static TextStyle get consoleTitle => _style(
    size: 9.5,
    weight: FontWeight.w600,
    color: HudPalette.dark.textMuted,
    letterSpacing: 1.4,
  );

  static TextStyle get consoleLoaded => _style(
    size: 11,
    weight: FontWeight.w600,
    color: HudPalette.dark.secondary,
    letterSpacing: 1,
  );

  static TextStyle get consoleReady => _style(
    size: 11,
    weight: FontWeight.w600,
    color: HudPalette.dark.primary,
    letterSpacing: 1.2,
  );

  static TextStyle get featuredBadge => _style(
    size: 9,
    weight: FontWeight.w600,
    color: HudPalette.dark.primary,
    letterSpacing: 1.3,
  );

  static TextStyle get featuredTitle => _style(
    size: 34,
    weight: FontWeight.w700,
    color: HudPalette.dark.text,
    letterSpacing: -1.3,
    italic: true,
  );

  static TextStyle get featuredSubtitle => _style(
    size: 12.5,
    weight: FontWeight.w600,
    color: HudPalette.dark.primary,
  );

  static TextStyle get featuredStatus => _style(
    size: 8.5,
    weight: FontWeight.w600,
    color: HudPalette.dark.success,
    letterSpacing: 1,
  );

  static TextStyle get featuredStack => _style(
    size: 10,
    weight: FontWeight.w600,
    color: HudPalette.dark.textMuted,
    letterSpacing: 0.8,
  );

  static TextStyle get visualLabel => _style(
    size: 9,
    weight: FontWeight.w600,
    color: HudPalette.dark.textMuted,
    letterSpacing: 1.5,
  );

  static TextStyle get visualStatusValue => _style(
    size: 12.5,
    weight: FontWeight.w600,
    color: HudPalette.dark.success,
    letterSpacing: 1,
  );

  static TextStyle get visualDim => _style(
    size: 9,
    weight: FontWeight.w600,
    color: HudPalette.dark.textDim,
    letterSpacing: 1,
  );

  static TextStyle get visualFpsValue => _style(
    size: 26,
    weight: FontWeight.w700,
    color: HudPalette.dark.primary,
    letterSpacing: -1,
  );

  static TextStyle get visualFpsLabel => _style(
    size: 10,
    weight: FontWeight.w600,
    color: HudPalette.dark.primary,
    letterSpacing: 1,
  );

  static TextStyle get visualCyanTitle => _style(
    size: 11,
    weight: FontWeight.w600,
    color: HudPalette.dark.secondary,
    letterSpacing: 1.2,
  );

  static TextStyle get visualCyanSubtitle => _style(
    size: 10,
    weight: FontWeight.w600,
    color: HudPalette.dark.textMuted,
    letterSpacing: 0.8,
  );

  static TextStyle get visualStackValue => _style(
    size: 20,
    weight: FontWeight.w700,
    color: HudPalette.dark.text,
    letterSpacing: -0.5,
    italic: true,
  );

  static TextStyle get visualStackSubtitle => _style(
    size: 9.5,
    weight: FontWeight.w600,
    color: HudPalette.dark.danger,
    letterSpacing: 1.2,
  );

  static TextStyle get visualHint => _style(
    size: 10.5,
    weight: FontWeight.w600,
    color: HudPalette.dark.primary,
    letterSpacing: 1.1,
  );

  static TextStyle get visualLocation => _style(
    size: 9.5,
    weight: FontWeight.w600,
    color: HudPalette.dark.textMuted,
    letterSpacing: 1.2,
  );

  static TextStyle get visualTarget => _style(
    size: 9.5,
    weight: FontWeight.w600,
    color: HudPalette.dark.primary,
    letterSpacing: 1.6,
  );

  static TextStyle get visualSync => _style(
    size: 9.5,
    weight: FontWeight.w600,
    color: HudPalette.dark.secondary,
    letterSpacing: 1.4,
  );

  static TextStyle get phoneTime => _style(
    size: 10,
    weight: FontWeight.w600,
    color: HudPalette.dark.text,
  );

  static TextStyle get phoneG5 => _style(
    size: 9,
    weight: FontWeight.w600,
    color: HudPalette.dark.secondary,
  );

  static TextStyle get phoneTitle => _style(
    size: 14,
    weight: FontWeight.w600,
    color: HudPalette.dark.primary,
    letterSpacing: 1.8,
  );

  static TextStyle get phoneRec => _style(
    size: 8.5,
    weight: FontWeight.w600,
    color: HudPalette.dark.danger,
    letterSpacing: 1,
  );

  static TextStyle get phoneCanvasLabel => _style(
    size: 8,
    weight: FontWeight.w600,
    color: HudPalette.dark.textMuted,
    letterSpacing: 0.6,
  );

  static TextStyle get phoneTool => _style(
    size: 10.5,
    weight: FontWeight.w600,
    color: HudPalette.dark.primary,
    letterSpacing: 1,
  );

  static TextStyle get phoneToolActive => _style(
    size: 10.5,
    weight: FontWeight.w600,
    color: HudPalette.dark.background,
    letterSpacing: 1,
  );

  static TextStyle get phoneSave => _style(
    size: 11.5,
    weight: FontWeight.w600,
    color: HudPalette.dark.background,
    letterSpacing: 1.1,
  );

  static TextStyle get phoneSync => _style(
    size: 8.5,
    weight: FontWeight.w600,
    color: HudPalette.dark.secondary,
    letterSpacing: 1.1,
  );

  static TextStyle _style({
    required double size,
    required FontWeight weight,
    required Color color,
    double? letterSpacing,
    double? height,
    bool italic = false,
  }) {
    return TextStyle(
      fontFamily: _fontFamily,
      fontSize: size,
      fontWeight: weight,
      fontStyle: italic ? FontStyle.italic : FontStyle.normal,
      color: color,
      letterSpacing: letterSpacing,
      height: height,
    );
  }
}
