import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:my_portfolio/utils/site_config.dart';
import 'package:my_portfolio/widgets/section_header.dart';

class ContactSection extends StatelessWidget {
  const ContactSection({super.key});
  @override
  Widget build(BuildContext context) {
    final light = SiteConfig.useLightEditorial;
    final isMobile = MediaQuery.of(context).size.width < 900;
    return Container(
      color: AppColors.bg(light),
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 20 : 100,
        vertical: 90,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SectionHeader(
            index: '11',
            eyebrow: 'Contact',
            title: 'Open to senior mobile / full-stack roles. Let’s talk.',
            subtitle:
                'Remote-first from Nigeria (UTC+1), overlap-friendly with US/EU teams. Open to full-time roles and selected contract work — tell me what you are building.',
          ),
          const SizedBox(height: 32),
          Wrap(
            spacing: 12,
            runSpacing: 12,
            children: [
              _btn(
                'Email',
                const FaIcon(FontAwesomeIcons.envelope, size: 16),
                'mailto:${SiteConfig.email}',
                light,
              ),
              _btn(
                'LinkedIn',
                const FaIcon(FontAwesomeIcons.linkedin, size: 16),
                SiteConfig.linkedinUrl,
                light,
              ),
              _btn(
                'GitHub',
                const FaIcon(FontAwesomeIcons.github, size: 16),
                SiteConfig.githubUrl,
                light,
              ),
              _btn(
                'Download CV',
                const FaIcon(FontAwesomeIcons.download, size: 16),
                SiteConfig.cvUrl,
                light,
              ),
              _btn(
                'Book A Call',
                const FaIcon(FontAwesomeIcons.calendar, size: 16),
                SiteConfig.calendlyUrl,
                light,
              ),
              _btn(
                'WhatsApp',
                const FaIcon(FontAwesomeIcons.whatsapp, size: 16),
                SiteConfig.whatsappUrl,
                light,
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _btn(String label, FaIcon icon, String url, bool light) {
    return ElevatedButton.icon(
      onPressed: () =>
          launchUrl(Uri.parse(url), mode: LaunchMode.externalApplication),
      icon: icon,
      label: Text(label),
      style: ElevatedButton.styleFrom(
        backgroundColor: light ? AppColors.lightInk : AppColors.surface,
        foregroundColor: Colors.white,
        padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 16),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );
  }
}
