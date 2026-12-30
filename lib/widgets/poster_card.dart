import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../models/movie.dart';
import '../theme.dart';

class PosterCard extends StatelessWidget {
  final Movie movie;
  final VoidCallback onTap;
  const PosterCard({super.key, required this.movie, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: SizedBox(
        width: 120,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: Stack(
                children: [
                  CachedNetworkImage(
                    imageUrl: movie.poster ?? '',
                    height: 170, width: 120, fit: BoxFit.cover,
                    placeholder: (_, __) => Container(color: AppColors.bgPanel2, height: 170),
                    errorWidget: (_, __, ___) => Container(color: AppColors.bgPanel2, height: 170),
                  ),
                  if (movie.episodeBadge != null)
                    Positioned(
                      bottom: 0, left: 0, right: 0,
                      child: Container(
                        color: Colors.black54,
                        padding: const EdgeInsets.symmetric(vertical: 2, horizontal: 4),
                        child: Text(movie.episodeBadge!,
                          style: const TextStyle(color: Colors.white, fontSize: 10),
                          textAlign: TextAlign.center),
                      ),
                    ),
                ],
              ),
            ),
            const SizedBox(height: 4),
            Text(movie.title,
              maxLines: 1, overflow: TextOverflow.ellipsis,
              style: const TextStyle(color: AppColors.textWhite, fontSize: 12)),
          ],
        ),
      ),
    );
  }
}
