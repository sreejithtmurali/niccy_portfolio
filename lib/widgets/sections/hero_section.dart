import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:provider/provider.dart';
import '../../constants/app_colors.dart';
import '../../constants/app_text_styles.dart';
import '../../models/profile_model.dart';
import '../../services/url_service.dart';
import '../../utils/responsive.dart';
import '../../viewmodels/nav_viewmodel.dart';
import '../common/custom_button.dart';
import '../common/social_icon_button.dart';

class HeroSection extends StatefulWidget {
  final ProfileModel profile;
  final Map<String, String?> socials; // github, linkedin, email

  const HeroSection({super.key, required this.profile, required this.socials});

  @override
  State<HeroSection> createState() => _HeroSectionState();
}

class _HeroSectionState extends State<HeroSection>
    with SingleTickerProviderStateMixin {
  late final AnimationController _floatController;
  late final List<String> _roles;
  int _roleIndex = 0;
  String _typed = '';
  bool _deleting = false;

  @override
  void initState() {
    super.initState();
    _roles = widget.profile.subtitle.split('|').map((e) => e.trim()).toList();
    if (_roles.isEmpty) _roles.add(widget.profile.title);

    _floatController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 3),
    )..repeat(reverse: true);
    _runTyping();
  }

  Future<void> _runTyping() async {
    while (mounted) {
      final full = _roles[_roleIndex];
      if (!_deleting) {
        for (var i = 0; i <= full.length; i++) {
          if (!mounted) return;
          await Future.delayed(const Duration(milliseconds: 70));
          setState(() => _typed = full.substring(0, i));
        }
        await Future.delayed(const Duration(milliseconds: 1200));
        _deleting = true;
      } else {
        for (var i = full.length; i >= 0; i--) {
          if (!mounted) return;
          await Future.delayed(const Duration(milliseconds: 40));
          setState(() => _typed = full.substring(0, i));
        }
        _deleting = false;
        _roleIndex = (_roleIndex + 1) % _roles.length;
        await Future.delayed(const Duration(milliseconds: 300));
      }
    }
  }

  @override
  void dispose() {
    _floatController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isMobile = Responsive.isMobile(context);
    final onBg = Theme.of(context).colorScheme.onSurface;
    final nav = context.read<NavViewModel>();

    final textColumn = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "Hi, I'm",
          style: AppTextStyles.label(color: AppColors.primary).copyWith(fontSize: 16),
        )
            .animate()
            .fadeIn(duration: 500.ms)
            .slideY(begin: 0.3, end: 0),
        const SizedBox(height: 12),
        Text(
          widget.profile.fullName,
          textAlign: TextAlign.left,
          style: AppTextStyles.heading(color: onBg).copyWith(
            fontSize: Responsive.value(context, mobile: 38, tablet: 50, desktop: 60),
          ),
        )
            .animate()
            .fadeIn(delay: 150.ms, duration: 600.ms)
            .slideY(begin: 0.3, end: 0),
        const SizedBox(height: 16),
        SizedBox(
          height: 34,
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              ShaderMask(
                shaderCallback: (b) => AppColors.accentGradient.createShader(b),
                child: Text(
                  _typed,
                  style: AppTextStyles.heading(color: Colors.white).copyWith(fontSize: 24),
                ),
              ),
              const _BlinkingCursor(),
            ],
          ),
        ),
        const SizedBox(height: 20),
        ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 540),
          child: Text(
            widget.profile.summary,
            textAlign: TextAlign.left,
            style: AppTextStyles.body(color: onBg.withValues(alpha: 0.75)).copyWith(fontSize: 16),
          ),
        ).animate().fadeIn(delay: 350.ms, duration: 600.ms),
        const SizedBox(height: 32),
        Wrap(
          alignment: WrapAlignment.start,
          spacing: 16,
          runSpacing: 16,
          children: [
            CustomButton(
              label: 'Download Resume',
              icon: Icons.download_rounded,
              onPressed: () => UrlService.downloadResume(widget.profile.resumeAsset),
            ),
            CustomButton(
              label: 'View Projects',
              variant: ButtonVariant.outlined,
              onPressed: () => nav.scrollTo(PortfolioSection.projects),
            ),
            CustomButton(
              label: 'Contact Me',
              variant: ButtonVariant.outlined,
              onPressed: () => nav.scrollTo(PortfolioSection.contact),
            ),
          ],
        ).animate().fadeIn(delay: 500.ms, duration: 600.ms),
        const SizedBox(height: 14),
        InkWell(
          onTap: () => UrlService.openResume(widget.profile.resumeAsset),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.visibility_rounded, size: 16, color: AppColors.secondary),
              const SizedBox(width: 6),
              Text(
                'View resume in browser',
                style: AppTextStyles.body(color: AppColors.secondary).copyWith(fontSize: 13, fontWeight: FontWeight.w600),
              ),
            ],
          ),
        ).animate().fadeIn(delay: 550.ms, duration: 600.ms),
        const SizedBox(height: 32),
        Wrap(
          alignment: WrapAlignment.start,
          spacing: 12,
          children: [
            if (widget.socials['github'] != null)
              SocialIconButton(
                icon: Icons.code_rounded,
                tooltip: 'GitHub',
                onTap: () => UrlService.open(widget.socials['github']!),
              ),
            if (widget.socials['linkedin'] != null)
              SocialIconButton(
                icon: Icons.business_center_rounded,
                tooltip: 'LinkedIn',
                onTap: () => UrlService.open(widget.socials['linkedin']!),
              ),
            if (widget.socials['email'] != null)
              SocialIconButton(
                icon: Icons.email_rounded,
                tooltip: 'Email',
                onTap: () => UrlService.openEmail(widget.socials['email']!),
              ),
            if (widget.socials['whatsapp'] != null)
              SocialIconButton(
                icon: Icons.chat_rounded,
                tooltip: 'WhatsApp',
                onTap: () => UrlService.openWhatsApp(widget.socials['whatsapp']!),
              ),
          ],
        ).animate().fadeIn(delay: 650.ms, duration: 600.ms),
      ],
    );

    final avatar = AnimatedBuilder(
      animation: _floatController,
      builder: (context, child) {
        final dy = (_floatController.value - 0.5) * 16;
        return Transform.translate(offset: Offset(0, dy), child: child);
      },
      child: Container(
        width: Responsive.value(context, mobile: 220, tablet: 260, desktop: 300),
        height: Responsive.value(context, mobile: 220, tablet: 260, desktop: 300),
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          gradient: AppColors.heroGradient,
          boxShadow: [
            BoxShadow(
              color: AppColors.primary.withValues(alpha: 0.4),
              blurRadius: 60,
              spreadRadius: 6,
            ),
          ],
        ),
        alignment: Alignment.center,
        child: Container(
          width: Responsive.value(context, mobile: 200, tablet: 236, desktop: 272),
          height: Responsive.value(context, mobile: 200, tablet: 236, desktop: 272),
          decoration: BoxDecoration(
           shape: BoxShape.circle,
            image: DecorationImage(image:  AssetImage(widget.profile.profileImage!,)),
            color: Theme.of(context).scaffoldBackgroundColor,
          ),
          alignment: Alignment.center,
          child: widget.profile.profileImage != null
              ?
          CircleAvatar(
                  radius: Responsive.value(context, mobile: 100, tablet: 118, desktop: 136),
                  backgroundColor: Colors.transparent,
                  backgroundImage: AssetImage(widget.profile.profileImage!),
                )
              : _buildInitials(context),
        ),
      ),
    ).animate().fadeIn(delay: 200.ms, duration: 700.ms).scale(begin: const Offset(0.85, 0.85));

    return Container(
      key: nav.sectionKeys[PortfolioSection.home],
      width: double.infinity,
      padding: EdgeInsets.symmetric(
        horizontal: Responsive.horizontalPadding(context),
        vertical: Responsive.value(context, mobile: 64, tablet: 90, desktop: 120),
      ),
      child: Align(
        alignment: Alignment.centerLeft,
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1200),
          child: isMobile
              ? Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [avatar, const SizedBox(height: 40), textColumn])
              : Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Expanded(flex: 6, child: textColumn),
                    const SizedBox(width: 48),
                    Expanded(flex: 4, child: Center(child: avatar)),
                  ],
                ),
        ),
      ),
    );
  }

  Widget _buildInitials(BuildContext context) {
    return Text(
      widget.profile.initials,
      style: TextStyle(
        fontSize: Responsive.value(context, mobile: 64, tablet: 76, desktop: 88),
        fontWeight: FontWeight.w800,
        foreground: Paint()
          ..shader = AppColors.accentGradient.createShader(
            const Rect.fromLTWH(0, 0, 200, 200),
          ),
      ),
    );
  }
}

class _BlinkingCursor extends StatefulWidget {
  const _BlinkingCursor();

  @override
  State<_BlinkingCursor> createState() => _BlinkingCursorState();
}

class _BlinkingCursorState extends State<_BlinkingCursor> {
  @override
  Widget build(BuildContext context) {
    return Text(
      '|',
      style: AppTextStyles.heading(color: AppColors.secondary).copyWith(fontSize: 24),
    ).animate(onPlay: (c) => c.repeat(reverse: true)).fadeIn(duration: 500.ms);
  }
}
