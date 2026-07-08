import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:provider/provider.dart';
import '../../constants/app_colors.dart';
import '../../constants/app_text_styles.dart';
import '../../models/profile_model.dart';
import '../../utils/responsive.dart';
import '../../viewmodels/nav_viewmodel.dart';
import '../common/section_title.dart';

class AboutSection extends StatelessWidget {
  final ProfileModel profile;
  const AboutSection({super.key, required this.profile});

  @override
  Widget build(BuildContext context) {
    final isMobile = Responsive.isMobile(context);
    final onBg = Theme.of(context).colorScheme.onSurface;
    final nav = context.read<NavViewModel>();

    final highlights = [
      (Icons.flag_rounded, 'Goal', 'Building polished, production-ready cross-platform apps.'),
      (Icons.route_rounded, 'Journey', 'From an academic background into hands-on Flutter development.'),
      (Icons.explore_rounded, 'Focus', 'Responsive UI, clean architecture, and real-time data handling.'),
    ];

    return Container(
      key: nav.sectionKeys[PortfolioSection.about],
      width: double.infinity,
      padding: EdgeInsets.symmetric(
        horizontal: Responsive.horizontalPadding(context),
        vertical: Responsive.value(context, mobile: 56, tablet: 80, desktop: 96),
      ),
      child: Align(
        alignment: Alignment.centerLeft,
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1200),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SectionTitle(
                eyebrow: 'About Me',
                title: 'Get to know me',
                subtitle: profile.summary,
                alignment: Alignment.centerLeft,
              ),
              const SizedBox(height: 48),
              LayoutBuilder(
                builder: (context, constraints) {
                  final columns = isMobile ? 1 : 3;
                  final spacing = 24.0;
                  final width = columns == 1
                      ? constraints.maxWidth
                      : (constraints.maxWidth - spacing * (columns - 1)) / columns;
                  return Wrap(
                    spacing: spacing,
                    runSpacing: spacing,
                    children: [
                      for (var i = 0; i < highlights.length; i++)
                        SizedBox(
                          width: width,
                          child: _HighlightCard(
                            icon: highlights[i].$1,
                            label: highlights[i].$2,
                            text: highlights[i].$3,
                            delay: i * 120,
                          ),
                        ),
                    ],
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _HighlightCard extends StatelessWidget {
  final IconData icon;
  final String label;
  final String text;
  final int delay;

  const _HighlightCard({
    required this.icon,
    required this.label,
    required this.text,
    required this.delay,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: scheme.surface,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: scheme.onSurface.withValues(alpha: 0.08)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              gradient: AppColors.accentGradient,
              borderRadius: BorderRadius.circular(14),
            ),
            child: Icon(icon, color: Colors.white, size: 22),
          ),
          const SizedBox(height: 18),
          Text(label, style: AppTextStyles.heading(color: scheme.onSurface).copyWith(fontSize: 18)),
          const SizedBox(height: 8),
          Text(
            text,
            style: AppTextStyles.body(color: scheme.onSurface.withValues(alpha: 0.7)),
          ),
        ],
      ),
    )
        .animate(delay: delay.ms)
        .fadeIn(duration: 500.ms)
        .slideY(begin: 0.2, end: 0);
  }
}
