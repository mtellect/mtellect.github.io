import 'package:flutter/material.dart';

// ── Single source of truth: flip `useLightEditorial` to false to go back dark. ──
class SiteConfig {
  static const bool useLightEditorial = true;

  static const String cvUrl = 'https://mtellect.github.io/resume.pdf';
  static const String calendlyUrl = 'https://calendly.com/ammaugost';
  static const String whatsappUrl = 'https://wa.me/2348143733836';
  static const String email = 'ammaugost@gmail.com';
  static const String githubUrl = 'https://github.com/mtellect';
  static const String linkedinUrl = 'https://www.linkedin.com/in/maugost-okore';
  static const String dartSdkProtectorUrl =
      'https://github.com/mtellect/dart_sdk_protector';
  static const String availabilityLine =
      'Nigeria (UTC+1) · Remote-first · US/EU overlap-friendly · Open to full-time & contract roles';

  static const List<String> trustedBy = [
    'Eyewa',
    'DeyChop',
    'Faadaakaa',
    'Wiremoney',
    'Along',
  ];

  // ── Story: who I am, in my own words. Edit here, the whole site follows. ──
  static const String role = 'Mobile Application Architect & Engineering Lead';
  static const String heroHeadline =
      'I architect mobile products — then ship them end to end.';
  static const String heroSub =
      'Mobile Application Architect and Engineering Lead with 12+ years in '
      'software and 8+ years in Flutter/Dart, built on production Swift/Kotlin '
      'depth. I have led teams of 10 and shipped flagship apps to 500,000+ '
      'people — owning architecture, native integrations, payments, '
      'AI-accelerated delivery and the full-stack systems behind them.';

  // The origin arc: Arduino -> Android/IoT -> Flutter -> full-stack Dart.
  static const List<String> originStory = [
    'I did not come into software through a classroom. I started with C++ on an '
        'Arduino — wiring sensors, fighting microcontrollers, and learning early '
        'that if you do not understand the machine underneath, you are only '
        'guessing. That embedded curiosity pulled me into Android, where I could '
        'put the things I built into people’s hands as IoT products.',
    'Android became home for a while. Then the market made a simple promise: '
        'iOS paid more, and Flutter let me serve both platforms from one '
        'codebase. I followed the work, and I have been shipping Flutter and '
        'native apps ever since.',
    'The stack grew around me as the work demanded it — Parse SDK and MongoDB in '
        'the early days, Firebase for realtime and auth, and now Serverpod and '
        'shelf for full-stack Dart. Today I work across the whole product: the '
        'app people tap, the backend that guards the money, and the web console '
        'that runs it all.',
  ];

  // Proof beyond the code — the receipts.
  static const List<Map<String, String>> proof = [
    {
      'icon': 'degree',
      'title': 'B.Sc Electrical & Electronics Engineering',
      'desc':
          'A circuits-and-systems foundation that still shapes how I debug software today.',
    },
    {
      'icon': 'scale',
      'title': '500,000+ downloads',
      'desc': 'Flagship consumer app live on the App Store and Google Play.',
    },
    {
      'icon': 'team',
      'title': 'Teams of up to 10',
      'desc':
          'Led and mentored mobile engineers — owning architecture, reviews and delivery.',
    },
    {
      'icon': 'clock',
      'title': '12+ years shipping',
      'desc':
          'Production products end to end, from first sketch to release train.',
    },
    {
      'icon': 'payment',
      'title': '3+ payment processors',
      'desc':
          'Paystack, Flutterwave and Interac wired into fintech-grade money flows.',
    },
    {
      'icon': 'ai',
      'title': 'AI-accelerated delivery',
      'desc':
          'Claude Code, Cursor and Copilot across implementation, tests, review and docs — AI compresses coding time while architecture, security and release quality stay senior-owned.',
    },
  ];

