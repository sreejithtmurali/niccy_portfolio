import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../constants/app_colors.dart';
import '../../models/profile_model.dart';
import '../../services/url_service.dart';
import '../../utils/responsive.dart';
import '../../viewmodels/nav_viewmodel.dart';
import '../../viewmodels/portfolio_viewmodel.dart';
import '../common/social_icon_button.dart';

const _quickLinks = <(String, PortfolioSection)>[
  ('Home', PortfolioSection.home),
  ('About', PortfolioSection.about),
  ('Skills', PortfolioSection.skills),
  ('Projects', PortfolioSection.projects),
  ('Contact', PortfolioSection.contact),
];

class FooterSection extends StatelessWidget {
  final ProfileModel profile;
  final SocialLinksModel socials;
  const FooterSection({super.key, required this.profile, required this.socials});

  @override
  Widget build(BuildContext context) {
    final isMobile = Responsive.isMobile(context);
    final nav = context.read<NavViewModel>();
    final year = DateTime.now().year;

    return Container(
      width: double.infinity,
      color: AppColors.darkBg,
      padding: EdgeInsets.symmetric(
        horizontal: Responsive.horizontalPadding(context),
        vertical: 48,
      ),
      child: Align(
        alignment: Alignment.centerLeft,
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1200),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Wrap(
                alignment: WrapAlignment.start,
                runSpacing: 32,
                spacing: isMobile ? 0 : 48,
                children: [
                  SizedBox(
                    width: isMobile ? double.infinity : 320,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          profile.fullName,
                          style: const TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.w700),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          profile.title,
                          style: TextStyle(color: Colors.white.withValues(alpha: 0.6), fontSize: 14),
                        ),
                        const SizedBox(height: 20),
                        InkWell(
                          onTap: () => UrlService.downloadResume(profile.resumeAsset),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const Icon(Icons.download_rounded, color: AppColors.secondary, size: 18),
                              const SizedBox(width: 8),
                              const Text('Download Resume', style: TextStyle(color: AppColors.secondary, fontWeight: FontWeight.w600)),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('Quick Links', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w700)),
                      const SizedBox(height: 16),
                      for (final l in _quickLinks)
                        if (context.read<PortfolioViewModel>().shouldShowSection(l.$2))
                          Padding(
                            padding: const EdgeInsets.only(bottom: 10),
                            child: InkWell(
                              onTap: () => nav.scrollTo(l.$2),
                              child: Text(l.$1, style: TextStyle(color: Colors.white.withValues(alpha: 0.65))),
                            ),
                          ),
                    ],
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('Connect', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w700)),
                      const SizedBox(height: 16),
                      Wrap(
                        spacing: 10,
                        children: [
                          if (socials.github != null)
                            SocialIconButton(
                              icon: Icons.code_rounded,
                              tooltip: 'GitHub',
                              onTap: () => UrlService.open(socials.github!),
                            ),
                          if (socials.linkedin != null)
                            SocialIconButton(
                              icon: Icons.business_center_rounded,
                              tooltip: 'LinkedIn',
                              onTap: () => UrlService.open(socials.linkedin!),
                            ),
                          if (socials.email != null)
                            SocialIconButton(
                              icon: Icons.email_rounded,
                              tooltip: 'Email',
                              onTap: () => UrlService.openEmail(socials.email!),
                            ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 40),
              Divider(color: Colors.white.withValues(alpha: 0.1)),
              const SizedBox(height: 20),
              Text(
                '© $year ${profile.fullName}. All Rights Reserved. Designed using Flutter ❤️',
                textAlign: TextAlign.left,
                style: TextStyle(color: Colors.white.withValues(alpha: 0.5), fontSize: 13),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
