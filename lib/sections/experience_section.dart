import 'package:flutter/material.dart';
import 'package:my_portfolio/utils/site_config.dart';
import 'package:my_portfolio/widgets/section_header.dart';

class ExperienceSection extends StatelessWidget {
  const ExperienceSection({super.key});

  static const _roles = [
    {
      'role': 'Senior Software Engineer (App Team)',
      'co': 'Eyewa',
      'period': 'Flagship eyewear app · 500,000+ downloads · app team (no backend)',
      'points': [
        'Built the Virtual Try-On (VTO) experience with ARCore (Android) and ARKit (iOS) — customers try on eyewear digitally with high precision.',
        'Custom rendering and performance optimization for real-time, cross-platform try-on.',
        'Native bridging: custom plugins and SDK modules in Swift and Kotlin via Platform Channels.',
        'Stability: modular refactor of the app layer plus Crashlytics-driven triage and profiling.',
      ],
    },
    {
      'role': 'Senior Software Engineer',
      'co': 'DeyChop',
      'period': 'Full-stack marketplace · 4 role-based apps + backend services',
      'points': [
        'Delivered 4 production applications (Customer, Vendor, Rider, Admin) on shared Flutter/Dart + Firebase/backend architecture.',
        'Platform migration: led the port from React Native (Expo) to Flutter across customer app and Backoffice web — preserving feature parity and data continuity.',
        'Backend-controlled transactions: idempotent wallet/payout processing, funding, withdrawals, escrow-style delivery payments, confirmation-code release.',
        'Security & authorization: RBAC, session verification and payment authorization — enforced server-side across all apps.',
      ],
    },
    {
      'role': 'Senior Software Engineer',
      'co': 'Faadaakaa',
      'period': 'Fintech / wallet product · mobile + backend',
      'points': [
        'Transaction PIN flows, wallet controls and Paystack integration.',
        'reCAPTCHA-protected sensitive operations — security-sensitive decisions backend-enforced.',
      ],
    },
    {
      'role': 'Senior Software Engineer',
      'co': 'Wiremoney / Wyrr',
      'period': 'Cross-border remittance · mobile + backend',
      'points': [
        'Encrypted transaction flows, secure token storage, payment-provider integrations, backend-controlled transaction state and compliance-aware data handling.',
        'Event-driven payments: webhook-driven status updates reconciled into consistent transaction state.',
      ],
    },
  ];

  @override
  Widget build(BuildContext context) {
    final light = SiteConfig.useLightEditorial;
    final isMobile = MediaQuery.of(context).size.width < 900;
    return Container(
      color: AppColors.bg(light),
      padding: EdgeInsets.symmetric(
          horizontal: isMobile ? 20 : 100, vertical: 90),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SectionHeader(
              index: '07',
              eyebrow: 'Experience',
              title: 'Where I have done the work.'),
          const SizedBox(height: 36),
          for (final r in _roles) _block(r, light),
        ],
      ),
    );
  }

  Widget _block(Map<String, Object> r, bool light) {
    final points = r['points'] as List<String>;
    return Container(
      margin: const EdgeInsets.only(bottom: 20),
      padding: const EdgeInsets.all(28),
      decoration: BoxDecoration(
        color: AppColors.card(light),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(
            color: light ? AppColors.lightLine : Colors.white10),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('${r['role']} · ${r['co']}',
              style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w800,
                  color: AppColors.ink(light))),
          const SizedBox(height: 4),
          Text(r['period'] as String,
              style: TextStyle(color: AppColors.muted(light))),
          const SizedBox(height: 14),
          for (final p in points)
            Padding(
                padding: const EdgeInsets.only(bottom: 6),
                child: Text('• $p',
                    style: TextStyle(
                        height: 1.55, color: AppColors.ink(light)))),
        ],
      ),
    );
  }
}
