import 'package:material_ui/material_ui.dart';
import 'package:portfolio_badrakova/core/ui/theme/app_colors.dart';

final class HudPalette {
  const HudPalette({
    required this.background,
    required this.surface,
    required this.surfaceRaised,
    required this.primary,
    required this.secondary,
    required this.danger,
    required this.accent,
    required this.success,
    required this.text,
    required this.textMuted,
    required this.textDim,
    required this.border,
    required this.borderStrong,
  });

  static const HudPalette dark = HudPalette(
    background: AppColors.voidBg,
    surface: AppColors.panel,
    surfaceRaised: AppColors.panel2,
    primary: AppColors.yellow,
    secondary: AppColors.cyan,
    danger: AppColors.red,
    accent: AppColors.magenta,
    success: AppColors.green,
    text: AppColors.bone,
    textMuted: AppColors.muted,
    textDim: AppColors.dim,
    border: AppColors.lineSoft,
    borderStrong: AppColors.line,
  );

  final Color background;
  final Color surface;
  final Color surfaceRaised;
  final Color primary;
  final Color secondary;
  final Color danger;
  final Color accent;
  final Color success;
  final Color text;
  final Color textMuted;
  final Color textDim;
  final Color border;
  final Color borderStrong;
}

TextStyle _hudStyle({
  required double size,
  required FontWeight weight,
  required Color color,
  double? height,
  double? letterSpacing,
  FontStyle style = FontStyle.normal,
  String family = 'Inter',
  List<FontFeature>? features,
}) {
  return TextStyle(
    fontFamily: family,
    fontSize: size,
    fontWeight: weight,
    fontStyle: style,
    color: color,
    height: height,
    letterSpacing: letterSpacing,
    fontFeatures: features,
  );
}

TextTheme appTextTheme(HudPalette theme) {
  return TextTheme(
    displayLarge: _hudStyle(
      size: 104,
      weight: FontWeight.w700,
      style: FontStyle.italic,
      color: theme.text,
      height: 1.02,
      letterSpacing: -4, // −4% от кегля
    ),
    displayMedium: _hudStyle(
      size: 72,
      weight: FontWeight.w700,
      style: FontStyle.italic,
      color: theme.text,
      height: 1.04,
      letterSpacing: -2.4,
    ),
    headlineLarge: _hudStyle(
      size: 48,
      weight: FontWeight.w700,
      style: FontStyle.italic,
      color: theme.text,
      height: 1.06,
    ),
    headlineMedium: _hudStyle(
      size: 34,
      weight: FontWeight.w700,
      style: FontStyle.italic,
      color: theme.text,
      height: 1.1,
    ),
    titleLarge: _hudStyle(size: 22, weight: FontWeight.w700, color: theme.text),
    bodyLarge: _hudStyle(
      size: 16,
      weight: FontWeight.w400,
      color: theme.text,
      height: 1.6,
    ),
    bodyMedium: _hudStyle(
      size: 14,
      weight: FontWeight.w400,
      color: theme.textMuted,
      height: 1.55,
    ),
    bodySmall: _hudStyle(
      size: 12,
      weight: FontWeight.w400,
      color: theme.textMuted,
      height: 1.5,
    ),
    labelLarge: _hudStyle(
      size: 12,
      weight: FontWeight.w600,
      color: theme.text,
      letterSpacing: 1.4,
      height: 1.2,
    ),
    labelSmall: _hudStyle(
      size: 9.5,
      weight: FontWeight.w600,
      color: theme.textMuted,
      letterSpacing: 1.5,
      height: 1.2,
    ),
  );
}
