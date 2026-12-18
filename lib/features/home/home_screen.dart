import 'package:auto_route/auto_route.dart';
import 'package:material_ui/material_ui.dart';
import 'package:portfolio_badrakova/core/config/app_config.dart';
import 'package:portfolio_badrakova/core/ui/theme/theme.dart';
import 'package:portfolio_badrakova/core/ui/widgets/glitch_text.dart';
import 'package:portfolio_badrakova/core/ui/widgets/scanline_reveal.dart';
import 'package:portfolio_badrakova/features/home/widgets/hero_actions.dart';
import 'package:portfolio_badrakova/features/home/widgets/hero_backdrop.dart';
import 'package:portfolio_badrakova/features/home/widgets/hero_featured_card.dart';
import 'package:portfolio_badrakova/features/home/widgets/hero_visual.dart';
import 'package:portfolio_badrakova/features/home/widgets/home_styles.dart';
import 'package:portfolio_badrakova/l10n/l10n.dart';

/// Первый экран портфолио: адаптивный cyberpunk hero с HUD-анимациями.
final class HomeScreen extends StatefulWidget {
  const new({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

final class _HomeScreenState extends State<HomeScreen>
    with TickerProviderStateMixin {
  static const Duration _entranceDuration = Duration(milliseconds: 1200);
  static const Duration _reticleSpinDuration = Duration(seconds: 8);
  static const Duration _sweepDuration = Duration(seconds: 6);
  static const Duration _glowDuration = Duration(seconds: 4);
  static const Duration _floatDuration = Duration(seconds: 5);

  late final AnimationController _entrance;
  AnimationController? _reticleSpin;
  AnimationController? _sweep;
  AnimationController? _glow;
  AnimationController? _float;

  bool _animationsEnabled = true;
  bool _configured = false;

  @override
  void initState() {
    super.initState();
    _entrance = AnimationController(vsync: this, duration: _entranceDuration);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final enabled = !MediaQuery.disableAnimationsOf(context);

    if (!_configured) {
      _configured = true;
      _applyAnimationMode(enabled);
    } else if (enabled != _animationsEnabled) {
      _applyAnimationMode(enabled);
    }
  }

  void _applyAnimationMode(bool enabled) {
    _animationsEnabled = enabled;

    if (enabled) {
      _entrance.forward(from: 0);
      _startLoops();
    } else {
      _entrance.stop();
      _entrance.value = 1;
      _stopLoops();
    }
  }

  void _startLoops() {
    _reticleSpin ??= AnimationController(
      vsync: this,
      duration: _reticleSpinDuration,
    );
    if (!_reticleSpin!.isAnimating) {
      _reticleSpin!.repeat();
    }

    _sweep ??= AnimationController(vsync: this, duration: _sweepDuration);
    if (!_sweep!.isAnimating) {
      _sweep!.repeat();
    }

    _glow ??= AnimationController(vsync: this, duration: _glowDuration);
    if (!_glow!.isAnimating) {
      _glow!.repeat(reverse: true);
    }

    _float ??= AnimationController(vsync: this, duration: _floatDuration);
    if (!_float!.isAnimating) {
      _float!.repeat(reverse: true);
    }
  }

  void _stopLoops() {
    _reticleSpin?.stop();
    _sweep?.stop();
    _glow?.stop();
    _float?.stop();
  }

  @override
  void dispose() {
    _entrance.dispose();
    _reticleSpin?.dispose();
    _sweep?.dispose();
    _glow?.dispose();
    _float?.dispose();
    super.dispose();
  }

  void _openTab(BuildContext context, int index) {
    AutoTabsRouter.of(context).setActiveIndex(index);
  }

  Widget _reveal(
    Widget child, {
    required double start,
    required double end,
  }) {
    if (!_animationsEnabled) {
      return child;
    }
    return AnimatedBuilder(
      animation: _entrance,
      child: child,
      builder: (context, child) {
        final t = ((_entrance.value - start) / (end - start)).clamp(0.0, 1.0);
        return ScanlineReveal(
          progress: t,
          enabled: _animationsEnabled,
          child: child!,
        );
      },
    );
  }

  Widget _actions(BuildContext context, {required bool compact}) {
    return HeroActions(
      compact: compact,
      onProjects: () => _openTab(context, 1),
      onContact: () => _openTab(context, 3),
    );
  }

  Widget _visual() {
    return HeroVisual(
      key: const ValueKey('home-hero-visual'),
      hoverEnabled: _animationsEnabled,
      spin: _animationsEnabled ? _reticleSpin : null,
      sweep: _animationsEnabled ? _sweep : null,
      glow: _animationsEnabled ? _glow : null,
      float: _animationsEnabled ? _float : null,
    );
  }

  Widget _buildDesktop(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 56, vertical: 24),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Expanded(
            flex: 6,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _HeroCopy(
                  compact: false,
                  entrance: _entrance,
                  animationsEnabled: _animationsEnabled,
                ),
                const SizedBox(height: 22),
                _reveal(
                  _actions(context, compact: false),
                  start: 0.25,
                  end: 0.6,
                ),
                const SizedBox(height: 22),
                _reveal(
                  const _HeroStatsRow(compact: false),
                  start: 0.32,
                  end: 0.68,
                ),
                const SizedBox(height: 18),
                _reveal(
                  const _HeroConsole(compact: false),
                  start: 0.42,
                  end: 0.85,
                ),
              ],
            ),
          ),
          const SizedBox(width: 24),
          Expanded(
            flex: 5,
            child: SizedBox(
              height: 620,
              child: _reveal(_visual(), start: 0.18, end: 0.75),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCompact(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _HeroCopy(
            compact: true,
            entrance: _entrance,
            animationsEnabled: _animationsEnabled,
          ),
          const SizedBox(height: 18),
          _reveal(_actions(context, compact: true), start: 0.25, end: 0.6),
          const SizedBox(height: 18),
          _reveal(
            const HeroFeaturedCard(key: ValueKey('home-featured-card')),
            start: 0.32,
            end: 0.7,
          ),
          const SizedBox(height: 18),
          _reveal(
            const _HeroStatsRow(compact: true),
            start: 0.38,
            end: 0.74,
          ),
          const SizedBox(height: 16),
          _reveal(
            const _HeroConsole(compact: true),
            start: 0.45,
            end: 0.85,
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final isDesktop =
            constraints.maxWidth >= AppConfig().desktopBreakpoint;
        final minHeight = constraints.hasBoundedHeight
            ? constraints.maxHeight
            : 0.0;

        return Stack(
          fit: StackFit.expand,
          children: [
            HeroBackdrop(glow: _animationsEnabled ? _glow : null),
            SingleChildScrollView(
              key: const ValueKey('home-scroll'),
              child: ConstrainedBox(
                constraints: BoxConstraints(minHeight: minHeight),
                child: isDesktop
                    ? _buildDesktop(context)
                    : _buildCompact(context),
              ),
            ),
          ],
        );
      },
    );
  }
}

/// Копирайт-часть hero: kicker, имя, заголовок и описание.
final class _HeroCopy extends StatelessWidget {
  const _HeroCopy({
    required this.compact,
    required this.entrance,
    required this.animationsEnabled,
  });

  final bool compact;
  final Animation<double> entrance;
  final bool animationsEnabled;

  double _progress(double value, double start, double end) {
    if (!animationsEnabled) {
      return 1;
    }
    return ((value - start) / (end - start)).clamp(0.0, 1.0);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final hud = HudPalette.dark;

    return AnimatedBuilder(
      animation: entrance,
      builder: (context, _) {
        final value = entrance.value;
        return Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ScanlineReveal(
              progress: _progress(value, 0.0, 0.3),
              enabled: animationsEnabled,
              child: Text(l10n.homeKicker, style: HomeStyles.kicker),
            ),
            const SizedBox(height: 8),
            ScanlineReveal(
              progress: _progress(value, 0.0, 0.3),
              enabled: animationsEnabled,
              child: Text(
                l10n.homeAvailability,
                style: HomeStyles.availability,
              ),
            ),
            SizedBox(height: compact ? 16 : 24),
            ScanlineReveal(
              progress: _progress(value, 0.05, 0.38),
              enabled: animationsEnabled,
              child: SizedBox(
                width: double.infinity,
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  alignment: Alignment.centerLeft,
                  child: GlitchText(
                    text: AppConfig.ownerLastName,
                    style: HomeStyles.glitchTitle(compact: compact),
                    progress: value,
                    enabled: animationsEnabled,
                    maxLines: 1,
                  ),
                ),
              ),
            ),
            SizedBox(height: compact ? 4 : 6),
            ScanlineReveal(
              progress: _progress(value, 0.12, 0.45),
              enabled: animationsEnabled,
              child: Text(
                AppConfig.ownerFirstName,
                style: HomeStyles.personName(compact: compact),
              ),
            ),
            SizedBox(height: compact ? 12 : 18),
            ScanlineReveal(
              progress: _progress(value, 0.12, 0.45),
              enabled: animationsEnabled,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(height: 1, color: hud.borderStrong),
                  Container(width: 60, height: 3, color: hud.danger),
                ],
              ),
            ),
            SizedBox(height: compact ? 14 : 16),
            ScanlineReveal(
              progress: _progress(value, 0.18, 0.52),
              enabled: animationsEnabled,
              child: Text(
                l10n.homeHeadline,
                style: HomeStyles.headline(compact: compact),
              ),
            ),
            SizedBox(height: compact ? 10 : 14),
            ScanlineReveal(
              progress: _progress(value, 0.22, 0.56),
              enabled: animationsEnabled,
              child: ConstrainedBox(
                constraints: BoxConstraints(maxWidth: compact ? 380 : 580),
                child: Text(
                  l10n.homeDescription,
                  style: HomeStyles.body(compact: compact),
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}

/// Три HUD-плитки статистики первого экрана.
final class _HeroStatsRow extends StatelessWidget {
  const _HeroStatsRow({required this.compact});

  final bool compact;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final hud = HudPalette.dark;
    final items = [
      (
        value: '2+',
        kicker: l10n.homeStatYearsKicker,
        label: l10n.homeStatYearsLabel,
        accent: hud.primary,
      ),
      (
        value: '04',
        kicker: l10n.homeStatMissionsKicker,
        label: l10n.homeStatMissionsLabel,
        accent: hud.secondary,
      ),
      (
        value: 'B1',
        kicker: l10n.homeStatLangKicker,
        label: l10n.homeStatLangLabel,
        accent: hud.danger,
      ),
    ];

    return Row(
      children: [
        for (var i = 0; i < items.length; i++)
          Expanded(
            child: Padding(
              padding: EdgeInsets.only(
                right: i == items.length - 1 ? 0 : (compact ? 8 : 10),
              ),
              child: _StatTile(
                value: items[i].value,
                kicker: items[i].kicker,
                label: items[i].label,
                accent: items[i].accent,
                compact: compact,
              ),
            ),
          ),
      ],
    );
  }
}

final class _StatTile extends StatelessWidget {
  const _StatTile({
    required this.value,
    required this.kicker,
    required this.label,
    required this.accent,
    required this.compact,
  });

  final String value;
  final String kicker;
  final String label;
  final Color accent;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final hud = HudPalette.dark;

    return Container(
      height: compact ? 70 : 104,
      padding: EdgeInsets.symmetric(
        horizontal: compact ? 10 : 16,
        vertical: compact ? 6 : 8,
      ),
      decoration: ShapeDecoration(
        color: hud.surface,
        shape: BeveledRectangleBorder(
          borderRadius: BorderRadius.circular(compact ? 8 : 12),
          side: BorderSide(color: hud.border),
        ),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _fitText(
            kicker,
            compact
                ? HomeStyles.statKickerCompact.copyWith(color: accent)
                : HomeStyles.statKicker.copyWith(color: accent),
          ),
          const SizedBox(height: 2),
          _fitText(value, HomeStyles.statValue(compact: compact)),
          const SizedBox(height: 2),
          _fitText(label, HomeStyles.statLabel(compact: compact)),
        ],
      ),
    );
  }

  Widget _fitText(String text, TextStyle style) {
    return SizedBox(
      width: double.infinity,
      child: FittedBox(
        fit: BoxFit.scaleDown,
        alignment: Alignment.centerLeft,
        child: Text(text, maxLines: 1, style: style),
      ),
    );
  }
}

/// Консольный лог под статистикой на первом экране.
final class _HeroConsole extends StatelessWidget {
  const _HeroConsole({required this.compact});

  final bool compact;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final hud = HudPalette.dark;

    return ConstrainedBox(
      constraints: BoxConstraints(maxWidth: compact ? double.infinity : 578),
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.symmetric(
          horizontal: compact ? 14 : 18,
          vertical: compact ? 12 : 12,
        ),
        decoration: ShapeDecoration(
          color: hud.surface,
          shape: BeveledRectangleBorder(
            borderRadius: BorderRadius.circular(10),
            side: BorderSide(color: hud.borderStrong),
          ),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(l10n.homeConsoleTitle, style: HomeStyles.consoleTitle),
            const SizedBox(height: 5),
            Text(
              l10n.homeConsoleLoaded,
              style: HomeStyles.consoleLoaded.copyWith(
                fontSize: compact ? 9.5 : 11,
              ),
            ),
            const SizedBox(height: 4),
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Flexible(
                  child: Text(
                    l10n.homeConsoleReady,
                    style: HomeStyles.consoleReady.copyWith(
                      fontSize: compact ? 10 : 11,
                    ),
                  ),
                ),
                const SizedBox(width: 4),
                Container(width: 7, height: 13, color: hud.primary),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
