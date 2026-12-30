import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../models/movie.dart';
import '../theme.dart';
import '../utils/responsive.dart';

class HeroBanner extends StatefulWidget {
  final List<Movie> items;
  final void Function(Movie) onPlay;
  const HeroBanner({super.key, required this.items, required this.onPlay});

  @override
  State<HeroBanner> createState() => _HeroBannerState();
}

class _HeroBannerState extends State<HeroBanner> {
  final _controller = PageController();
  int _current = 0;

  @override
  Widget build(BuildContext context) {
    final h = Responsive.heroHeight(context);
    return SizedBox(
      height: h,
      child: Stack(
        children: [
          PageView.builder(
            controller: _controller,
            onPageChanged: (i) => setState(() => _current = i),
            itemCount: widget.items.length,
            itemBuilder: (_, i) {
              final m = widget.items[i];
              return Stack(
                fit: StackFit.expand,
                children: [
                  CachedNetworkImage(
                    imageUrl: m.poster ?? '',
                    fit: BoxFit.cover,
                    placeholder: (_, __) => Container(color: AppColors.bgPanel2),
                    errorWidget: (_, __, ___) => Container(color: AppColors.bgPanel2),
                  ),
                  DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [Colors.transparent, AppColors.bgDark.withOpacity(0.85)],
                      ),
                    ),
                  ),
                  Positioned(
                    right: 16, bottom: 40, left: 16,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(m.title,
                          style: const TextStyle(
                            color: AppColors.textWhite, fontSize: 24, fontWeight: FontWeight.bold)),
                        const SizedBox(height: 8),
                        Focus(
                          child: OutlinedButton(
                            onPressed: () => widget.onPlay(m),
                            style: OutlinedButton.styleFrom(
                              foregroundColor: AppColors.textWhite,
                              side: const BorderSide(color: AppColors.textWhite),
                            ),
                            child: const Text('شاهد الحلقات'),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              );
            },
          ),
          Positioned(
            bottom: 12, left: 0, right: 0,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(widget.items.length, (i) {
                return Container(
                  margin: const EdgeInsets.symmetric(horizontal: 3),
                  width: i == _current ? 10 : 7,
                  height: i == _current ? 10 : 7,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: i == _current ? AppColors.textWhite : AppColors.textMuted,
                  ),
                );
              }),
            ),
          ),
        ],
      ),
    );
  }
}
