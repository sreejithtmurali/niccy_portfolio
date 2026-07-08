import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../viewmodels/nav_viewmodel.dart';
import '../../viewmodels/theme_viewmodel.dart';
import '../../viewmodels/portfolio_viewmodel.dart';
import '../../constants/app_colors.dart';

const _drawerItems = <(String, PortfolioSection, IconData)>[
  ('Home', PortfolioSection.home, Icons.home_rounded),
  ('About', PortfolioSection.about, Icons.person_rounded),
  ('Skills', PortfolioSection.skills, Icons.code_rounded),
  ('Projects', PortfolioSection.projects, Icons.folder_rounded),
  ('Experience', PortfolioSection.experience, Icons.work_rounded),
  ('Education', PortfolioSection.education, Icons.school_rounded),
  ('Certificates', PortfolioSection.certificates, Icons.verified_rounded),
  ('Services', PortfolioSection.services, Icons.design_services_rounded),
  ('Contact', PortfolioSection.contact, Icons.mail_rounded),
];

class MobileDrawer extends StatelessWidget {
  const MobileDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    final nav = context.read<NavViewModel>();
    final themeVm = context.watch<ThemeViewModel>();
    final portfolio = context.watch<PortfolioViewModel>();
    final loaded = portfolio.state == LoadState.loaded;

    return Drawer(
      child: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.all(24),
              child: Text(
                loaded ? portfolio.profile.fullName : 'Portfolio',
                style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w700),
              ),
            ),
            const Divider(height: 1),
            Expanded(
              child: ListView(
                children: [
                  for (final item in _drawerItems)
                    if (portfolio.shouldShowSection(item.$2))
                      ListTile(
                        leading: Icon(item.$3, color: AppColors.primary),
                        title: Text(item.$1),
                        onTap: () {
                          Navigator.of(context).pop();
                          nav.scrollTo(item.$2);
                        },
                      ),
                ],
              ),
            ),
            const Divider(height: 1),
            ListTile(
              leading: Icon(
                themeVm.isDark ? Icons.light_mode_rounded : Icons.dark_mode_rounded,
                color: AppColors.primary,
              ),
              title: Text(themeVm.isDark ? 'Light mode' : 'Dark mode'),
              onTap: themeVm.toggle,
            ),
            const SizedBox(height: 8),
          ],
        ),
      ),
    );
  }
}
