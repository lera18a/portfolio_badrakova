import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:portfolio_badrakova/features/main/appBar/widgets/hud_app_bar_styles.dart';

/// Часы верхней HUD-панели: показывают время Москвы (UTC+3) и обновляются раз в секунду.
final class HudClock extends StatefulWidget {
  const HudClock({super.key, required this.now, required this.zone});

  final DateTime Function() now;
  final String zone;

  @override
  State<HudClock> createState() => _HudClockState();
}

final class _HudClockState extends State<HudClock> {
  late DateTime _moscowTime;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _updateTime();
    _timer = Timer.periodic(const Duration(seconds: 1), _onTick);
  }

  void _updateTime() {
    _moscowTime = widget.now().toUtc().add(const Duration(hours: 3));
  }

  void _onTick(Timer timer) {
    if (!mounted) {
      return;
    }
    setState(_updateTime);
  }

  @override
  void dispose() {
    _timer?.cancel();
    _timer = null;
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(_formatClock(_moscowTime), style: HudAppBarStyles.clock),
        const SizedBox(height: 1),
        Text(widget.zone, style: HudAppBarStyles.clockZone),
      ],
    );
  }

  String _formatClock(DateTime time) {
    String two(int value) => value.toString().padLeft(2, '0');
    return '${two(time.hour)}:${two(time.minute)}:${two(time.second)}';
  }
}
