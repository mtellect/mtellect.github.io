import 'package:flutter/material.dart';
import 'package:my_portfolio/utils/site_config.dart';
import 'package:my_portfolio/widgets/section_header.dart';

class ExperienceSection extends StatelessWidget {
  const ExperienceSection({super.key});

  static const _roles = [
    {
      'role': 'Engineering Lead & Senior Software Engineer, Mobile',
      'co': 'DeyChop',
      'period':
          'April 2026 – Present · Marketplace logistics · Customer, Vendor & Rider apps + Admin/Backoffice web (Flutter) on shared Dart/Serverpod',
      'points': [
        'Own all mobile engineering decisions across Customer, Vendor and Rider mobile apps plus Admin/Backoffice web (Flutter) — architecture, state management, coding standards, review and release process.',
        'Deliver end to end with an AI-augmented workflow: feature architecture, backend API integration, UI, automated tests, App Store/Google Play releases, production triage and analytics-driven fixes.',
        'Led the platform migration from React Native (Expo) to Flutter across the customer app and Backoffice web — feature parity and data continuity without pausing delivery.',
        'Backend-controlled transactions: idempotent wallet/payout processing, funding, withdrawals, escrow-style delivery payments, confirmation-code release; RBAC and session verification enforced server-side.',
      ],
    },
    {
      'role': 'Mobile Application Architect & Engineering Lead',
      'co': 'Eyewa',
      'period':
          'March 2022 – March 2026 · Flagship e-commerce app · 500,000+ downloads · team of up to 10',
      'points': [
        'Architected and led the greenfield flagship Flutter app for iOS and Android — full lifecycle from architecture and technical design to App Store/Play Store release; scaled to 500,000+ combined downloads.',
        'Defined mobile architecture and engineering standards: Clean Architecture, modular layering, BLoC/Cubit and Riverpod, repository/use-case patterns and dependency injection — reused across the flagship app and internal tools.',
        'Built reusable component and plugin libraries: Swift/Java native SDK wrappers (BytePlus/Banuba VTO, camera, biometrics, analytics) via Platform Channels and PlatformViews — lifted mobile engagement by 25%.',
        'Owned quality and release: automated unit/widget/integration tests in CI/CD (GitHub Actions + Codemagic), code-review standards, Crashlytics triage, performance/memory profiling — 99%+ checkout reliability.',
        'Led and mentored up to 10 engineers: architecture reviews, design docs/ADRs, onboarding, 1:1s and career development; aligned API contracts with backend, product and design.',
        'Delivered internal WMS and last-mile delivery apps (Zebra scanner hardware, real-time inventory, live dispatch) on the shared architecture.',
      ],
    },
    {
      'role': 'Mobile Lead (Freelance Contract)',
      'co': 'Along',
      'period':
          'February 2026 – Present · P2P parcel-delivery platform · Customer & Driver apps',
      'points': [
        'Built two Flutter apps from scratch for a peer-to-peer parcel-delivery model where travellers moving between states carry parcels — a digital waybill for individuals.',
        'Customer app: create delivery requests (tags), capture pickup and drop-off details, track request/delivery status and manage deliveries end to end.',
        'Driver app: request feed, tag acceptance, active-delivery workflow, earnings and transaction history with Stripe-backed payouts; owned architecture, UI, API integration, analytics and store releases.',
      ],
    },
    {
      'role': 'Engineering Lead, Mobile (Freelance Contract)',
      'co': 'Faadaakaa',
      'period':
          'October 2025 – Present · BNPL (buy now, pay later) e-commerce platform · concurrent with Eyewa',
      'points': [
        'Owned all mobile engineering end to end — architecture, mobile UX and design engineering, backend API integration, testing, release and production support.',
        'Engineered the BNPL journey — product discovery, checkout, installment selection and repayment — as responsive, accessible Flutter UI.',
        'Integrated Paystack payments and backend APIs; built transaction PIN, wallet controls and installment-purchase flows with reCAPTCHA-protected sensitive operations; kept credit/eligibility/transaction state server-side.',
      ],
    },
    {
      'role': 'Mobile Lead (Contract)',
      'co': 'Wiremoney / Wyrr',
      'period':
          'December 2024 – June 2025 / March 2022 – April 2025 · Cross-border remittance · Australia/Canada → Nigeria',
      'points': [
        'Led every mobile decision — architecture, feature delivery, backend API integration, release management and production support.',
        'Integrated Interac and Appalo (Interac ID/Email, PayID recipient flows) with recipient validation and error handling; interfaced with backend APIs for quotes, fees, recipients and transaction state.',
        'Built secure token storage/session handling and resilient retry/fallback flows; used analytics and crash reporting to drive stability and funnel improvements.',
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
        horizontal: isMobile ? 20 : 100,
        vertical: 90,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SectionHeader(
            index: '07',
            eyebrow: 'Experience',
            title: 'Where I have done the work.',
          ),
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
        border: Border.all(color: light ? AppColors.lightLine : Colors.white10),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '${r['role']} · ${r['co']}',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w800,
              color: AppColors.ink(light),
            ),
          ),
          const SizedBox(height: 4),
          Text(
            r['period'] as String,
            style: TextStyle(color: AppColors.muted(light)),
          ),
          const SizedBox(height: 14),
          for (final p in points)
            Padding(
              padding: const EdgeInsets.only(bottom: 6),
              child: Text(
                '• $p',
                style: TextStyle(height: 1.55, color: AppColors.ink(light)),
              ),
            ),
        ],
      ),
    );
  }
}
