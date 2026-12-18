import 'dart:ui';

final class AppConfig {
  final String githubUrl;
  final String telegramUrl;
  final String email;
  final String cvAsset;
  final bool enableGlitch;
  final bool enableScanlines;
  final bool enableMotionLab;
  final double desktopBreakpoint;
  final double tabletBreakpoint;
  final Locale defaultLocale;
  final Duration requestTimeout;

  new({
    this.githubUrl = 'https://github.com/lera18a',
    this.telegramUrl = 'https://t.me/badrakova_13',
    this.email = 'badrakova_work@mail.ru',
    this.cvAsset = 'assets/files/badrakova_cv.pdf',
    this.enableGlitch = true,
    this.enableScanlines = true,
    this.enableMotionLab = true,
    this.desktopBreakpoint = 1200,
    this.tabletBreakpoint = 768,
    this.defaultLocale = const Locale('ru'),
    this.requestTimeout = const Duration(seconds: 12),
  });

  static const String appName = 'BADRAKOVA // DEV';
  static const String buildLabel = 'PORTFOLIO_OS v2.077';
  static const String ownerLastName = 'BADRAKOVA';
  static const String ownerFirstName = 'ВАЛЕРИЯ';
  static const String githubHandle = 'lera18a';
  static const String telegramHandle = '@badrakova_13';

  factory AppConfig.fromEnvironment() {
    return AppConfig(
      githubUrl: String.fromEnvironment(
        'GITHUB_URL',
        defaultValue: 'https://github.com/lera18a',
      ),
      telegramUrl: String.fromEnvironment(
        'TELEGRAM_URL',
        defaultValue: 'https://t.me/badrakova_13',
      ),
      email: String.fromEnvironment(
        'CONTACT_EMAIL',
        defaultValue: 'badrakova_work@mail.ru',
      ),
      enableGlitch: bool.fromEnvironment('ENABLE_GLITCH', defaultValue: true),
      enableScanlines: bool.fromEnvironment(
        'ENABLE_SCANLINES',
        defaultValue: true,
      ),
      enableMotionLab: bool.fromEnvironment(
        'ENABLE_MOTION_LAB',
        defaultValue: true,
      ),
    );
  }
}
