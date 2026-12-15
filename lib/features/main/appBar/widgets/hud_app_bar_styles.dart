import 'package:material_ui/material_ui.dart';
import 'package:portfolio_badrakova/core/ui/theme/theme.dart';

/// Текстовые стили элементов верхней HUD-панели.
abstract final class HudAppBarStyles {
  static const String _fontFamily = 'Inter';

  static TextStyle get logo => _style(
    size: 14,
    weight: FontWeight.w700,
    color: HudPalette.dark.background,
    letterSpacing: 0.5,
  );

  static TextStyle get title => _style(
    size: 15,
    weight: FontWeight.w600,
    color: HudPalette.dark.text,
    letterSpacing: 1.8,
  );

  static TextStyle get subtitle => _style(
    size: 9.5,
    weight: FontWeight.w600,
    color: HudPalette.dark.primary,
    letterSpacing: 1.5,
  );

  static TextStyle tab({required bool isActive}) => _style(
    size: 11.5,
    weight: FontWeight.w600,
    color: isActive
        ? HudPalette.dark.primary
        : HudPalette.dark.textMuted,
    letterSpacing: 1.2,
  );

  static TextStyle get status => _style(
    size: 10.5,
    weight: FontWeight.w600,
    color: HudPalette.dark.success,
    letterSpacing: 1.4,
  );

  static TextStyle get clock => _style(
    size: 16,
    weight: FontWeight.w600,
    color: HudPalette.dark.text,
    letterSpacing: 1,
    height: 1.15,
    tabular: true,
  );

  static TextStyle get clockZone => _style(
    size: 9.5,
    weight: FontWeight.w600,
    color: HudPalette.dark.textMuted,
    letterSpacing: 1.2,
  );

  static TextStyle _style({
    required double size,
    required FontWeight weight,
    required Color color,
    double? letterSpacing,
    double? height,
    bool tabular = false,
  }) {
    return TextStyle(
      fontFamily: _fontFamily,
      fontSize: size,
      fontWeight: weight,
      color: color,
      letterSpacing: letterSpacing,
      height: height,
      fontFeatures: tabular ? const [FontFeature.tabularFigures()] : null,
    );
  }
}
