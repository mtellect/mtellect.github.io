import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:my_portfolio/utils/site_config.dart';
import 'package:my_portfolio/widgets/section_header.dart';
import 'package:my_portfolio/sections/featured_data.dart';
import 'package:my_portfolio/widgets/case_dialog.dart';
import 'package:my_portfolio/widgets/featured_video.dart';

class FeaturedWorkSection extends StatelessWidget {
  const FeaturedWorkSection({super.key});
  @override
  Widget build(BuildContext context) {
    final light = SiteConfig.useLightEditorial;
    final isMobile = MediaQuery.of(context).size.width < 900;
    return Container(
      width: double.infinity,
      color: AppColors.bg(light),
      padding: EdgeInsets.symmetric(
          horizontal: isMobile ? 20 : 100, vertical: 100),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SectionHeader(
              index: '02',
              eyebrow: 'Featured Projects',
              title: 'Work that shipped, and stayed shipped.'),
          const SizedBox(height: 48),
          for (int i = 0; i < featuredProjects.length; i++) ...[
            _row(context, featuredProjects[i], i.isEven, isMobile, light),
            const SizedBox(height: 64),
          ],
        ],
      ),
    );
  }

  Widget _row(BuildContext ctx, FeaturedProject p, bool videoLeft,
      bool isMobile, bool light) {
    final video = ClipRRect(
      borderRadius: BorderRadius.circular(24),
      child: Container(
        color: light ? AppColors.panel : AppColors.surface,
        child: AspectRatio(
            aspectRatio: 9 / 14, child: FeaturedVideo(path: p.video)),
      ),
    );
    final text = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(p.index,
            style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w800,
                color: AppColors.muted(light))),
        const SizedBox(height: 8),
        Text(p.title,
            style: TextStyle(
                fontSize: 36,
                fontWeight: FontWeight.w700,
                color: AppColors.ink(light))),
        const SizedBox(height: 6),
        Text('My Role · ${p.role}',
            style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: AppColors.muted(light))),
        const SizedBox(height: 12),
        Text(p.desc,
            style: TextStyle(
                fontSize: 16, height: 1.6, color: AppColors.muted(light))),
        const SizedBox(height: 14),
        Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [for (final s in p.stack) _chip(s, light)]),
        const SizedBox(height: 12),
        for (final o in p.outcomes)
          Padding(
              padding: const EdgeInsets.only(bottom: 4),
              child: Text('✓ $o',
                  style: TextStyle(
                      fontSize: 14,
                      color: AppColors.ink(light),
                      fontWeight: FontWeight.w600))),
        const SizedBox(height: 16),
        ElevatedButton(
          onPressed: () => openCaseDialog(ctx, p),
          style: ElevatedButton.styleFrom(
              backgroundColor:
                  light ? AppColors.lightInk : AppColors.primary,
              foregroundColor: Colors.white,
              padding:
                  const EdgeInsets.symmetric(horizontal: 22, vertical: 16),
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12))),
          child: const Text('View Case Study'),
        ),
        if (p.links.isNotEmpty) ...[
          const SizedBox(height: 18),
          Text('AVAILABLE ON',
              style: TextStyle(
                  fontSize: 12,
                  letterSpacing: 1.5,
                  fontWeight: FontWeight.w700,
                  color: AppColors.muted(light))),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final e in p.links.entries)
                OutlinedButton(
                  onPressed: () => launchUrl(Uri.parse(e.value),
                      mode: LaunchMode.externalApplication),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: AppColors.ink(light),
                    side: BorderSide(
                        color:
                            light ? AppColors.lightLine : Colors.white10),
                    padding: const EdgeInsets.symmetric(
                        horizontal: 14, vertical: 10),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10)),
                  ),
                  child: Text(e.key,
                      style: const TextStyle(
                          fontSize: 13, fontWeight: FontWeight.w600)),
                ),
            ],
          ),
        ],
      ],
    );
    if (isMobile) {
      return Column(children: [
        SizedBox(height: 420, child: video),
        const SizedBox(height: 24),
        text
      ]);
    }
    final left = videoLeft
        ? Expanded(flex: 4, child: SizedBox(height: 520, child: video))
        : Expanded(flex: 6, child: text);
    final right = videoLeft
        ? Expanded(flex: 6, child: text)
        : Expanded(flex: 4, child: SizedBox(height: 520, child: video));
    return Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
      left,
      const SizedBox(width: 48),
      right
    ]);
  }

  Widget _chip(String s, bool light) => Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        decoration: BoxDecoration(
            color: light ? AppColors.lightChip : AppColors.surface,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
                color: light ? AppColors.lightLine : Colors.white10)),
        child: Text(s,
            style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: AppColors.ink(light))),
      );
}
