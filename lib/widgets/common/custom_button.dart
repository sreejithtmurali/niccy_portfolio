import 'package:flutter/material.dart';
import '../../constants/app_colors.dart';

enum ButtonVariant { filled, outlined }

/// Button with a hover-lift/scale micro-interaction on top of Material's
/// built-in ripple, matching the "animated buttons" requirement.
class CustomButton extends StatefulWidget {
  final String label;
  final IconData? icon;
  final VoidCallback onPressed;
  final ButtonVariant variant;

  const CustomButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.icon,
    this.variant = ButtonVariant.filled,
  });

  @override
  State<CustomButton> createState() => _CustomButtonState();
}

class _CustomButtonState extends State<CustomButton> {
  bool _hovering = false;

  @override
  Widget build(BuildContext context) {
    final child = Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (widget.icon != null) ...[
          Icon(widget.icon, size: 18),
          const SizedBox(width: 10),
        ],
        Text(widget.label),
      ],
    );

    final button = widget.variant == ButtonVariant.filled
        ? ElevatedButton(onPressed: widget.onPressed, child: child)
        : OutlinedButton(onPressed: widget.onPressed, child: child);

    return MouseRegion(
      onEnter: (_) => setState(() => _hovering = true),
      onExit: (_) => setState(() => _hovering = false),
      cursor: SystemMouseCursors.click,
      child: AnimatedScale(
        scale: _hovering ? 1.04 : 1.0,
        duration: const Duration(milliseconds: 180),
        curve: Curves.easeOut,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(14),
            boxShadow: _hovering && widget.variant == ButtonVariant.filled
                ? [
                    BoxShadow(
                      color: AppColors.primary.withValues(alpha: 0.45),
                      blurRadius: 24,
                      offset: const Offset(0, 10),
                    ),
                  ]
                : [],
          ),
          child: button,
        ),
      ),
    );
  }
}
