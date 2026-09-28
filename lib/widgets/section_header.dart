import 'package:flutter/material.dart';
import 'package:my_portfolio/utils/site_config.dart';
import 'package:google_fonts/google_fonts.dart';

class SectionHeader extends StatelessWidget {
  final String index;
  final String eyebrow;
  final String title;
  final String? subtitle;
  const SectionHeader({super.key, required this.index, required this.eyebrow, required this.title, this.subtitle});

  @override
  Widget build(BuildContext context) {
    final light = SiteConfig.useLightEditorial;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('$index — $eyebrow',
            style: TextStyle(
                fontSize: 13, letterSpacing: 2, fontWeight: FontWeight.w700,
                color: AppColors.muted(light))),
        const SizedBox(height: 12),
        Text(title,
            style: GoogleFonts.fraunces(
                fontSize: 40, fontWeight: FontWeight.w600,
                color: AppColors.ink(light), height: 1.1)),
        if (subtitle != null) ...[
          const SizedBox(height: 12),
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 640),
            child: Text(subtitle!,
                style: TextStyle(fontSize: 17, height: 1.6, color: AppColors.muted(light))),
          ),
        ],
      ],
    );
  }
}
