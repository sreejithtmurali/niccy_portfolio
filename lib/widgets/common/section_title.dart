import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../constants/app_colors.dart';
import '../../constants/app_text_styles.dart';
import '../../utils/responsive.dart';

/// Consistent eyebrow + heading + optional subtitle used at the top of
/// every section, with a scroll-reveal fade/slide animation.
class SectionTitle extends StatelessWidget {
  final String eyebrow;
  final String title;
  final String? subtitle;
  final Alignment alignment;

  const SectionTitle({
    super.key,
    required this.eyebrow,
    required this.title,
    this.subtitle,
    this.alignment = Alignment.centerLeft,
  });

  @override
  Widget build(BuildContext context) {
    final onBg = Theme.of(context).colorScheme.onSurface;
    final crossAxis = alignment == Alignment.center
        ? CrossAxisAlignment.center
        : CrossAxisAlignment.start;
    final textAlign =
        alignment == Alignment.center ? TextAlign.center : TextAlign.left;

    return Column(
      crossAxisAlignment: crossAxis,
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
          decoration: BoxDecoration(
            gradient: AppColors.accentGradient,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Text(
            eyebrow.toUpperCase(),
            style: AppTextStyles.label(color: Colors.white).copyWith(fontSize: 12),
          ),
        ),
        const SizedBox(height: 16),
        Text(
          title,
          textAlign: textAlign,
          style: AppTextStyles.heading(color: onBg).copyWith(
            fontSize: Responsive.value(context, mobile: 28, tablet: 34, desktop: 40),
          ),
        ),
        if (subtitle != null) ...[
          const SizedBox(height: 12),
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 620),
            child: Text(
              subtitle!,
              textAlign: textAlign,
              style: AppTextStyles.body(
                color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.7),
              ).copyWith(fontSize: 16),
            ),
          ),
        ],
      ],
    ).animate().fadeIn(duration: 500.ms).slideY(begin: 0.15, end: 0);
  }
}
