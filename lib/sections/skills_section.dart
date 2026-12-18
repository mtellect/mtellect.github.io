import 'package:flutter/material.dart';
import 'package:my_portfolio/utils/site_config.dart';
import 'package:my_portfolio/widgets/section_header.dart';

class SkillsSection extends StatelessWidget {
  const SkillsSection({super.key});

  static const _groups = [
    {
      'tab': '01 · Mobile & Architecture',
      'skills': [
        'Flutter / Dart (8+ yrs)',
        'Swift / SwiftUI / UIKit',
        'Kotlin / Java',
        'Clean Architecture · MVVM',
        'BLoC/Cubit · Riverpod · Provider',
        'Platform Channels & plugins',
        'VTO · ARCore / ARKit',
      ],
    },
    {
      'tab': '02 · Backend & Payments',
      'skills': [
        'Serverpod / shelf (Dart)',
        'Spring Boot (Java/Kotlin)',
        'PostgreSQL · schema & indexing',
        'REST / GraphQL / RPC API design',
        'Paystack / Flutterwave / Interac / Stripe',
        'OAuth 2.0 / OIDC / RBAC',
      ],
    },
    {
      'tab': '03 · Web, Delivery & AI',
      'skills': [
        'React / TypeScript',
        'GitHub Actions · Codemagic · Bitrise',
        'App Store & Play releases',
        'Crashlytics · Sentry · observability',
        'Claude Code · Cursor · Copilot',
        'Dart kernel / AOT tooling',
      ],
    },
  ];

  @override
  Widget build(BuildContext context) {
    final light = SiteConfig.useLightEditorial;
    final isMobile = MediaQuery.of(context).size.width < 900;
    return Container(
      color: AppColors.card(light),
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 20 : 100,
        vertical: 90,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SectionHeader(
            index: '06',
            eyebrow: 'What I Build With',
            title: 'The stack I reach for.',
            subtitle:
                'The tools I use most to take a product from idea to production.',
          ),
          const SizedBox(height: 36),
          isMobile
              ? Column(children: [for (final g in _groups) _panel(g, light)])
              : Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    for (final g in _groups) Expanded(child: _panel(g, light)),
                  ],
                ),
        ],
      ),
    );
  }

  Widget _panel(Map<String, Object> g, bool light) {
    final skills = g['skills'] as List<String>;
    return Container(
      margin: const EdgeInsets.all(8),
      padding: const EdgeInsets.all(28),
      decoration: BoxDecoration(
        color: AppColors.bg(light),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: light ? AppColors.lightLine : Colors.white10),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            g['tab'] as String,
            style: TextStyle(
              fontSize: 13,
              letterSpacing: 1.5,
              fontWeight: FontWeight.w800,
              color: AppColors.muted(light),
            ),
          ),
          const SizedBox(height: 16),
          Wrap(
            spacing: 10,
            runSpacing: 10,
            children: [
              for (final s in skills)
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 10,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.card(light),
                    borderRadius: BorderRadius.circular(24),
                    border: Border.all(
                      color: light ? AppColors.lightLine : Colors.white10,
                    ),
                  ),
                  child: Text(
                    s,
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: 14,
                      color: AppColors.ink(light),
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
