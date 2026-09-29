import 'package:flutter/material.dart';
import 'package:my_portfolio/sections/featured_data.dart';
import 'package:my_portfolio/utils/site_config.dart';
import 'package:my_portfolio/widgets/featured_video.dart';

class FeaturedMedia extends StatefulWidget {
  final FeaturedProject project;
  final bool light;
  const FeaturedMedia({super.key, required this.project, required this.light});

  @override
  State<FeaturedMedia> createState() => _FeaturedMediaState();
}

class _FeaturedMediaState extends State<FeaturedMedia> {
  int _index = 0;

  @override
  Widget build(BuildContext context) {
    final light = widget.light;
    final p = widget.project;
    final items = p.clips.isEmpty
        ? [
            {'label': '', 'video': p.video},
          ]
        : p.clips;
    final selected = items[_index]['video']!;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Center(
            child: AspectRatio(
              aspectRatio: p.aspect,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(24),
                child: Container(
                  color: light ? AppColors.panel : AppColors.surface,
                  child: FeaturedVideo(
                    key: ValueKey(selected),
                    path: selected,
                  ),
                ),
              ),
            ),
          ),
        ),
        if (items.length > 1) ...[
          const SizedBox(height: 14),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (int i = 0; i < items.length; i++)
                _clipButton(items[i]['label']!, i == _index, light, i),
            ],
          ),
        ],
      ],
    );
  }

  Widget _clipButton(String label, bool active, bool light, int i) {
    return GestureDetector(
      onTap: () => setState(() => _index = i),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
        decoration: BoxDecoration(
          color: active
              ? (light ? AppColors.lightInk : AppColors.primary)
              : Colors.transparent,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: active
                ? (light ? AppColors.lightInk : AppColors.primary)
                : (light ? AppColors.lightLine : Colors.white10),
          ),
        ),
        child: Text(
          label,
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w600,
            color: active ? Colors.white : AppColors.ink(light),
          ),
        ),
      ),
    );
  }
}
