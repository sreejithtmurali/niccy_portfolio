import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:provider/provider.dart';
import '../../constants/app_colors.dart';
import '../../constants/app_text_styles.dart';
import '../../models/experience_model.dart';
import '../../utils/responsive.dart';
import '../../viewmodels/nav_viewmodel.dart';
import '../common/section_title.dart';

class ExperienceSection extends StatelessWidget {
  final List<ExperienceModel> experience;
  const ExperienceSection({super.key, required this.experience});

  @override
  Widget build(BuildContext context) {
    if (experience.isEmpty) return const SizedBox.shrink();
    final isMobile = Responsive.isMobile(context);
    final nav = context.read<NavViewModel>();

    return Container(
      key: nav.sectionKeys[PortfolioSection.experience],
      width: double.infinity,
      color: Theme.of(context).colorScheme.surface.withValues(alpha: 0.4),
      padding: EdgeInsets.symmetric(
        horizontal: Responsive.horizontalPadding(context),
        vertical: Responsive.value(context, mobile: 56, tablet: 80, desktop: 96),
      ),
      child: Align(
        alignment: Alignment.centerLeft,
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 900),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SectionTitle(
                eyebrow: 'Experience',
                title: 'Where I\'ve worked',
                alignment: Alignment.centerLeft,
              ),
              const SizedBox(height: 40),
              for (var i = 0; i < experience.length; i++)
                _TimelineItem(
                  isLast: i == experience.length - 1,
                  delay: i * 130,
                  child: _ExperienceCard(item: experience[i]),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class _TimelineItem extends StatelessWidget {
  final Widget child;
  final bool isLast;
  final int delay;
  const _TimelineItem({required this.child, required this.isLast, required this.delay});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Column(
            children: [
              Container(
                width: 16,
                height: 16,
                margin: const EdgeInsets.only(top: 4),
                decoration: const BoxDecoration(
                  gradient: AppColors.accentGradient,
                  shape: BoxShape.circle,
                ),
              ),
              if (!isLast)
                Expanded(
                  child: Container(width: 2, color: scheme.onSurface.withValues(alpha: 0.12)),
                ),
            ],
          ),
          const SizedBox(width: 24),
          Expanded(child: Padding(padding: const EdgeInsets.only(bottom: 28), child: child)),
        ],
      ),
    ).animate(delay: delay.ms).fadeIn(duration: 500.ms).slideX(begin: 0.1, end: 0);
  }
}

class _ExperienceCard extends StatelessWidget {
  final ExperienceModel item;
  const _ExperienceCard({required this.item});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: scheme.surface,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: scheme.onSurface.withValues(alpha: 0.08)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Wrap(
            crossAxisAlignment: WrapCrossAlignment.center,
            spacing: 12,
            children: [
              Text(item.role, style: AppTextStyles.heading(color: scheme.onSurface).copyWith(fontSize: 18)),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: AppColors.secondary.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(item.duration, style: const TextStyle(color: AppColors.secondary, fontSize: 12, fontWeight: FontWeight.w600)),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Text(item.company, style: AppTextStyles.body(color: AppColors.primary).copyWith(fontWeight: FontWeight.w600)),
          const SizedBox(height: 14),
          for (final r in item.responsibilities)
            Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Padding(
                    padding: EdgeInsets.only(top: 6),
                    child: Icon(Icons.circle, size: 6, color: AppColors.primary),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(r, style: AppTextStyles.body(color: scheme.onSurface.withValues(alpha: 0.72))),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}
