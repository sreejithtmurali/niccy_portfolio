import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:provider/provider.dart';
import '../../constants/app_colors.dart';
import '../../constants/app_text_styles.dart';
import '../../models/certificate_model.dart';
import '../../utils/responsive.dart';
import '../../viewmodels/nav_viewmodel.dart';
import '../common/section_title.dart';

class CertificatesSection extends StatelessWidget {
  final List<CertificateModel> certificates;
  final List<AchievementModel> achievements;
  const CertificatesSection({super.key, required this.certificates, required this.achievements});

  @override
  Widget build(BuildContext context) {
    if (certificates.isEmpty && achievements.isEmpty) return const SizedBox.shrink();
    final isMobile = Responsive.isMobile(context);
    final nav = context.read<NavViewModel>();
    final scheme = Theme.of(context).colorScheme;

    return Container(
      key: nav.sectionKeys[PortfolioSection.certificates],
      width: double.infinity,
      color: scheme.surface.withValues(alpha: 0.4),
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
              if (certificates.isNotEmpty) ...[
                SectionTitle(
                  eyebrow: 'Certificates',
                  title: 'Courses & certifications',
                  alignment: Alignment.centerLeft,
                ),
                const SizedBox(height: 40),
                LayoutBuilder(builder: (context, constraints) {
                  final columns = Responsive.value(context, mobile: 1, tablet: 2, desktop: 3);
                  const spacing = 20.0;
                  final width = columns == 1
                      ? constraints.maxWidth
                      : (constraints.maxWidth - spacing * (columns - 1)) / columns;
                  return Wrap(
                    spacing: spacing,
                    runSpacing: spacing,
                    children: [
                      for (var i = 0; i < certificates.length; i++)
                        SizedBox(
                          width: width,
                          child: _CertCard(cert: certificates[i], delay: i * 100),
                        ),
                    ],
                  );
                }),
              ],
              if (achievements.isNotEmpty) ...[
                SizedBox(height: certificates.isNotEmpty ? 56 : 0),
                SectionTitle(
                  eyebrow: 'Achievements',
                  title: 'Milestones',
                  alignment: Alignment.centerLeft,
                ),
                const SizedBox(height: 40),
                for (var i = 0; i < achievements.length; i++)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 14),
                    child: Row(
                      children: [
                        const Icon(Icons.emoji_events_rounded, color: AppColors.secondary),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Text(
                            '${achievements[i].title} — ${achievements[i].description}',
                            style: AppTextStyles.body(color: scheme.onSurface.withValues(alpha: 0.8)),
                          ),
                        ),
                      ],
                    ),
                  ).animate(delay: (i * 100).ms).fadeIn(duration: 500.ms),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class _CertCard extends StatelessWidget {
  final CertificateModel cert;
  final int delay;
  const _CertCard({required this.cert, required this.delay});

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
          const Icon(Icons.verified_rounded, color: AppColors.primary, size: 28),
          const SizedBox(height: 14),
          Text(cert.title, style: AppTextStyles.heading(color: scheme.onSurface).copyWith(fontSize: 16)),
          const SizedBox(height: 8),
          Text(cert.organization, style: AppTextStyles.body(color: scheme.onSurface.withValues(alpha: 0.7))),
          const SizedBox(height: 6),
          Text(cert.year, style: const TextStyle(color: AppColors.secondary, fontWeight: FontWeight.w600, fontSize: 13)),
        ],
      ),
    ).animate(delay: delay.ms).fadeIn(duration: 500.ms).slideY(begin: 0.15, end: 0);
  }
}
