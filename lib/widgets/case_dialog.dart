import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:my_portfolio/sections/featured_data.dart';
import 'package:my_portfolio/utils/site_config.dart';

void openCaseDialog(BuildContext ctx, FeaturedProject p) {
  final light = SiteConfig.useLightEditorial;
  final isMobile = MediaQuery.of(ctx).size.width < 640;
  final size = MediaQuery.of(ctx).size;

  showDialog(
    context: ctx,
    barrierColor: Colors.black.withValues(alpha: 0.6),
    builder: (_) => Dialog(
      backgroundColor: Colors.transparent,
      elevation: 0,
      insetPadding: EdgeInsets.symmetric(
          horizontal: isMobile ? 14 : 40, vertical: 24),
      child: ConstrainedBox(
        constraints: BoxConstraints(
            maxWidth: 720, maxHeight: size.height * 0.9),
        child: Container(
          decoration: BoxDecoration(
            color: AppColors.card(light),
            borderRadius: BorderRadius.circular(24),
            border: Border.all(
                color: light ? AppColors.lightLine : Colors.white10),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              _header(ctx, p, isMobile, light),
              Divider(
                  height: 1,
                  color: light ? AppColors.lightLine : Colors.white10),
              Flexible(
                child: SingleChildScrollView(
                  padding: EdgeInsets.fromLTRB(
                      isMobile ? 20 : 32, 26, isMobile ? 20 : 32, 8),
                  child: _body(p, light),
                ),
              ),
              _footer(ctx, p, isMobile, light),
            ],
          ),
        ),
      ),
    ),
  );
}

Widget _header(BuildContext ctx, FeaturedProject p, bool isMobile, bool light) {
  return Padding(
    padding: EdgeInsets.fromLTRB(isMobile ? 20 : 32, 22, 12, 20),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('CASE STUDY · ${p.index}',
                  style: TextStyle(
                      fontSize: 12,
                      letterSpacing: 2,
                      fontWeight: FontWeight.w800,
                      color: AppColors.muted(light))),
              const SizedBox(height: 8),
              Text(p.title,
                  style: GoogleFonts.fraunces(
                      fontSize: isMobile ? 28 : 34,
                      fontWeight: FontWeight.w600,
                      height: 1.1,
                      color: AppColors.ink(light))),
              const SizedBox(height: 6),
              Text(p.role,
                  style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: AppColors.muted(light))),
            ],
          ),
        ),
        IconButton(
          onPressed: () => Navigator.pop(ctx),
          icon: const Icon(Icons.close, size: 20),
          color: AppColors.ink(light),
          tooltip: 'Close',
        ),
      ],
    ),
  );
}

Widget _body(FeaturedProject p, bool light) {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      _section('Overview', p.overview, light),
      _section('Challenge', p.challenge, light),
      _section('What I did', p.solution, light),
      const SizedBox(height: 6),
      _label('Outcomes', light),
      const SizedBox(height: 12),
      for (final o in p.outcomes) _outcome(o, light),
      const SizedBox(height: 22),
      _label('Stack', light),
      const SizedBox(height: 12),
      Wrap(
        spacing: 8,
        runSpacing: 8,
        children: [for (final s in p.stack) _chip(s, light)],
      ),
      if (p.links.isNotEmpty) ...[
        const SizedBox(height: 24),
        _label('Available on', light),
        const SizedBox(height: 12),
        Wrap(
          spacing: 10,
          runSpacing: 10,
          children: [
            for (final e in p.links.entries) _link(e.key, e.value, light),
          ],
        ),
      ],
    ],
  );
}

Widget _footer(BuildContext ctx, FeaturedProject p, bool isMobile, bool light) {
  return Container(
    padding: EdgeInsets.fromLTRB(
        isMobile ? 20 : 32, 16, isMobile ? 20 : 32, 20),
    decoration: BoxDecoration(
      border: Border(
        top: BorderSide(
            color: light ? AppColors.lightLine : Colors.white10),
      ),
    ),
    child: Row(
      children: [
        Expanded(
          child: Text('Want a build like this?',
              style: TextStyle(
                  fontWeight: FontWeight.w600,
                  color: AppColors.muted(light))),
        ),
        ElevatedButton(
          onPressed: () => launchUrl(Uri.parse(SiteConfig.calendlyUrl),
              mode: LaunchMode.externalApplication),
          style: ElevatedButton.styleFrom(
            backgroundColor: light ? AppColors.lightInk : AppColors.primary,
            foregroundColor: Colors.white,
            padding:
                const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
            shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12)),
          ),
          child: const Text('Book a call'),
        ),
      ],
    ),
  );
}

Widget _section(String label, String text, bool light) {
  return Padding(
    padding: const EdgeInsets.only(bottom: 22),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _label(label, light),
        const SizedBox(height: 10),
        Text(text,
            style: TextStyle(
                fontSize: 16, height: 1.7, color: AppColors.ink(light))),
      ],
    ),
  );
}

Widget _label(String text, bool light) => Row(
      children: [
        Container(
          width: 18,
          height: 3,
          decoration: BoxDecoration(
            color: light ? AppColors.lightInk : AppColors.primary,
            borderRadius: BorderRadius.circular(2),
          ),
        ),
        const SizedBox(width: 8),
        Text(text.toUpperCase(),
            style: TextStyle(
                fontSize: 12,
                letterSpacing: 1.6,
                fontWeight: FontWeight.w800,
                color: AppColors.muted(light))),
      ],
    );

Widget _outcome(String text, bool light) => Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            margin: const EdgeInsets.only(top: 2),
            width: 20,
            height: 20,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: light ? AppColors.lightInk : AppColors.primary,
            ),
            child: const Icon(Icons.check, size: 13, color: Colors.white),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(text,
                style: TextStyle(
                    fontSize: 15,
                    height: 1.5,
                    fontWeight: FontWeight.w600,
                    color: AppColors.ink(light))),
          ),
        ],
      ),
    );

Widget _chip(String text, bool light) => Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      decoration: BoxDecoration(
        color: light ? AppColors.lightChip : AppColors.surface,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
            color: light ? AppColors.lightLine : Colors.white10),
      ),
      child: Text(text,
          style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: AppColors.ink(light))),
    );

Widget _link(String label, String url, bool light) => OutlinedButton.icon(
      onPressed: () =>
          launchUrl(Uri.parse(url), mode: LaunchMode.externalApplication),
      icon: FaIcon(_linkIcon(label), size: 15),
      label: Text(label),
      style: OutlinedButton.styleFrom(
        foregroundColor: AppColors.ink(light),
        side: BorderSide(color: light ? AppColors.lightLine : Colors.white10),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        shape:
            RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );

FaIconData _linkIcon(String label) {
  final k = label.toLowerCase();
  if (k.contains('ios') || k.contains('apple')) return FontAwesomeIcons.apple;
  if (k.contains('android') || k.contains('play')) {
    return FontAwesomeIcons.googlePlay;
  }
  return FontAwesomeIcons.arrowUpRightFromSquare;
}
