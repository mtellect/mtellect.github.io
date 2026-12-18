import 'package:flutter/material.dart';
import 'package:my_portfolio/utils/site_config.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:url_launcher/url_launcher.dart';

class Navbar extends StatelessWidget {
  final Function(int) onNavTap;
  const Navbar({super.key, required this.onNavTap});

  static const labels = [
    'Home',
    'Story',
    'Work',
    'Proof',
    'Services',
    'Testimonials',
    'Contact',
  ];

  @override
  Widget build(BuildContext context) {
    final light = SiteConfig.useLightEditorial;
    final isMobile = MediaQuery.of(context).size.width < 900;
    return Container(
      height: 72,
      width: double.infinity,
      decoration: BoxDecoration(
        color: (light ? Colors.white : AppColors.background).withValues(
          alpha: 0.92,
        ),
        border: Border(
          bottom: BorderSide(
            color: light ? AppColors.lightLine : Colors.white10,
          ),
        ),
      ),
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: isMobile ? 16 : 100),
        child: Row(
          children: [
            Text(
              'Maugost Okore',
              style: GoogleFonts.fraunces(
                fontSize: 20,
                fontWeight: FontWeight.w700,
                color: AppColors.ink(light),
              ),
            ),
            const Spacer(),
            if (!isMobile) ...[
              for (int i = 0; i < labels.length; i++)
                TextButton(
                  onPressed: () => onNavTap(i),
                  style: TextButton.styleFrom(
                    foregroundColor: AppColors.ink(light),
                  ),
                  child: Text(
                    labels[i],
                    style: TextStyle(
                      color: AppColors.ink(light),
                      fontWeight: FontWeight.w500,
                      fontSize: 14,
                    ),
                  ),
                ),
              const SizedBox(width: 12),
              ElevatedButton(
                onPressed: () => launchUrl(
                  Uri.parse(SiteConfig.calendlyUrl),
                  mode: LaunchMode.externalApplication,
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: light
                      ? AppColors.lightInk
                      : AppColors.primary,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                child: const Text('Let’s Talk'),
              ),
            ] else
              Builder(
                builder: (ctx) => IconButton(
                  icon: Icon(Icons.menu, color: AppColors.ink(light)),
                  onPressed: () => showModalBottomSheet(
                    context: ctx,
                    builder: (_) => SafeArea(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          for (int i = 0; i < labels.length; i++)
                            ListTile(
                              title: Text(labels[i]),
                              onTap: () {
                                Navigator.pop(ctx);
                                onNavTap(i);
                              },
                            ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
