import 'package:material_ui/material_ui.dart';
import 'package:portfolio_badrakova/core/ui/theme/theme.dart';
import 'package:portfolio_badrakova/features/main/appBar/widgets/hud_app_bar_styles.dart';

/// Жёлтый срезанный логотип `VB` из верхней HUD-панели.
final class HudLogo extends StatelessWidget {
  const HudLogo({super.key});

  @override
  Widget build(BuildContext context) {
    final hud = HudPalette.dark;

    return Container(
      width: 40,
      height: 40,
      alignment: Alignment.center,
      decoration: ShapeDecoration(
        color: hud.primary,
        shape: BeveledRectangleBorder(borderRadius: BorderRadius.circular(8)),
      ),
      child: Text('VB', style: HudAppBarStyles.logo),
    );
  }
}
