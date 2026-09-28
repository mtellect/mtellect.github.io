import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:my_portfolio/utils/site_config.dart';

FaIcon iconForService(String key, {double size = 22}) {
  switch (key) {
    case 'shield':
      return FaIcon(
        FontAwesomeIcons.shieldHalved,
        size: size,
        color: Colors.white,
      );
    case 'users':
      return FaIcon(FontAwesomeIcons.users, size: size, color: Colors.white);
    default:
      return FaIcon(FontAwesomeIcons.rocket, size: size, color: Colors.white);
  }
}

class ServiceCard extends StatelessWidget {
  final Map<String, dynamic> data;
  final bool light;
  const ServiceCard({super.key, required this.data, required this.light});

  @override
  Widget build(BuildContext context) {
    final featured = data['featured'] == true;
    final ink = AppColors.ink(light);
    return Container(
      margin: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: AppColors.card(light),
        borderRadius: BorderRadius.circular(28),
        border: Border.all(
          color: featured
              ? (light ? AppColors.lightInk : Colors.white)
              : (light ? AppColors.lightLine : Colors.white10),
          width: featured ? 2 : 1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [_header(ink), _priceBox(ink), _features(ink), _cta()],
      ),
    );
  }

  Widget _header(Color ink) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(28, 24, 28, 0),
      child: Row(
        children: [
          Container(
            width: 52,
            height: 52,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: light ? AppColors.lightInk : AppColors.surface,
              borderRadius: BorderRadius.circular(16),
            ),
            child: iconForService(data['icon'] as String),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '${data['index']} · ${data['tag']}',
                  style: TextStyle(
                    fontSize: 12,
                    letterSpacing: 1.2,
                    fontWeight: FontWeight.w800,
                    color: AppColors.muted(light),
                  ),
                ),
                Text(
                  data['title'],
                  style: TextStyle(
                    fontSize: 21,
                    fontWeight: FontWeight.w800,
                    color: ink,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _priceBox(Color ink) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(28, 18, 28, 0),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          color: AppColors.bg(light),
          borderRadius: BorderRadius.circular(18),
          border: Border.all(
            color: light ? AppColors.lightLine : Colors.white10,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              data['price'],
              style: TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.w800,
                color: ink,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              data['duration'],
              style: TextStyle(
                fontWeight: FontWeight.w600,
                color: AppColors.muted(light),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _features(Color ink) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(28, 18, 28, 0),
      child: Column(
        children: [
          for (final f in (data['features'] as List))
            Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    margin: const EdgeInsets.only(top: 4),
                    width: 18,
                    height: 18,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: light ? AppColors.lightInk : AppColors.surface,
                    ),
                    child: const Icon(
                      Icons.check,
                      size: 12,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      f as String,
                      style: TextStyle(height: 1.5, color: ink),
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }

  Widget _cta() {
    return Padding(
      padding: const EdgeInsets.all(24),
      child: SizedBox(
        width: double.infinity,
        child: ElevatedButton(
          onPressed: () => launchUrl(
            Uri.parse(SiteConfig.calendlyUrl),
            mode: LaunchMode.externalApplication,
          ),
          style: ElevatedButton.styleFrom(
            backgroundColor: light ? AppColors.lightInk : AppColors.surface,
            foregroundColor: Colors.white,
            padding: const EdgeInsets.symmetric(vertical: 18),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(14),
            ),
          ),
          child: Text(
            data['cta'],
            style: const TextStyle(fontWeight: FontWeight.w700),
          ),
        ),
      ),
    );
  }
}
