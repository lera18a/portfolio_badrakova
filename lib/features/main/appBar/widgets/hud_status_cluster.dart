import 'package:material_ui/material_ui.dart';
import 'package:portfolio_badrakova/core/ui/theme/theme.dart';
import 'package:portfolio_badrakova/features/main/appBar/widgets/hud_app_bar_styles.dart';
import 'package:portfolio_badrakova/features/main/appBar/widgets/hud_clock.dart';

/// Правый кластер верхней HUD-панели: статус, разделитель и часы Москвы.
final class HudStatusCluster extends StatelessWidget {
  const HudStatusCluster({
    super.key,
    required this.status,
    required this.zone,
    required this.now,
  });

  final String status;
  final String zone;
  final DateTime Function() now;

  @override
  Widget build(BuildContext context) {
    final hud = HudPalette.dark;

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 7,
          height: 7,
          decoration: BoxDecoration(color: hud.success, shape: BoxShape.circle),
        ),
        const SizedBox(width: 7),
        Text(status, style: HudAppBarStyles.status),
        const SizedBox(width: 24),
        Container(width: 1, height: 28, color: hud.borderStrong),
        const SizedBox(width: 14),
        HudClock(now: now, zone: zone),
      ],
    );
  }
}
