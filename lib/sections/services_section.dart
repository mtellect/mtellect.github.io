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
          horizontal: isMobile ? 20 : 100, vertical: 100),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SectionHeader(
              index: '02',
              eyebrow: 'Services',
              title: 'Choose how we can work.',
              subtitle:
                  'Three offers mapped to what I have actually shipped.'),
          const SizedBox(height: 40),
          isMobile
              ? Column(children: [
                  for (final s in SiteConfig.services)
                    ServiceCard(data: s, light: light)
                ])
              : IntrinsicHeight(
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      for (final s in SiteConfig.services)
                        Expanded(
                            child: ServiceCard(data: s, light: light)),
                    ],
                  ),
                ),
          const SizedBox(height: 24),
          Center(
            child: Text(
                'Not sure which fits? Tell me what you are building.',
                textAlign: TextAlign.center,
                style: TextStyle(color: AppColors.muted(light))),
          ),
        ],
      ),
    );
  }
}
