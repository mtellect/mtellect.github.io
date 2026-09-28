import 'package:flutter/material.dart';

// ── Single source of truth: flip `useLightEditorial` to false to go back dark. ──
class SiteConfig {
  static const bool useLightEditorial = true;

  static const String cvAssetPath =
      'assets/Maugost_Okore_CV.pdf'; // generic FullStack CV (copied in)
  static const String calendlyUrl = 'https://calendly.com/ammaugost';
  static const String whatsappUrl = 'https://wa.me/2348143733836';
  static const String email = 'ammaugost@gmail.com';
  static const String githubUrl = 'https://github.com/mtellect';

  static const List<String> trustedBy = [
    'Eyewa',
    'DeyChop',
    'Faadaakaa',
    'Wiremoney',
    'Along',
  ];

  // Editable services — change here, UI updates everywhere.
  // Reviewed against CV: Eyewa (500k+, team of 10, modular refactor, VTO),
  // DeyChop (4 apps, RN->Flutter migration, idempotent wallets), Faadaakaa
  // (Paystack, PIN, reCAPTCHA), Wiremoney (webhooks, encrypted flows).
  static const List<Map<String, dynamic>> services = [
    {
      'index': '01',
      'icon': 'rocket',
      'tag': 'Most Requested',
      'title': 'Flagship Mobile Build',
      'desc':
          'A production-grade mobile product built properly — from architecture to App Store launch. The Eyewa/DeyChop playbook.',
      'price': '\$3k - \$6k',
      'duration': '3 - 6 Months',
      'features': [
        'MVPs, major features or full rebuilds',
        'iOS + Android from one Flutter core',
        'Modular architecture (repo/use-case layers)',
        'Auth, APIs, payments, push & deep links',
        'App Store & Play Store release train',
        '30 days post-launch support',
      ],
      'cta': 'Discuss Your Project',
      'featured': true,
    },
    {
      'index': '02',
      'icon': 'shield',
      'tag': 'Fintech Specialty',
      'title': 'Wallet & Payments Hardening',
      'desc':
          'Make money-moving flows idempotent, auditable and abuse-proof. The Faadaakaa/Wiremoney/DeyChop specialty.',
      'price': '\$1.5k - \$3k',
      'duration': '2 - 6 Weeks',
      'features': [
        'Idempotent wallet / payout / escrow ledger',
        'Paystack, Flutterwave, Interac wiring',
        'Tx PIN + reCAPTCHA + token checks',
        'RBAC enforced server-side',
        'Webhook reconciliation & audit trail',
      ],
      'cta': 'Harden My App',
      'featured': false,
    },
    {
      'index': '03',
      'icon': 'users',
      'tag': 'Teams & Migration',
      'title': 'Lead, Rescue & Migrate',
      'desc':
          'Senior capacity that leads, unblocks and ships — including RN-to-Flutter migrations without pausing delivery.',
      'price': 'From \$1k / Month',
      'duration': 'Contract Based',
      'features': [
        'Tech-lead embed (teams up to 10)',
        'RN (Expo) to Flutter migrations',
        'Tangled-codebase rescue & refactor',
        'CI/CD, Crashlytics, release health',
        'Reviews, mentoring, AI-native workflow',
      ],
      'cta': 'Work With Me',
      'featured': false,
    },
  ];

  // Real LinkedIn testimonials (Eyewa colleagues).
  static const List<Map<String, String>> testimonials = [
    {
      'quote':
          'I had the pleasure of working alongside Maugost Okore at Eyewa, and I can confidently say he is a standout professional. He brings solutions, not just problems. He is reliable, easy to work with, and someone the team could always count on.',
      'name': 'Muhammad Mujtaba',
      'role': 'Eyewa . Mobile Team Lead',
    },
    {
      'quote':
          'He has taken on increasingly complex projects, from 3D rendering to virtual reality SDKs, all while staying calm and focused. He truly understands what he is building, not just how to code it, and he consistently delivers solid work on time.',
      'name': 'Aleksandr Popov',
      'role': 'Eyewa . Mobile Lead',
    },
    {
      'quote':
          'Maugost has a deep understanding of mobile development and is highly skilled in building scalable, user-friendly applications. His ability to quickly grasp complex requirements and translate them into efficient implementations is truly impressive.',
      'name': 'Deepak Yadav',
      'role': 'Eyewa · Senior Mobile Application Developer',
    },
    {
      'quote':
          'He played an important role in improving app stability and delivering high-impact features like Virtual Try-On, always balancing performance with a great user experience. A dependable team player and a great collaborator.',
      'name': 'Faizan Manga',
      'role': 'Eyewa · Senior Product Manager',
    },

    {
      'quote':
          'I cannot recommend Maugost highly enough. As a Flutter developer, they delivered seamless, high-performance apps and demonstrated an expert-level understanding of the Flutter widget lifecycle. If you have the chance to hire Maugost Okore, take it, they raise the bar for both code and character.',
      'name': 'Muneeb Ahmed',
      'role': 'Eyewa',
    },
  ];
}

// Light editorial (ref-inspired) + legacy dark tokens.
class AppColors {
  // Light editorial
  static const Color lightBg = Color(0xFFFAF9F6);
  static const Color lightSurface = Color(0xFFFFFFFF);
  static const Color lightInk = Color(0xFF0A0A0A);
  static const Color lightMuted = Color(0xFF6B7280);
  static const Color lightLine = Color(0xFFE8E4DC);
  static const Color lightAccent = Color(0xFF0EA5E9);

  // Legacy dark (keep for toggle)
  static const Color background = Color(0xFF0F172A);
  static const Color surface = Color(0xFF1E293B);
  static const Color primary = Color(0xFF38BDF8);
  static const Color secondary = Color(0xFF818CF8);
  static const Color accent = Color(0xFFF472B6);
  static const Color textPrimary = Color(0xFFF8FAFC);
  static const Color textSecondary = Color(0xFF94A3B8);

  static const LinearGradient primaryGradient = LinearGradient(
    colors: [primary, secondary],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  // Resolved helpers
  static Color bg(bool light) => light ? lightBg : background;
  static Color card(bool light) => light ? lightSurface : surface;
  static Color ink(bool light) => light ? lightInk : textPrimary;
  static Color muted(bool light) => light ? lightMuted : textSecondary;
}
