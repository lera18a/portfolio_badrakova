import 'package:material_ui/material_ui.dart';
import 'package:portfolio_badrakova/core/ui/theme/theme.dart';
import 'package:portfolio_badrakova/features/home/widgets/home_styles.dart';
import 'package:portfolio_badrakova/l10n/l10n.dart';

/// CTA-кнопки первого экрана: переходы в «Кейсы» и «Связь».
final class HeroActions extends StatelessWidget {
  const HeroActions({
    super.key,
    required this.compact,
    required this.onProjects,
    required this.onContact,
  });

  final bool compact;
  final VoidCallback onProjects;
  final VoidCallback onContact;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return Wrap(
      spacing: compact ? 10 : 16,
      runSpacing: 10,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: [
        _HudActionButton(
          key: const ValueKey('home-cta-projects'),
          label: l10n.homeCtaProjects,
          primary: true,
          compact: compact,
          onTap: onProjects,
        ),
        _HudActionButton(
          key: const ValueKey('home-cta-contact'),
          label: l10n.homeCtaContact,
          primary: false,
          compact: compact,
          onTap: onContact,
        ),
        if (!compact)
          Text(
            l10n.homePressEnter,
            style: HomeStyles.pressEnter(compact: false),
          ),
      ],
    );
  }
}

final class _HudActionButton extends StatefulWidget {
  const _HudActionButton({
    super.key,
    required this.label,
    required this.primary,
    required this.compact,
    required this.onTap,
  });

  final String label;
  final bool primary;
  final bool compact;
  final VoidCallback onTap;

  @override
  State<_HudActionButton> createState() => _HudActionButtonState();
}

final class _HudActionButtonState extends State<_HudActionButton> {
  bool _hovered = false;
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    final hud = HudPalette.dark;
    final width = widget.compact
        ? (widget.primary ? 188.0 : 152.0)
        : (widget.primary ? 262.0 : 194.0);
    final height = widget.compact ? 46.0 : 54.0;
    final scale = _pressed ? 0.97 : (_hovered ? 1.03 : 1.0);
    final shape = BeveledRectangleBorder(
      borderRadius: BorderRadius.circular(widget.compact ? 10 : 12),
      side: widget.primary
          ? BorderSide.none
          : BorderSide(color: hud.primary, width: 1.5),
    );

    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() {
        _hovered = false;
        _pressed = false;
      }),
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTapDown: (_) => setState(() => _pressed = true),
        onTapUp: (_) => setState(() => _pressed = false),
        onTapCancel: () => setState(() => _pressed = false),
        onTap: widget.onTap,
        child: AnimatedScale(
          scale: scale,
          duration: const Duration(milliseconds: 160),
          curve: Curves.easeOutCubic,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 160),
            curve: Curves.easeOutCubic,
            width: width,
            height: height,
            alignment: Alignment.center,
            decoration: ShapeDecoration(
              color: widget.primary
                  ? hud.primary
                  : (_hovered
                        ? hud.primary.withValues(alpha: 0.12)
                        : Colors.transparent),
              shape: shape,
              shadows: widget.primary
                  ? [
                      BoxShadow(
                        color: hud.primary.withValues(
                          alpha: _hovered ? 0.45 : 0.25,
                        ),
                        blurRadius: _hovered ? 30 : 20,
                        offset: const Offset(0, 8),
                      ),
                    ]
                  : null,
            ),
            child: Text(
              widget.label,
              style: HomeStyles.cta(
                compact: widget.compact,
                primary: widget.primary,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
