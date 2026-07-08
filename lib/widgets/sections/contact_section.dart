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
import '../common/section_title.dart';

class ContactSection extends StatefulWidget {
  final ProfileModel profile;
  final SocialLinksModel socials;
  const ContactSection({super.key, required this.profile, required this.socials});

  @override
  State<ContactSection> createState() => _ContactSectionState();
}

class _ContactSectionState extends State<ContactSection> {
  final _formKey = GlobalKey<FormState>();
  final _nameCtrl = TextEditingController();
  final _emailCtrl = TextEditingController();
  final _phoneCtrl = TextEditingController();
  final _messageCtrl = TextEditingController();
  bool _sent = false;

  @override
  void dispose() {
    _nameCtrl.dispose();
    _emailCtrl.dispose();
    _phoneCtrl.dispose();
    _messageCtrl.dispose();
    super.dispose();
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) return;
    // Opens the visitor's mail client pre-filled with the message so the
    // portfolio needs no backend to receive submissions.
    final subject = Uri.encodeComponent('Portfolio contact from ${_nameCtrl.text}');
    final body = Uri.encodeComponent(
      'Name: ${_nameCtrl.text}\nEmail: ${_emailCtrl.text}\nPhone: ${_phoneCtrl.text}\n\n${_messageCtrl.text}',
    );
    UrlService.open('mailto:${widget.profile.email}?subject=$subject&body=$body');
    setState(() => _sent = true);
  }

  @override
  Widget build(BuildContext context) {
    final isMobile = Responsive.isMobile(context);
    final nav = context.read<NavViewModel>();
    final scheme = Theme.of(context).colorScheme;

    final infoItems = [
      (Icons.email_rounded, widget.profile.email, () => UrlService.openEmail(widget.profile.email)),
      (Icons.phone_rounded, widget.profile.phone, () => UrlService.openPhone(widget.profile.phone)),
      (Icons.location_on_rounded, widget.profile.location, () {}),
      if (widget.socials.github != null)
        (Icons.code_rounded, 'GitHub', () => UrlService.open(widget.socials.github!)),
      if (widget.socials.linkedin != null)
        (Icons.business_center_rounded, 'LinkedIn', () => UrlService.open(widget.socials.linkedin!)),
      if (widget.socials.whatsapp != null)
        (Icons.chat_rounded, 'WhatsApp', () => UrlService.openWhatsApp(widget.socials.whatsapp!)),
    ];

    final form = Form(
      key: _formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TextFormField(
            controller: _nameCtrl,
            decoration: const InputDecoration(labelText: 'Your Name', hintText: 'Enter your name'),
            validator: (v) => (v == null || v.trim().isEmpty) ? 'Please enter your name' : null,
          ),
          const SizedBox(height: 16),
          TextFormField(
            controller: _emailCtrl,
            decoration: const InputDecoration(labelText: 'Your Email', hintText: 'Enter your email'),
            validator: (v) {
              if (v == null || v.trim().isEmpty) return 'Please enter your email';
              final ok = RegExp(r'^[\w\.\-]+@[\w\-]+\.[\w\.\-]+$').hasMatch(v.trim());
              return ok ? null : 'Enter a valid email';
            },
          ),
          const SizedBox(height: 16),
          TextFormField(
            controller: _phoneCtrl,
            decoration: const InputDecoration(labelText: 'Phone Number (optional)', hintText: 'Enter your phone'),
          ),
          const SizedBox(height: 16),
          TextFormField(
            controller: _messageCtrl,
            maxLines: 5,
            decoration: const InputDecoration(labelText: 'Message', hintText: 'Your message'),
            validator: (v) => (v == null || v.trim().isEmpty) ? 'Please enter a message' : null,
          ),
          const SizedBox(height: 24),
          CustomButton(label: 'Send Message', icon: Icons.send_rounded, onPressed: _submit),
          if (_sent) ...[
            const SizedBox(height: 14),
            Text(
              'Your email client should now open with the message ready to send.',
              style: AppTextStyles.body(color: AppColors.secondary),
            ),
          ],
        ],
      ),
    );

    final infoColumn = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "Let's talk",
          style: AppTextStyles.heading(color: scheme.onSurface).copyWith(fontSize: 24),
        ),
        const SizedBox(height: 12),
        Text(
          'Have a project in mind or just want to connect? Reach out through any of these channels.',
          style: AppTextStyles.body(color: scheme.onSurface.withValues(alpha: 0.7)),
        ),
        const SizedBox(height: 28),
        for (final item in infoItems)
          Padding(
            padding: const EdgeInsets.only(bottom: 16),
            child: InkWell(
              onTap: item.$3,
              borderRadius: BorderRadius.circular(10),
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      gradient: AppColors.accentGradient,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(item.$1, color: Colors.white, size: 18),
                  ),
                  const SizedBox(width: 14),
                  Text(item.$2, style: AppTextStyles.body(color: scheme.onSurface)),
                ],
              ),
            ),
          ),
      ],
    );

    return Container(
      key: nav.sectionKeys[PortfolioSection.contact],
      width: double.infinity,
      color: scheme.surface.withValues(alpha: 0.4),
      padding: EdgeInsets.symmetric(
        horizontal: Responsive.horizontalPadding(context),
        vertical: Responsive.value(context, mobile: 56, tablet: 80, desktop: 96),
      ),
      child: Align(
        alignment: Alignment.centerLeft,
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1000),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SectionTitle(
                eyebrow: 'Contact',
                title: 'Get in touch',
                alignment: Alignment.centerLeft,
              ),
              const SizedBox(height: 40),
              isMobile
                  ? Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [infoColumn, const SizedBox(height: 40), form])
                  : IntrinsicHeight(
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(flex: 4, child: infoColumn),
                          const SizedBox(width: 56),
                          Expanded(flex: 6, child: form),
                        ],
                      ),
                    ),
            ],
          ),
        ),
      ),
    ).animate().fadeIn(duration: 500.ms);
  }
}
