import 'package:flutter/material.dart';
import 'package:my_portfolio/utils/site_config.dart';
import 'package:my_portfolio/sections/hero_parts.dart';

class HeroSection extends StatelessWidget {
  const HeroSection({super.key});
  @override
  Widget build(BuildContext context) {
    final light = SiteConfig.useLightEditorial;
    final isMobile = MediaQuery.of(context).size.width < 900;
    return Container(
      width: double.infinity,
      color: AppColors.bg(light),
      padding: EdgeInsets.only(
          left: isMobile ? 20 : 100,
          right: isMobile ? 20 : 100,
          top: 140,
          bottom: 60),
      child: isMobile
          ? Column(children: [
              heroPhoto(light),
              const SizedBox(height: 32),
              heroCopy(isMobile, light),
              const SizedBox(height: 24),
              trustedStrip(light, center: true),
            ])
          : Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Expanded(child: heroCopy(isMobile, light)),
                      const SizedBox(width: 48),
                      heroPhoto(light),
                    ]),
                const SizedBox(height: 48),
                trustedStrip(light),
              ],
            ),
    );
  }
}
