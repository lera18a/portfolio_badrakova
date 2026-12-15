import 'package:material_ui/material_ui.dart';
import 'package:portfolio_badrakova/core/ui/theme/theme.dart';
import 'package:portfolio_badrakova/features/main/appBar/widgets/hud_app_bar_styles.dart';

/// Одна вкладка верхней HUD-панели: подпись и подчёркивание.
final class HudNavTab extends StatelessWidget {
  const HudNavTab({
    super.key,
    required this.label,
    required this.isActive,
    required this.onTap,
  });

  final String label;
  final bool isActive;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final hud = HudPalette.dark;

    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: ConstrainedBox(
        constraints: const BoxConstraints(minHeight: 44, minWidth: 44),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(label, style: HudAppBarStyles.tab(isActive: isActive)),
              const SizedBox(height: 6),
              Container(
                width: 84,
                height: 2,
                color: isActive ? hud.primary : Colors.transparent,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
