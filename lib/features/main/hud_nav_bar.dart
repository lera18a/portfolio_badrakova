import 'package:material_ui/material_ui.dart';
import 'package:portfolio_badrakova/core/ui/theme/theme.dart';

final class HudNavBar extends StatelessWidget {
  const HudNavBar({super.key, required this.currentIndex, required this.onTap});

  final int currentIndex;
  final ValueChanged<int> onTap;

  static const _items = ['01.ГЛАВНАЯ', '02.КЕЙСЫ', '03.ПРОФИЛЬ', '04.UPLINK'];

  @override
  Widget build(BuildContext context) {
    final hud = HudPalette.dark;

    return SafeArea(
      top: false,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
        child: Container(
          height: 56,
          padding: const EdgeInsets.all(6),
          decoration: BoxDecoration(
            color: hud.surface,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: hud.borderStrong),
          ),
          child: Row(
            children: [
              for (var i = 0; i < _items.length; i++)
                Expanded(
                  child: GestureDetector(
                    behavior: HitTestBehavior.opaque,
                    onTap: () => onTap(i),
                    child: Container(
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: i == currentIndex
                            ? hud.primary
                            : Colors.transparent,
                        borderRadius: BorderRadius.circular(9),
                      ),
                      child: Text(
                        _items[i],
                        style: TextStyle(
                          fontFamily: 'Inter',
                          fontSize: 10.5,
                          fontWeight: FontWeight.w600,
                          letterSpacing: 1,
                          color: i == currentIndex
                              ? hud.background
                              : hud.textMuted,
                        ),
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
