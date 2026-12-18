class FeaturedProject {
  final String index, title, role, desc, video, overview, challenge, solution;
  final double aspect;
  final List<String> stack, outcomes;
  final List<Map<String, String>> clips;
  final Map<String, String> links;
  const FeaturedProject({
    required this.index,
    required this.title,
    required this.role,
    required this.desc,
    required this.video,
    required this.stack,
    required this.outcomes,
    required this.links,
    required this.overview,
    required this.challenge,
    required this.solution,
    this.aspect = 9 / 14,
    this.clips = const [],
  });
}

const featuredProjects = [
  FeaturedProject(
    index: '01',
    title: 'Eyewa',
    role: 'Mobile Application Architect & Engineering Lead',
    desc:
        'Flagship eyewear retail app at 500,000+ downloads. I architected and led the Flutter app, team of up to 10 — including the Virtual Try-On experience on both iOS and Android.',
    video: 'assets/eyewa/mobile_eyewa_vto_demo.mp4',
    clips: [
      {
        'label': 'VTO overview',
        'video': 'assets/eyewa/mobile_eyewa_vto_demo.mp4',
      },
      {
        'label': 'iOS · ARKit',
        'video': 'assets/eyewa/mobile_vto_arkit_ios.mp4',
      },
      {
        'label': 'Android · ARCore',
        'video': 'assets/eyewa/mobile_vto_arcore_android.mp4',
      },
      {
        'label': 'Product page',
        'video': 'assets/eyewa/mobile_vto_pdp_demo.mp4',
      },
    ],
    stack: ['Flutter', 'ARCore', 'ARKit', 'Swift', 'Kotlin'],
    outcomes: [
      '500,000+ combined downloads',
      'Lead: team of up to 10',
      'VTO shipped on iOS + Android',
      'Clean Architecture + CI/CD',
    ],
    links: {
      'Eyewa (iOS)':
          'https://apps.apple.com/us/app/eyewa-eyewear-shopping-app/id1463605579',
      'Eyewa (Android)':
          'https://play.google.com/store/apps/details?id=com.eyewa.app',
      'Optical Club (iOS)':
          'https://apps.apple.com/sa/app/optical-club-by-eyewa/id6740026550',
      'Optical Club (Android)':
          'https://play.google.com/store/apps/details?id=com.eyewa.app.toc',
    },
    overview:
        'Eyewa is a flagship eyewear retail app with 500,000+ downloads. I architected and led the greenfield Flutter app for iOS and Android — owning architecture, standards, delivery and mentoring for a team of up to 10 — and built the Virtual Try-On experience on both platforms.',
    challenge:
        'Eyewear is hard to sell online. Fit and look decide the purchase, returns are expensive, and the inherited codebase was slowing every VTO iteration. The app needed one architecture that could scale across VTO, commerce and internal tools while staying precise across two very different AR stacks.',
    solution:
        'I defined the Clean Architecture/modular standards, BLoC/Cubit and Riverpod patterns, built the VTO modules with ARCore (Android) and ARKit (iOS), bridged native Swift and Kotlin through Platform Channels, and owned automated testing, CI/CD, Crashlytics triage and release management. I also delivered internal WMS and last-mile delivery apps on the same architecture.',
  ),
  FeaturedProject(
    index: '02',
    title: 'DeyChop',
    role: 'Engineering Lead & Senior Software Engineer, Mobile',
    desc:
        'Marketplace logistics: Customer, Vendor and Rider Flutter apps + Admin/Backoffice web on one shared Dart/Serverpod core — led the migration from React Native (Expo) without pausing delivery.',
    video: 'assets/deychop/customer_vendor_rider_flow.mp4',
    clips: [
      {
        'label': 'Full happy flow',
        'video': 'assets/deychop/customer_vendor_rider_flow.mp4',
      },
      {
        'label': 'App overview',
        'video': 'assets/deychop/mobile_general_flow.mp4',
      },
    ],
    stack: ['Flutter', 'Serverpod', 'PostgreSQL', 'Firebase', 'Paystack'],
    outcomes: [
      '4 apps, one core',
      'RN to Flutter migration',
      'Idempotent wallets',
    ],
    links: {
      'Customer (iOS)': 'https://apps.apple.com/us/app/deychop/id6754430367',
      'Customer (Android)':
          'https://play.google.com/store/apps/details?id=com.deychopuser.app',
    },
    overview:
        'DeyChop is a food marketplace with four role-based apps — Customer, Vendor, Rider and Admin — running on one shared Flutter/Dart core.',
    challenge:
        'The product had started life in React Native (Expo) with four disjoint apps, duplicated logic and fragile payments. The business could not pause delivery to fix it.',
    solution:
        'I led the migration to Flutter across the customer app and backoffice web while preserving feature parity, then built the backend-controlled transaction layer: idempotent wallets and payouts, escrow-style delivery payments, confirmation-code release and server-enforced RBAC. I own mobile engineering decisions across the shared modular Dart codebase and use an AI-augmented workflow for implementation, tests, reviews and docs.',
  ),
  FeaturedProject(
    index: '03',
    title: 'Faadaakaa',
    role: 'Engineering Lead, Mobile · Fintech',
    desc:
        'BNPL + wallet with Tx PIN flows, Paystack and reCAPTCHA — security decisions backend-enforced.',
    video: 'assets/faadaakaa/mobile_homepage_flow.mp4',
    stack: ['Flutter', 'Spring Boot', 'PostgreSQL', 'Paystack'],
    outcomes: ['Wallet hardening', 'Idempotent payouts', 'Fraud prevention'],
    links: {},
    overview:
        'Faadaakaa is a BNPL and wallet product where sensitive money flows had to be trusted before anything else.',
    challenge:
        'Money movement needed idempotency and real abuse prevention — a single double-spend or spoofed request could cost real money.',
    solution:
        'I built transactional PIN flows, Paystack integration and reCAPTCHA-protected operations, with every security decision enforced on the server. An idempotent ledger and webhook reconciliation kept transaction state consistent end to end.',
  ),
  FeaturedProject(
    index: '04',
    title: 'StyledByEsther',
    role: 'Web Build · Full-Stack',
    desc:
        'Luxury fashion commerce as a fast, responsive web storefront — the web side of the full-stack story.',
    video: 'assets/styledbyesther/web_website.mp4',
    aspect: 16 / 9,
    stack: ['React', 'TypeScript', 'Commerce', 'Responsive'],
    outcomes: [
      'Responsive storefront',
      'Premium product presentation',
      'Clean path to purchase',
    ],
    links: {},
    overview:
        'StyledByEsther is a luxury fashion commerce experience, built to make a premium brand feel as considered online as it does in person.',
    challenge:
        'Luxury is judged in the details. The storefront had to look refined, load quickly, and stay effortless to browse on any screen — without the feel of a template.',
    solution:
        'I built the responsive storefront end to end: a clean editorial layout, product presentation that lets the pieces lead, and a simple, distraction-free path from discovery to checkout.',
  ),
];
