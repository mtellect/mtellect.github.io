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
          horizontal: isMobile ? 20 : 100, vertical: 90),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SectionHeader(
              index: '07',
              eyebrow: 'Contact',
              title: 'Building something? Let’s talk.',
              subtitle:
                  'Whether you need a mobile product, a wallet hardening pass, or extra engineering support.'),
          const SizedBox(height: 32),
          Wrap(spacing: 12, runSpacing: 12, children: [
            _btn('WhatsApp', const FaIcon(FontAwesomeIcons.whatsapp, size: 16),
                SiteConfig.whatsappUrl, light),
            _btn('Email', const FaIcon(FontAwesomeIcons.envelope, size: 16),
                'mailto:${SiteConfig.email}', light),
            _btn('Book A Call', const FaIcon(FontAwesomeIcons.calendar, size: 16),
                SiteConfig.calendlyUrl, light),
            _btn('Download CV', const FaIcon(FontAwesomeIcons.download, size: 16),
                'assets/Maugost_Okore_CV.pdf', light),
          ]),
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
          padding:
              const EdgeInsets.symmetric(horizontal: 22, vertical: 16),
          shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12))),
    );
  }
}
