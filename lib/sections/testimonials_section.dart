import 'package:flutter/material.dart';
import 'package:my_portfolio/utils/site_config.dart';
import 'package:my_portfolio/widgets/section_header.dart';

class TestimonialsSection extends StatelessWidget {
  const TestimonialsSection({super.key});
  @override
  Widget build(BuildContext context) {
    final light = SiteConfig.useLightEditorial;
    final isMobile = MediaQuery.of(context).size.width < 900;
    return Container(
      color: AppColors.bg(light),
      padding: EdgeInsets.symmetric(
          horizontal: isMobile ? 20 : 100, vertical: 100),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SectionHeader(
              index: '03',
              eyebrow: 'Testimonials',
              title: 'What people say.'),
          const SizedBox(height: 40),
          Wrap(
            spacing: 16,
            runSpacing: 16,
            children: [
              for (final t in SiteConfig.testimonials)
                SizedBox(
                  width: isMobile ? double.infinity : 420,
                  child: Container(
                    padding: const EdgeInsets.all(24),
                    decoration: BoxDecoration(
                      color: AppColors.card(light),
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(
                          color: light
                              ? AppColors.lightLine
                              : Colors.white10),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('"${t['quote']}"',
                            style: TextStyle(
                                fontSize: 15,
                                height: 1.6,
                                color: AppColors.ink(light))),
                        const SizedBox(height: 16),
                        Text(t['name']!,
                            style: TextStyle(
                                fontWeight: FontWeight.w800,
                                color: AppColors.ink(light))),
                        Text(t['role']!,
                            style: TextStyle(
                                color: AppColors.muted(light))),
                      ],
                    ),
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }
}
