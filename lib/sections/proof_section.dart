import 'package:flutter/material.dart';
import 'package:my_portfolio/utils/site_config.dart';
import 'package:my_portfolio/widgets/section_header.dart';

class ProofSection extends StatelessWidget {
  const ProofSection({super.key});

  static const _icons = <String, IconData>{
    'degree': Icons.school_outlined,
    'scale': Icons.trending_up,
    'team': Icons.groups_outlined,
    'clock': Icons.schedule,
    'payment': Icons.account_balance_wallet_outlined,
    'ai': Icons.auto_awesome_outlined,
  };

  @override
  Widget build(BuildContext context) {
    final light = SiteConfig.useLightEditorial;
    final isMobile = MediaQuery.of(context).size.width < 900;
    return Container(
      width: double.infinity,
      color: AppColors.bg(light),
      padding: EdgeInsets.symmetric(
          horizontal: isMobile ? 20 : 100, vertical: 100),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SectionHeader(
            index: '04',
            eyebrow: 'Proof Beyond The Code',
            title: 'A few things I am proud of, on and off the screen.',
          ),
          const SizedBox(height: 40),
          LayoutBuilder(builder: (ctx, c) {
            final columns = isMobile ? 1 : 3;
            final w = (c.maxWidth - (columns - 1) * 20) / columns;
            return Wrap(
              spacing: 20,
              runSpacing: 20,
              children: [
                for (final item in SiteConfig.proof)
                  _card(item, w, light),
              ],
            );
          }),
        ],
      ),
    );
  }

  Widget _card(Map<String, String> item, double w, bool light) {
    return Container(
      width: w,
      padding: const EdgeInsets.all(26),
      decoration: BoxDecoration(
        color: AppColors.card(light),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
            color: light ? AppColors.lightLine : Colors.white10),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 48,
            height: 48,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: light ? AppColors.lightInk : AppColors.surface,
              borderRadius: BorderRadius.circular(14),
            ),
            child: Icon(
              _icons[item['icon']] ?? Icons.check_circle_outline,
              size: 24,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 18),
          Text(item['title']!,
              style: TextStyle(
                  fontSize: 19,
                  fontWeight: FontWeight.w800,
                  color: AppColors.ink(light))),
          const SizedBox(height: 8),
          Text(item['desc']!,
              style: TextStyle(
                  fontSize: 15, height: 1.55, color: AppColors.muted(light))),
        ],
      ),
    );
  }
}
