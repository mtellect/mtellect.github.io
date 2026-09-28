import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:my_portfolio/utils/site_config.dart';
import 'package:my_portfolio/widgets/section_header.dart';
import 'package:my_portfolio/widgets/featured_video.dart';

class _Work {
  final String title, desc, asset;
  final bool isImage;
  const _Work(this.title, this.desc, this.asset, {this.isImage = false});
}

const _more = [
  _Work('Along', 'P2P logistics with realtime tracking.',
      'assets/along/mobile_create_tag_flow_add_address.mp4'),
  _Work('StyledByEsther', 'Luxury fashion commerce.',
      'assets/styledbyesther/web_website.mp4'),
  _Work('Gaamozi', 'On-demand delivery platform.',
      'assets/gaamozi/web_landing_page.png',
      isImage: true),
];

class ProjectsSection extends StatelessWidget {
  const ProjectsSection({super.key});
  @override
  Widget build(BuildContext context) {
    final light = SiteConfig.useLightEditorial;
    final isMobile = MediaQuery.of(context).size.width < 900;
    return Container(
      color: AppColors.card(light),
      padding: EdgeInsets.symmetric(
          horizontal: isMobile ? 20 : 100, vertical: 90),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SectionHeader(
              index: '05',
              eyebrow: 'Selected Work',
              title: 'More things I have shipped.',
              subtitle: 'Beyond the three featured builds.'),
          const SizedBox(height: 36),
          LayoutBuilder(builder: (ctx, c) {
            final w = isMobile ? c.maxWidth : (c.maxWidth - 32) / 3;
            return Wrap(
              spacing: 16,
              runSpacing: 16,
              children: [for (final m in _more) _card(m, w, light)],
            );
          }),
          const SizedBox(height: 40),
          Center(
            child: ElevatedButton.icon(
              onPressed: () => launchUrl(
                  Uri.parse('${SiteConfig.githubUrl}?tab=repositories')),
              icon: const FaIcon(FontAwesomeIcons.github, size: 18),
              label: const Text('Explore More on GitHub'),
              style: ElevatedButton.styleFrom(
                  backgroundColor:
                      light ? AppColors.lightInk : AppColors.primary,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(
                      horizontal: 28, vertical: 18),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12))),
            ),
          ),
        ],
      ),
    );
  }

  Widget _card(_Work m, double w, bool light) {
    return Container(
      width: w,
      decoration: BoxDecoration(
        color: AppColors.bg(light),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
            color: light ? AppColors.lightLine : Colors.white10),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius:
                const BorderRadius.vertical(top: Radius.circular(20)),
            child: SizedBox(
              height: 320,
              width: double.infinity,
              child: m.isImage
                  ? Image.asset(m.asset, fit: BoxFit.cover)
                  : Container(
                      color: const Color(0xFF111111),
                      child: FeaturedVideo(path: m.asset)),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(m.title,
                    style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w800,
                        color: AppColors.ink(light))),
                const SizedBox(height: 6),
                Text(m.desc,
                    style: TextStyle(color: AppColors.muted(light))),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
