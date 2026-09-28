import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:my_portfolio/utils/site_config.dart';

Widget heroCopy(bool isMobile, bool light) {
  return Column(
    crossAxisAlignment:
        isMobile ? CrossAxisAlignment.center : CrossAxisAlignment.start,
    children: [
      Text('MAUGOST OKORE · SENIOR SOFTWARE ENGINEER',
              style: TextStyle(
                  fontSize: 13,
                  letterSpacing: 2,
                  fontWeight: FontWeight.w700,
                  color: AppColors.muted(light)))
          .animate()
          .fadeIn(duration: 400.ms),
      const SizedBox(height: 16),
      Text('I Build Mobile Platforms That Look Good And Work Even Better.',
              textAlign: isMobile ? TextAlign.center : TextAlign.start,
              style: GoogleFonts.fraunces(
                  fontSize: isMobile ? 40 : 60,
                  fontWeight: FontWeight.w600,
                  height: 1.1,
                  color: AppColors.ink(light)))
          .animate()
          .fadeIn(delay: 150.ms, duration: 500.ms),
      const SizedBox(height: 16),
      Text(
              '12+ years shipping production products. 8+ years Flutter/Dart. Flagship app at 500,000+ downloads. Teams up to 10.',
              textAlign: isMobile ? TextAlign.center : TextAlign.start,
              style: TextStyle(
                  fontSize: 17, height: 1.6, color: AppColors.muted(light)))
          .animate()
          .fadeIn(delay: 300.ms, duration: 500.ms),
      const SizedBox(height: 28),
      Wrap(
        alignment: isMobile ? WrapAlignment.center : WrapAlignment.start,
        spacing: 12,
        runSpacing: 12,
        children: [
          ElevatedButton(
            onPressed: () => launchUrl(Uri.parse(SiteConfig.calendlyUrl),
                mode: LaunchMode.externalApplication),
            style: ElevatedButton.styleFrom(
                backgroundColor: light ? AppColors.lightInk : AppColors.primary,
                foregroundColor: Colors.white,
                padding:
                    const EdgeInsets.symmetric(horizontal: 26, vertical: 18),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12))),
            child: const Text('Hire Me'),
          ),
          OutlinedButton(
            onPressed: () => launchUrl(Uri.parse('assets/Maugost_Okore_CV.pdf'),
                mode: LaunchMode.externalApplication),
            style: OutlinedButton.styleFrom(
                foregroundColor: AppColors.ink(light),
                side: BorderSide(
                    color: light
                        ? AppColors.lightInk
                        : AppColors.textSecondary),
                padding:
                    const EdgeInsets.symmetric(horizontal: 26, vertical: 18),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12))),
            child: const Text('Download CV'),
          ),
        ],
      ).animate().fadeIn(delay: 450.ms),
    ],
  );
}

Widget heroPhoto() {
  return Container(
    width: 280,
    height: 340,
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(24),
      border: Border.all(color: AppColors.lightLine),
      image: const DecorationImage(
        image: AssetImage('assets/passport_photo.png'),
        fit: BoxFit.cover,
      ),
    ),
  ).animate().fadeIn(duration: 600.ms).scale();
}

Widget trustedStrip(bool light) {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text('TRUSTED BY AMAZING COMPANIES',
          style: TextStyle(
              fontSize: 12,
              letterSpacing: 2,
              fontWeight: FontWeight.w700,
              color: AppColors.muted(light))),
      const SizedBox(height: 12),
      Wrap(
        spacing: 12,
        runSpacing: 12,
        children: [
          for (final t in SiteConfig.trustedBy)
            Container(
              padding:
                  const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
              decoration: BoxDecoration(
                color: AppColors.card(light),
                borderRadius: BorderRadius.circular(24),
                border: Border.all(
                    color: light ? AppColors.lightLine : Colors.white10),
              ),
              child: Text(t,
                  style: TextStyle(
                      fontWeight: FontWeight.w700,
                      color: AppColors.ink(light))),
            ),
        ],
      ),
    ],
  );
}
