import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:my_portfolio/utils/site_config.dart';
import 'package:my_portfolio/sections/hero_section.dart';
import 'package:my_portfolio/sections/about_section.dart';
import 'package:my_portfolio/sections/featured_work_section.dart';
import 'package:my_portfolio/sections/projects_section.dart';
import 'package:my_portfolio/sections/proof_section.dart';
import 'package:my_portfolio/sections/principles_section.dart';
import 'package:my_portfolio/sections/skills_section.dart';
import 'package:my_portfolio/sections/experience_section.dart';
import 'package:my_portfolio/sections/services_section.dart';
import 'package:my_portfolio/sections/testimonials_section.dart';
import 'package:my_portfolio/sections/outside_section.dart';
import 'package:my_portfolio/sections/contact_section.dart';
import 'package:my_portfolio/widgets/navbar.dart';

void main() {
  runApp(const MyPortfolio());
}

class MyPortfolio extends StatelessWidget {
  const MyPortfolio({super.key});

  @override
  Widget build(BuildContext context) {
    final light = SiteConfig.useLightEditorial;
    final base = light ? Brightness.light : Brightness.dark;
    return MaterialApp(
      title: 'Maugost Okore | Mobile Application Architect & Engineering Lead',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: base,
        scaffoldBackgroundColor: AppColors.bg(light),
        textTheme:
            GoogleFonts.interTextTheme(
              ThemeData(brightness: base).textTheme,
            ).apply(
              bodyColor: AppColors.ink(light),
              displayColor: AppColors.ink(light),
            ),
        colorScheme: ColorScheme.fromSeed(
          seedColor: AppColors.lightInk,
          brightness: base,
          surface: AppColors.card(light),
        ),
        // Keep all default text/buttons black in light mode.
        textButtonTheme: TextButtonThemeData(
          style: TextButton.styleFrom(foregroundColor: AppColors.ink(light)),
        ),
        outlinedButtonTheme: OutlinedButtonThemeData(
          style: OutlinedButton.styleFrom(
            foregroundColor: AppColors.ink(light),
          ),
        ),
        useMaterial3: true,
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final GlobalKey _heroKey = GlobalKey();
  final GlobalKey _storyKey = GlobalKey();
  final GlobalKey _workKey = GlobalKey();
  final GlobalKey _proofKey = GlobalKey();
  final GlobalKey _servicesKey = GlobalKey();
  final GlobalKey _testimonialsKey = GlobalKey();
  final GlobalKey _contactKey = GlobalKey();

  void _scrollToSection(GlobalKey key) {
    Scrollable.ensureVisible(
      key.currentContext!,
      duration: const Duration(milliseconds: 800),
      curve: Curves.easeInOutQuart,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          SingleChildScrollView(
            child: Column(
              children: [
                HeroSection(key: _heroKey),
                AboutSection(key: _storyKey),
                FeaturedWorkSection(key: _workKey),
                const ProjectsSection(),
                ProofSection(key: _proofKey),
                const PrinciplesSection(),
                const SkillsSection(),
                const ExperienceSection(),
                ServicesSection(key: _servicesKey),
                TestimonialsSection(key: _testimonialsKey),
                const OutsideSection(),
                ContactSection(key: _contactKey),
                const Footer(),
              ],
            ),
          ),
          Navbar(
            onNavTap: (index) {
              switch (index) {
                case 0:
                  _scrollToSection(_heroKey);
                  break;
                case 1:
                  _scrollToSection(_storyKey);
                  break;
                case 2:
                  _scrollToSection(_workKey);
                  break;
                case 3:
                  _scrollToSection(_proofKey);
                  break;
                case 4:
                  _scrollToSection(_servicesKey);
                  break;
                case 5:
                  _scrollToSection(_testimonialsKey);
                  break;
                case 6:
                  _scrollToSection(_contactKey);
                  break;
              }
            },
          ),
        ],
      ),
    );
  }
}

class Footer extends StatelessWidget {
  const Footer({super.key});

  @override
  Widget build(BuildContext context) {
    final light = SiteConfig.useLightEditorial;
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 40, horizontal: 24),
      child: Column(
        children: [
          Divider(
            color: light ? AppColors.lightLine : AppColors.surface,
            height: 1,
          ),
          const SizedBox(height: 24),
          Text(
            "© ${DateTime.now().year} Maugost Okore · ${SiteConfig.role} · Built with Flutter Web",
            textAlign: TextAlign.center,
            style: TextStyle(color: AppColors.muted(light), fontSize: 14),
          ),
        ],
      ),
    );
  }
}
