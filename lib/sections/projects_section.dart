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
  _Work(
    'Along',
    'P2P logistics with realtime tracking.',
    'assets/along/mobile_create_tag_flow_add_address.mp4',
  ),
  _Work(
    'Gaamozi',
    'On-demand delivery platform.',
    'assets/gaamozi/web_landing_page.png',
    isImage: true,
  ),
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
        horizontal: isMobile ? 20 : 100,
        vertical: 90,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SectionHeader(
            index: '03',
            eyebrow: 'Selected Work',
            title: 'Even more from the archive.',
            subtitle: 'Beyond the featured builds.',
          ),
          const SizedBox(height: 36),
          LayoutBuilder(
            builder: (ctx, c) {
              final w = isMobile ? c.maxWidth : (c.maxWidth - 32) / 3;
              return Wrap(
                spacing: 16,
                runSpacing: 16,
                children: [for (final m in _more) _card(m, w, light)],
              );
            },
          ),
          const SizedBox(height: 40),
          Center(
            child: ElevatedButton.icon(
              onPressed: () => launchUrl(
                Uri.parse('${SiteConfig.githubUrl}?tab=repositories'),
              ),
              icon: const FaIcon(FontAwesomeIcons.github, size: 18),
              label: const Text('Explore More on GitHub'),
              style: ElevatedButton.styleFrom(
                backgroundColor: light ? AppColors.lightInk : AppColors.primary,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(
                  horizontal: 28,
                  vertical: 18,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
          ),
          const SizedBox(height: 56),
          const SectionHeader(
            index: '03B',
            eyebrow: 'Open Source & R&D',
            title: 'Engineering beyond the app screen.',
            subtitle:
                'Deep Dart/Flutter tooling and a Dart-first VTO engine — owned end to end.',
          ),
          const SizedBox(height: 28),
          isMobile
              ? Column(
                  children: [
                    _researchCard(
                      title: 'Dart SDK Protector',
                      badge: 'Open source',
                      desc:
                          'Dart/Flutter toolchain that protects proprietary SDKs via source-stripped Dart Kernel (.dill) compilation, generated public API stubs and build-shim/AOT linkage — commercial package distribution without shipping source.',
                      stack: const ['Dart', 'Flutter', 'Kernel/AOT', 'CLI'],
                      cta: 'View on GitHub',
                      url: SiteConfig.dartSdkProtectorUrl,
                      light: light,
                    ),
                    _researchCard(
                      title: 'Prism VTO Engine',
                      badge: 'Private · walkthrough available',
                      desc:
                          'Dart-first eyewear virtual try-on engine for Flutter mobile/web — tracker/renderer/scene architecture, native and web platform hooks, asset contracts and signed licence/entitlement service.',
                      stack: const [
                        'Dart',
                        'Flutter',
                        'Kotlin',
                        'Swift',
                        'Web',
                      ],
                      cta: 'Request walkthrough',
                      url:
                          'mailto:${SiteConfig.email}?subject=Prism%20VTO%20Engine%20walkthrough',
                      light: light,
                    ),
                  ],
                )
              : Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: _researchCard(
                        title: 'Dart SDK Protector',
                        badge: 'Open source',
                        desc:
                            'Dart/Flutter toolchain that protects proprietary SDKs via source-stripped Dart Kernel (.dill) compilation, generated public API stubs and build-shim/AOT linkage — commercial package distribution without shipping source.',
                        stack: const ['Dart', 'Flutter', 'Kernel/AOT', 'CLI'],
                        cta: 'View on GitHub',
                        url: SiteConfig.dartSdkProtectorUrl,
                        light: light,
                      ),
                    ),
                    const SizedBox(width: 20),
                    Expanded(
                      child: _researchCard(
                        title: 'Prism VTO Engine',
                        badge: 'Private · walkthrough available',
                        desc:
                            'Dart-first eyewear virtual try-on engine for Flutter mobile/web — tracker/renderer/scene architecture, native and web platform hooks, asset contracts and signed licence/entitlement service.',
                        stack: const [
                          'Dart',
                          'Flutter',
                          'Kotlin',
                          'Swift',
                          'Web',
                        ],
                        cta: 'Request walkthrough',
                        url:
                            'mailto:${SiteConfig.email}?subject=Prism%20VTO%20Engine%20walkthrough',
                        light: light,
                      ),
                    ),
                  ],
                ),
        ],
      ),
    );
  }

  Widget _researchCard({
    required String title,
    required String badge,
    required String desc,
    required List<String> stack,
    required String cta,
    required String url,
    required bool light,
  }) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: AppColors.bg(light),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: light ? AppColors.lightLine : Colors.white10),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            badge.toUpperCase(),
            style: TextStyle(
              fontSize: 11,
              letterSpacing: 1.4,
              fontWeight: FontWeight.w800,
              color: AppColors.muted(light),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            title,
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.w800,
              color: AppColors.ink(light),
            ),
          ),
          const SizedBox(height: 10),
          Text(
            desc,
            style: TextStyle(height: 1.55, color: AppColors.muted(light)),
          ),
          const SizedBox(height: 14),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [for (final s in stack) _skillChip(s, light)],
          ),
          const SizedBox(height: 16),
          OutlinedButton.icon(
            onPressed: () =>
                launchUrl(Uri.parse(url), mode: LaunchMode.externalApplication),
            icon: const FaIcon(
              FontAwesomeIcons.arrowUpRightFromSquare,
              size: 14,
            ),
            label: Text(cta),
            style: OutlinedButton.styleFrom(
              foregroundColor: AppColors.ink(light),
              side: BorderSide(
                color: light ? AppColors.lightLine : Colors.white10,
              ),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _skillChip(String s, bool light) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
    decoration: BoxDecoration(
      color: AppColors.card(light),
      borderRadius: BorderRadius.circular(20),
      border: Border.all(color: light ? AppColors.lightLine : Colors.white10),
    ),
    child: Text(
      s,
      style: TextStyle(
        fontSize: 12,
        fontWeight: FontWeight.w600,
        color: AppColors.ink(light),
      ),
    ),
  );

  Widget _card(_Work m, double w, bool light) {
    return Container(
      width: w,
      decoration: BoxDecoration(
        color: AppColors.bg(light),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: light ? AppColors.lightLine : Colors.white10),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
            child: SizedBox(
              height: 320,
              width: double.infinity,
              child: m.isImage
                  ? Image.asset(m.asset, fit: BoxFit.cover)
                  : Container(
                      color: AppColors.panel,
                      child: FeaturedVideo(path: m.asset),
                    ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  m.title,
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w800,
                    color: AppColors.ink(light),
                  ),
                ),
                const SizedBox(height: 6),
                Text(m.desc, style: TextStyle(color: AppColors.muted(light))),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
