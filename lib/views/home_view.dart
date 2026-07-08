import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../utils/responsive.dart';
import '../viewmodels/nav_viewmodel.dart';
import '../viewmodels/portfolio_viewmodel.dart';
import '../widgets/common/back_to_top_button.dart';
import '../widgets/navigation/mobile_drawer.dart';
import '../widgets/navigation/top_nav_bar.dart';
import '../widgets/sections/about_section.dart';
import '../widgets/sections/certificates_section.dart';
import '../widgets/sections/contact_section.dart';
import '../widgets/sections/education_section.dart';
import '../widgets/sections/experience_section.dart';
import '../widgets/sections/footer_section.dart';
import '../widgets/sections/hero_section.dart';
import '../widgets/sections/projects_section.dart';
import '../widgets/sections/services_section.dart';
import '../widgets/sections/skills_section.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    final portfolio = context.watch<PortfolioViewModel>();

    if (portfolio.state == LoadState.loading) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }
    if (portfolio.state == LoadState.error) {
      return const Scaffold(
        body: Center(child: Text('Could not load portfolio data.')),
      );
    }

    final isMobile = Responsive.isMobile(context);
    final profile = portfolio.profile;
    final socials = portfolio.socialLinks;

    return Scaffold(
      drawer: isMobile ? const MobileDrawer() : null,
      floatingActionButton: const BackToTopButton(),
      body: Stack(
        children: [
          Positioned.fill(
            child: SingleChildScrollView(
              controller: context.read<NavViewModel>().scrollController,
              child: Column(
                children: [
                  SizedBox(height: isMobile ? 72 : 88), // space for fixed nav bar
                  HeroSection(
                    profile: profile,
                    socials: {
                      'github': socials.github,
                      'linkedin': socials.linkedin,
                      'email': socials.email,
                      'whatsapp': socials.whatsapp,
                    },
                  ),
                  AboutSection(profile: profile),
                  if (portfolio.hasSkills) SkillsSection(skills: portfolio.skills),
                  if (portfolio.hasProjects) ProjectsSection(projects: portfolio.projects),
                  if (portfolio.hasExperience) ExperienceSection(experience: portfolio.experience),
                  if (portfolio.hasEducation) EducationSection(education: portfolio.education),
                  if (portfolio.hasCertificates || portfolio.hasAchievements)
                    CertificatesSection(
                      certificates: portfolio.certificates,
                      achievements: portfolio.achievements,
                    ),
                  if (portfolio.hasServices) ServicesSection(services: portfolio.services),
                  ContactSection(profile: profile, socials: socials),
                  FooterSection(profile: profile, socials: socials),
                ],
              ),
            ),
          ),
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: Builder(
              builder: (ctx) => TopNavBar(
                showMenuButton: isMobile,
                onMenuTap: () => Scaffold.of(ctx).openDrawer(),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