  // How I work — the rules I bring to every product.
  static const List<Map<String, String>> principles = [
    {
      'n': '01',
      'title': 'Understand the machine first.',
      'desc':
          'Embedded roots taught me this. I do not ship code I cannot explain down to the layers that matter.',
    },
    {
      'n': '02',
      'title': 'Security lives on the server.',
      'desc':
          'Wallets, payouts and permissions are decided backend-side. The client is never the source of truth.',
    },
    {
      'n': '03',
      'title': 'Design for failure, not the happy path.',
      'desc':
          'Idempotent transactions, retries and webhook reconciliation — so money and data survive the real world.',
    },
    {
      'n': '04',
      'title': 'Build for the next engineer.',
      'desc':
          'Modular layers, clear names, honest comments. Code should be easy to hand over, not just easy to write.',
    },
    {
      'n': '05',
      'title': 'Own it end to end.',
      'desc':
          'From schema to screen to release. One engineer across the whole surface beats a handoff every time.',
    },
  ];

  static const String outsideIntro =
      'Give me a sharp crime thriller, a big action franchise, or a documentary '
      'about how something actually works, and I am happy. I chase the same '
      'thing in films that I chase in engineering: a real story, told properly, '
      'where the details hold up. If the plot is good, I am probably watching.';
  static const List<String> outsideTags = [
    'Crime & thriller',
    'Action',
    'Documentaries',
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
      'title': 'AI-Accelerated Product Build',
      'desc':
          'From working MVP to App Store/Play launch — backend, payments, auth, push and release handled. The Eyewa/DeyChop playbook, compressed with AI and senior ownership.',
      'price': 'From \$6k',
      'duration': 'First build 2–4 weeks · Launch 6–10 weeks',
      'features': [
        'Usable core in 2–4 weeks',
        'Launch-ready iOS + Android from one Flutter core',
        'Auth, backend APIs, payments, push & deep links',
        'App Store & Play Store review and release train',
        '30-day post-launch stabilization',
        'Clean architecture, docs and handover',
      ],
      'cta': 'Discuss Your Project',
      'featured': true,
    },
    {
      'index': '02',
      'icon': 'shield',
      'tag': 'Fintech Specialty',
      'title': 'Payments & Wallet Hardening Sprint',
      'desc':
          'Make money movement safe and auditable: idempotent ledgers, payouts, reconciliation and abuse controls. Built from Faadaakaa, Wiremoney and DeyChop production work.',
      'price': 'From \$3k',
      'duration': '2–4 Weeks',
      'features': [
        'Idempotent wallet, payout & escrow ledger',
        'Paystack, Flutterwave & Interac wiring',
        'Tx PIN + reCAPTCHA + token checks',
        'RBAC enforced server-side',
        'Webhook reconciliation, audit trail & risk review',
      ],
      'cta': 'Harden My App',
      'featured': false,
    },
    {
      'index': '03',
      'icon': 'users',
      'tag': 'Teams & Migration',
      'title': 'Fractional Lead, Rescue & Migration',
      'desc':
          'Senior engineering capacity that leads, unblocks and ships — including RN-to-Flutter migrations and tangled-codebase rescues without pausing delivery.',
      'price': 'From \$3k / Month',
      'duration': '2–3 days/week · Contract',
      'features': [
        'Fractional tech lead for teams up to 10',
        'RN (Expo) to Flutter migrations',
        'Tangled-codebase rescue & refactor',
        'CI/CD, Crashlytics & release health',
        'Reviews, mentoring & AI-native workflow',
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
      'role': 'Eyewa · Mobile Team Lead',
    },
    {
      'quote':
          'He has taken on increasingly complex projects, from 3D rendering to virtual reality SDKs, all while staying calm and focused. He truly understands what he is building, not just how to code it, and he consistently delivers solid work on time.',
      'name': 'Aleksandr Popov',
      'role': 'Eyewa · Mobile Lead',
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
  static const Color lightChip = Color(0xFFF1EEE8);
  static const Color lightAccent = Color(0xFF0EA5E9);
  static const Color panel = Color(0xFF111111);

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
