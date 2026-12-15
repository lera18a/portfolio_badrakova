import 'package:material_ui/material_ui.dart';
import 'package:portfolio_badrakova/core/config/app_config.dart';
import 'package:portfolio_badrakova/core/ui/theme/theme.dart';
import 'package:portfolio_badrakova/features/main/appBar/widgets/hud_app_bar_styles.dart';
import 'package:portfolio_badrakova/features/main/appBar/widgets/hud_logo.dart';
import 'package:portfolio_badrakova/features/main/appBar/widgets/hud_nav_tab.dart';
import 'package:portfolio_badrakova/features/main/appBar/widgets/hud_status_cluster.dart';
import 'package:portfolio_badrakova/l10n/l10n.dart';

/// Верхняя HUD-панель портфолио по макету FigCraft (широкие экраны).
final class HudAppBar extends StatelessWidget {
  const HudAppBar({
    super.key,
    required this.currentIndex,
    required this.onTabSelected,
    this.now,
  });

  final int currentIndex;
  final ValueChanged<int> onTabSelected;
  final DateTime Function()? now;

  @override
  Widget build(BuildContext context) {
    final hud = HudPalette.dark;
    final l10n = context.l10n;
    final tabs = [
      l10n.hudTabHome,
      l10n.hudTabProjects,
      l10n.hudTabAbout,
      l10n.hudTabContact,
    ];

    return Material(
      color: hud.background,
      child: SizedBox(
        height: 88,
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(56, 20, 56, 8),
              child: Row(
                children: [
                  const HudLogo(),
                  const SizedBox(width: 12),
                  Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(AppConfig.appName, style: HudAppBarStyles.title),
                      const SizedBox(height: 2),
                      Text(
                        AppConfig.buildLabel,
                        style: HudAppBarStyles.subtitle,
                      ),
                    ],
                  ),
                  const Spacer(flex: 4),
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      for (var i = 0; i < tabs.length; i++)
                        HudNavTab(
                          key: ValueKey('hud-tab-$i'),
                          label: tabs[i],
                          isActive: i == currentIndex,
                          onTap: () => onTabSelected(i),
                        ),
                    ],
                  ),
                  const Spacer(flex: 5),
                  HudStatusCluster(
                    status: l10n.hudStatusOpenToOffer,
                    zone: l10n.hudClockZone,
                    now: now ?? DateTime.now,
                  ),
                ],
              ),
            ),
            Positioned(
              left: 56,
              right: 56,
              bottom: 0,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(height: 1, color: hud.border),
                  Container(width: 120, height: 2, color: hud.primary),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
