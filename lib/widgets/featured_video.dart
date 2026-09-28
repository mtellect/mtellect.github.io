import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';

class FeaturedVideo extends StatefulWidget {
  final String path;
  const FeaturedVideo({super.key, required this.path});
  @override
  State<FeaturedVideo> createState() => FeaturedVideoState();
}

class FeaturedVideoState extends State<FeaturedVideo> {
  late VideoPlayerController c;
  bool ok = false;
  @override
  void initState() {
    super.initState();
    c = VideoPlayerController.asset(widget.path)
      ..initialize().then((_) {
        if (mounted) {
          setState(() {
            ok = true;
            c.setLooping(true);
            c.setVolume(0);
            c.play();
          });
        }
      });
  }

  @override
  void dispose() {
    c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (!ok) {
      return const Center(
          child: Icon(Icons.play_circle_outline,
              size: 48, color: Colors.white24));
    }
    return FittedBox(
      fit: BoxFit.contain,
      child: SizedBox(
          width: c.value.size.width,
          height: c.value.size.height,
          child: VideoPlayer(c)),
    );
  }
}
