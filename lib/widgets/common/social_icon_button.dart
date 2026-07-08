import 'package:flutter/material.dart';

/// Small circular icon button used for social links, with a subtle hover
/// lift + color transition.
class SocialIconButton extends StatefulWidget {
  final IconData icon;
  final VoidCallback onTap;
  final String tooltip;

  const SocialIconButton({
    super.key,
    required this.icon,
    required this.onTap,
    required this.tooltip,
  });

  @override
  State<SocialIconButton> createState() => _SocialIconButtonState();
}

class _SocialIconButtonState extends State<SocialIconButton> {
  bool _hovering = false;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Tooltip(
      message: widget.tooltip,
      child: MouseRegion(
        cursor: SystemMouseCursors.click,
        onEnter: (_) => setState(() => _hovering = true),
        onExit: (_) => setState(() => _hovering = false),
        child: GestureDetector(
          onTap: widget.onTap,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            width: 44,
            height: 44,
            transform: Matrix4.translationValues(0, _hovering ? -4 : 0, 0),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: _hovering ? scheme.primary : scheme.surface,
              border: Border.all(
                color: _hovering ? scheme.primary : scheme.onSurface.withValues(alpha: 0.15),
              ),
            ),
            child: Icon(
              widget.icon,
              size: 19,
              color: _hovering ? Colors.white : scheme.onSurface,
            ),
          ),
        ),
      ),
    );
  }
}
