import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../constants/app_colors.dart';
import '../../viewmodels/nav_viewmodel.dart';
import '../../viewmodels/theme_viewmodel.dart';
import '../../viewmodels/portfolio_viewmodel.dart';
import '../common/custom_button.dart';

const _navItems = <(String, PortfolioSection)>[
  ('Home', PortfolioSection.home),
  ('About', PortfolioSection.about),
  ('Skills', PortfolioSection.skills),
  ('Projects', PortfolioSection.projects),
  ('Experience', PortfolioSection.experience),
  ('Services', PortfolioSection.services),
  ('Contact', PortfolioSection.contact),
];

class TopNavBar extends StatefulWidget {
  final VoidCallback? onMenuTap;
  final bool showMenuButton;

  const TopNavBar({super.key, this.onMenuTap, this.showMenuButton = false});

  @override
  State<TopNavBar> createState() => _TopNavBarState();
}

class _TopNavBarState extends State<TopNavBar> {
  @override
  Widget build(BuildContext context) {
    final nav = context.watch<NavViewModel>();
    final themeVm = context.watch<ThemeViewModel>();
    final portfolio = context.watch<PortfolioViewModel>();
    final scheme = Theme.of(context).colorScheme;

    return AnimatedBuilder(
      animation: nav.scrollController,
      builder: (context, _) {
        final scrolled =
            nav.scrollController.hasClients && nav.scrollController.offset > 20;
        return AnimatedContainer(
          duration: const Duration(milliseconds: 250),
          padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
          decoration: BoxDecoration(
            color: scrolled
                ? scheme.surface.withValues(alpha: 0.92)
                : Colors.transparent,
            boxShadow: scrolled
                ? [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.08),
                      blurRadius: 16,
                      offset: const Offset(0, 4),
                    ),
                  ]
                : [],
          ),
          child: Row(
            children: [
              GestureDetector(
                onTap: () => nav.scrollTo(PortfolioSection.home),
                child: portfolio.state == LoadState.loaded && portfolio.profile.profileImage != null
                    ? Container(
                        width: 40,
                        height: 40,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(color: AppColors.primary, width: 2),
                          image: DecorationImage(
                            image: AssetImage(portfolio.profile.profileImage!),
                            fit: BoxFit.cover,
                          ),
                        ),
                      )
                    : ShaderMask(
                        shaderCallback: (bounds) =>
                            AppColors.accentGradient.createShader(bounds),
                        child: Text(
                          portfolio.state == LoadState.loaded
                              ? portfolio.profile.initials
                              : '',
                          style: const TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.w800,
                            color: Colors.white,
                          ),
                        ),
                      ),
              ),
              const Spacer(),
              if (widget.showMenuButton)
                IconButton(
                  onPressed: widget.onMenuTap,
                  icon: const Icon(Icons.menu_rounded),
                )
              else ...[
                for (final item in _navItems)
                  if (portfolio.shouldShowSection(item.$2))
                    _NavLink(item: item),
                const SizedBox(width: 8),
                IconButton(
                  tooltip: themeVm.isDark ? 'Switch to light' : 'Switch to dark',
                  onPressed: themeVm.toggle,
                  icon: Icon(
                    themeVm.isDark ? Icons.light_mode_rounded : Icons.dark_mode_rounded,
                  ),
                ),
                const SizedBox(width: 8),
                CustomButton(
                  label: 'Contact Me',
                  onPressed: () => nav.scrollTo(PortfolioSection.contact),
                ),
              ],
            ],
          ),
        );
      },
    );
  }
}

class _NavLink extends StatefulWidget {
  final (String, PortfolioSection) item;
  const _NavLink({required this.item});

  @override
  State<_NavLink> createState() => _NavLinkState();
}

class _NavLinkState extends State<_NavLink> {
  bool _hovering = false;

  @override
  Widget build(BuildContext context) {
    final nav = context.watch<NavViewModel>();
    final active = nav.activeSection == widget.item.$2;
    final scheme = Theme.of(context).colorScheme;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: MouseRegion(
        cursor: SystemMouseCursors.click,
        onEnter: (_) => setState(() => _hovering = true),
        onExit: (_) => setState(() => _hovering = false),
        child: GestureDetector(
          onTap: () => nav.scrollTo(widget.item.$2),
          child: AnimatedDefaultTextStyle(
            duration: const Duration(milliseconds: 150),
            style: TextStyle(
              fontSize: 15,
              fontWeight: active ? FontWeight.w700 : FontWeight.w500,
              color: (active || _hovering) ? AppColors.primary : scheme.onSurface,
            ),
            child: Text(widget.item.$1),
          ),
        ),
      ),
    );
  }
}
