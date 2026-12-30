import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../models/movie.dart';
import '../theme.dart';
import '../utils/responsive.dart';

class PosterCard extends StatefulWidget {
  final Movie movie;
  final VoidCallback onTap;
  const PosterCard({super.key, required this.movie, required this.onTap});

  @override
  State<PosterCard> createState() => _PosterCardState();
}

class _PosterCardState extends State<PosterCard> {
  bool _focused = false;

  @override
  Widget build(BuildContext context) {
    final w = Responsive.posterWidth(context);
    final h = Responsive.posterHeight(context);

    return Focus(
      onFocusChange: (f) => setState(() => _focused = f),
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          curve: Curves.easeOut,
          width: w,
          transform: _focused
              ? (Matrix4.identity()..scale(1.08))
              : Matrix4.identity(),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            boxShadow: _focused
                ? [BoxShadow(color: AppColors.focusGlow, blurRadius: 20, spreadRadius: 1)]
                : [],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: Stack(
                  children: [
                    CachedNetworkImage(
                      imageUrl: widget.movie.poster ?? '',
                      height: h, width: w, fit: BoxFit.cover,
                      placeholder: (_, __) => Container(color: AppColors.bgPanel2, height: h),
                      errorWidget: (_, __, ___) => Container(color: AppColors.bgPanel2, height: h),
                    ),
                    if (widget.movie.episodeBadge != null)
                      Positioned(
                        bottom: 0, left: 0, right: 0,
                        child: Container(
                          color: Colors.black54,
                          padding: const EdgeInsets.symmetric(vertical: 2, horizontal: 4),
                          child: Text(widget.movie.episodeBadge!,
                            style: const TextStyle(color: Colors.white, fontSize: 10),
                            textAlign: TextAlign.center),
                        ),
                      ),
                  ],
                ),
              ),
              const SizedBox(height: 4),
              Text(widget.movie.title,
                maxLines: 1, overflow: TextOverflow.ellipsis,
                style: const TextStyle(color: AppColors.textWhite, fontSize: 12)),
            ],
          ),
        ),
      ),
    );
  }
}
