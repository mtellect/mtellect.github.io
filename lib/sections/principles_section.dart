import 'package:flutter/material.dart';
import 'package:my_portfolio/utils/site_config.dart';
import 'package:my_portfolio/widgets/section_header.dart';

class PrinciplesSection extends StatelessWidget {
  const PrinciplesSection({super.key});

  @override
  Widget build(BuildContext context) {
    final light = SiteConfig.useLightEditorial;
    final isMobile = MediaQuery.of(context).size.width < 900;
    return Container(
      width: double.infinity,
      color: AppColors.card(light),
      padding: EdgeInsets.symmetric(
          horizontal: isMobile ? 20 : 100, vertical: 100),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SectionHeader(
            index: '05',
            eyebrow: 'How I Work',
            title: 'The rules I bring to every product.',
          ),
          const SizedBox(height: 36),
          for (final p in SiteConfig.principles) _row(p, isMobile, light),
        ],
      ),
    );
  }

  Widget _row(Map<String, String> p, bool isMobile, bool light) {
    final number = Text(p['n']!,
        style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w800,
            color: AppColors.muted(light)));
    final body = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(p['title']!,
            style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.w800,
                height: 1.25,
                color: AppColors.ink(light))),
        const SizedBox(height: 8),
        Text(p['desc']!,
            style: TextStyle(
                fontSize: 16, height: 1.6, color: AppColors.muted(light))),
      ],
    );
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 26),
      decoration: BoxDecoration(
        border: Border(
          top: BorderSide(
              color: light ? AppColors.lightLine : Colors.white10),
        ),
      ),
      child: isMobile
          ? Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [number, const SizedBox(height: 10), body])
          : Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(width: 60, child: number),
                Expanded(child: body),
              ],
            ),
    );
  }
}
