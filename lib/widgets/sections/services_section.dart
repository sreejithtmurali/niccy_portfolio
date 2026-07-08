import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:provider/provider.dart';
import '../../constants/app_colors.dart';
import '../../constants/app_text_styles.dart';
import '../../models/service_model.dart';
import '../../utils/responsive.dart';
import '../../viewmodels/nav_viewmodel.dart';
import '../common/section_title.dart';

class ServicesSection extends StatelessWidget {
  final List<ServiceModel> services;
  const ServicesSection({super.key, required this.services});

  @override
  Widget build(BuildContext context) {
    if (services.isEmpty) return const SizedBox.shrink();
    final isMobile = Responsive.isMobile(context);
    final nav = context.read<NavViewModel>();

    return Container(
      key: nav.sectionKeys[PortfolioSection.services],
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
                eyebrow: 'Services',
                title: 'What I can do for you',
                subtitle: 'Based on the skills and technologies I work with.',
                alignment: Alignment.centerLeft,
              ),
              const SizedBox(height: 40),
              LayoutBuilder(builder: (context, constraints) {
                final columns = Responsive.value(context, mobile: 1, tablet: 2, desktop: 4);
                const spacing = 20.0;
                final width = columns == 1
                    ? constraints.maxWidth
                    : (constraints.maxWidth - spacing * (columns - 1)) / columns;
                return Wrap(
                  spacing: spacing,
                  runSpacing: spacing,
                  children: [
                    for (var i = 0; i < services.length; i++)
                      SizedBox(
                        width: width,
                        child: _ServiceCard(service: services[i], delay: i * 100),
                      ),
                  ],
                );
              }),
            ],
          ),
        ),
      ),
    );
  }
}

class _ServiceCard extends StatefulWidget {
  final ServiceModel service;
  final int delay;
  const _ServiceCard({required this.service, required this.delay});

  @override
  State<_ServiceCard> createState() => _ServiceCardState();
}

class _ServiceCardState extends State<_ServiceCard> {
  bool _hovering = false;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return MouseRegion(
      onEnter: (_) => setState(() => _hovering = true),
      onExit: (_) => setState(() => _hovering = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.all(24),
        transform: Matrix4.translationValues(0, _hovering ? -6 : 0, 0),
        decoration: BoxDecoration(
          color: _hovering ? AppColors.primary.withValues(alpha: 0.06) : scheme.surface,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(
            color: _hovering ? AppColors.primary.withValues(alpha: 0.4) : scheme.onSurface.withValues(alpha: 0.08),
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(widget.service.iconData, color: AppColors.primary, size: 30),
            const SizedBox(height: 16),
            Text(
              widget.service.title,
              style: AppTextStyles.heading(color: scheme.onSurface).copyWith(fontSize: 16),
            ),
            const SizedBox(height: 8),
            Text(
              widget.service.description,
              style: AppTextStyles.body(color: scheme.onSurface.withValues(alpha: 0.68)).copyWith(fontSize: 14),
            ),
          ],
        ),
      ),
    ).animate(delay: widget.delay.ms).fadeIn(duration: 500.ms).slideY(begin: 0.15, end: 0);
  }
}
