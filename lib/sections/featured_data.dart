class FeaturedProject {
  final String index, title, role, desc, video, problem, solution;
  final List<String> stack, outcomes;
  final Map<String, String> links;
  const FeaturedProject({required this.index, required this.title, required this.role, required this.desc, required this.video, required this.stack, required this.outcomes, required this.links, required this.problem, required this.solution});
}

const featuredProjects = [
  FeaturedProject(
    index: '01', title: 'Eyewa', role: 'App Team · Senior Engineer (VTO)',
    desc: 'Flagship eyewear retail app at 500,000+ downloads — I was on the app team building the Virtual Try-On (VTO) experience: try on eyewear digitally with high precision on both ARCore (Android) and ARKit (iOS), plus custom rendering and performance work.',
    video: 'assets/eyewa/mobile_vto_pdp_demo.mp4',
    stack: ['Flutter', 'ARCore', 'ARKit', 'Swift', 'Kotlin'],
    outcomes: ['VTO shipped on iOS + Android', '500k+ downloads', 'Stability + performance uplift'],
    links: {'Eyewa (iOS)': 'https://apps.apple.com/us/app/eyewa-eyewear-shopping-app/id1463605579', 'Eyewa (Android)': 'https://play.google.com/store/apps/details?id=com.eyewa.app', 'Optical Club (iOS)': 'https://apps.apple.com/sa/app/optical-club-by-eyewa/id6740026550', 'Optical Club (Android)': 'https://play.google.com/store/apps/details?id=com.eyewa.app.toc'},
    problem: 'Eyewear is hard to sell online — fit and look matter, returns are expensive, and the inherited app codebase was slowing VTO iteration.',
    solution: 'Built VTO with ARCore/ARKit and custom rendering for precise, real-time try-on; native Swift/Kotlin bridges via Platform Channels; modular refactor of the app layer; Crashlytics-driven stability and CI/CD release trains.',
  ),
  FeaturedProject(
    index: '02', title: 'DeyChop', role: 'Senior Engineer · Full-Stack',
    desc: 'Food marketplace: Customer, Vendor, Rider + Admin on one shared Flutter/Dart core — migrated from React Native (Expo) without pausing delivery.',
    video: 'assets/deychop/mobile_general_flow.mp4',
    stack: ['Flutter', 'Serverpod', 'PostgreSQL', 'Firebase', 'Paystack'],
    outcomes: ['4 apps, one core', 'RN to Flutter migration', 'Idempotent wallets'],
    links: {'Customer (iOS)': 'https://apps.apple.com/us/app/deychop/id6754430367', 'Customer (Android)': 'https://play.google.com/store/apps/details?id=com.deychopuser.app'},
    problem: 'Four disjoint apps, duplicated logic, fragile payments.',
    solution: 'Unified cart, KYC onboarding, wallet escrow with confirmation codes, RBAC server-side, realtime dispatch.',
  ),
  FeaturedProject(
    index: '03', title: 'Faadaakaa', role: 'Senior Engineer · Fintech',
    desc: 'BNPL + wallet with Tx PIN flows, Paystack and reCAPTCHA — security decisions backend-enforced.',
    video: 'assets/faadaakaa/mobile_homepage_flow.mp4',
    stack: ['Flutter', 'Spring Boot', 'PostgreSQL', 'Paystack'],
    outcomes: ['Wallet hardening', 'Idempotent payouts', 'Fraud prevention'],
    links: {},
    problem: 'Money flows needed idempotency and abuse prevention.',
    solution: 'Idempotent ledger, server-side auth, PIN + token verification, webhook reconciliation.',
  ),
];
