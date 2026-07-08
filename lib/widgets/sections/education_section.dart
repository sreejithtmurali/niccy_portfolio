import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:provider/provider.dart';
import '../../constants/app_colors.dart';
import '../../constants/app_text_styles.dart';
import '../../models/education_model.dart';
import '../../utils/responsive.dart';
import '../../viewmodels/nav_viewmodel.dart';
import '../common/section_title.dart';

class EducationSection extends StatelessWidget {
  final List<EducationModel> education;
  const EducationSection({super.key, required this.education});

  @override
  Widget build(BuildContext context) {
    if (education.isEmpty) return const SizedBox.shrink();
    final isMobile = Responsive.isMobile(context);
    final nav = context.read<NavViewModel>();
    final scheme = Theme.of(context).colorScheme;

    return Container(
      key: nav.sectionKeys[PortfolioSection.education],
      width: double.infinity,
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
                eyebrow: 'Education',
                title: 'Academic background',
                alignment: Alignment.centerLeft,
              ),
              const SizedBox(height: 40),
              for (var i = 0; i < education.length; i++)
                Container(
                  margin: const EdgeInsets.only(bottom: 20),
                  padding: const EdgeInsets.all(22),
                  decoration: BoxDecoration(
                    color: scheme.surface,
                    borderRadius: BorderRadius.circular(18),
                    border: Border.all(color: scheme.onSurface.withValues(alpha: 0.08)),
                  ),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          gradient: AppColors.accentGradient,
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child: const Icon(Icons.school_rounded, color: Colors.white, size: 22),
                      ),
                      const SizedBox(width: 18),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              education[i].degree,
                              style: AppTextStyles.heading(color: scheme.onSurface).copyWith(fontSize: 17),
                            ),
                            const SizedBox(height: 6),
                            Text(
                              education[i].institution,
                              style: AppTextStyles.body(color: scheme.onSurface.withValues(alpha: 0.7)),
                            ),
                            const SizedBox(height: 6),
                            Text(
                              education[i].year,
                              style: const TextStyle(color: AppColors.primary, fontWeight: FontWeight.w600, fontSize: 13),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ).animate(delay: (i * 120).ms).fadeIn(duration: 500.ms).slideY(begin: 0.15, end: 0),
            ],
          ),
        ),
      ),
    );
  }
}
