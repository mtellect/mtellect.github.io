import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:my_portfolio/sections/featured_data.dart';
import 'package:my_portfolio/utils/site_config.dart';

void openCaseDialog(BuildContext ctx, FeaturedProject p) {
  final light = SiteConfig.useLightEditorial;
  showDialog(
    context: ctx,
    builder: (_) => Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 640),
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(28),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('${p.index} · ${p.title}',
                  style: const TextStyle(
                      fontSize: 24, fontWeight: FontWeight.w800)),
              Text(p.role, style: TextStyle(color: AppColors.muted(light))),
              const SizedBox(height: 16),
              const Text('Problem',
                  style: TextStyle(fontWeight: FontWeight.w800)),
              Text(p.problem),
              const SizedBox(height: 12),
              const Text('What I did',
                  style: TextStyle(fontWeight: FontWeight.w800)),
              Text(p.solution),
              const SizedBox(height: 12),
              const Text('Outcomes',
                  style: TextStyle(fontWeight: FontWeight.w800)),
              for (final o in p.outcomes) Text('• $o'),
              const SizedBox(height: 16),
              Wrap(spacing: 8, runSpacing: 8, children: [
                for (final e in p.links.entries)
                  OutlinedButton(
                      onPressed: () => launchUrl(Uri.parse(e.value),
                          mode: LaunchMode.externalApplication),
                      style: OutlinedButton.styleFrom(
                          foregroundColor: AppColors.ink(light)),
                      child: Text(e.key)),
              ]),
              Align(
                  alignment: Alignment.centerRight,
                  child: TextButton(
                      onPressed: () => Navigator.pop(ctx),
                      style: TextButton.styleFrom(
                          foregroundColor: AppColors.ink(light)),
                      child: const Text('Close'))),
            ],
          ),
        ),
      ),
    ),
  );
}
