import 'package:flutter/material.dart';
import 'package:my_portfolio/utils/site_config.dart';
import 'package:my_portfolio/widgets/section_header.dart';
import 'package:my_portfolio/sections/service_card.dart';

class ServicesSection extends StatelessWidget {
  const ServicesSection({super.key});
  @override
  Widget build(BuildContext context) {
    final light = SiteConfig.useLightEditorial;
    final isMobile = MediaQuery.of(context).size.width < 900;
    return Container(
      color: AppColors.bg(light),
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 20 : 100,
        vertical: 100,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SectionHeader(
            index: '08',
            eyebrow: 'Services',
            title: 'Three ways to work with me.',
            subtitle:
                'Every engagement maps to something I have shipped — AI-accelerated delivery, senior-owned production quality.',
          ),
          const SizedBox(height: 40),
          isMobile
              ? Column(
                  children: [
                    for (final s in SiteConfig.services)
                      ServiceCard(data: s, light: light),
                  ],
                )
              : IntrinsicHeight(
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      for (final s in SiteConfig.services)
                        Expanded(
                          child: ServiceCard(data: s, light: light),
                        ),
                    ],
                  ),
                ),
          const SizedBox(height: 24),
          Center(
            child: Text(
              'Not sure which one fits? Tell me what you are building and I will point you to it.',
              textAlign: TextAlign.center,
              style: TextStyle(color: AppColors.muted(light)),
            ),
          ),
        ],
      ),
    );
  }
}
