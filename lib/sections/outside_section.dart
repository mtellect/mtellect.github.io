import 'package:flutter/material.dart';
import 'package:my_portfolio/utils/site_config.dart';
import 'package:my_portfolio/widgets/section_header.dart';

class OutsideSection extends StatelessWidget {
  const OutsideSection({super.key});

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
            index: '10',
            eyebrow: 'Outside The Code',
            title: 'When I am not shipping.',
          ),
          const SizedBox(height: 32),
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 720),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(SiteConfig.outsideIntro,
                    style: TextStyle(
                        fontSize: 18,
                        height: 1.75,
                        color: AppColors.ink(light))),
                const SizedBox(height: 24),
                Wrap(
                  spacing: 12,
                  runSpacing: 12,
                  children: [
                    for (final t in SiteConfig.outsideTags)
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 18, vertical: 10),
                        decoration: BoxDecoration(
                          color: AppColors.card(light),
                          borderRadius: BorderRadius.circular(24),
                          border: Border.all(
                              color: light
                                  ? AppColors.lightLine
                                  : Colors.white10),
                        ),
                        child: Text(t,
                            style: TextStyle(
                                fontWeight: FontWeight.w700,
                                color: AppColors.ink(light))),
                      ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
