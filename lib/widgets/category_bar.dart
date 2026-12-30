import 'package:flutter/material.dart';
import '../models/movie.dart';
import '../theme.dart';
import '../utils/responsive.dart';

class CategoryBar extends StatelessWidget {
  final List<CategoryItem> items;
  final void Function(CategoryItem) onTap;
  const CategoryBar({super.key, required this.items, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final double itemW = Responsive.isTv(context) ? 140.0 : 95.0;
    final double itemH = Responsive.isTv(context) ? 150.0 : 110.0;

    return SizedBox(
      height: itemH + 10,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 12),
        itemCount: items.length,
        separatorBuilder: (_, __) => const SizedBox(width: 10),
        itemBuilder: (_, i) {
          final c = items[i];
          return Focus(
            child: GestureDetector(
              onTap: () => onTap(c),
              child: Container(
                width: itemW,
                decoration: BoxDecoration(
                  color: AppColors.bgPanel,
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: Colors.white12),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(_iconFor(c.icon), color: AppColors.textWhite,
                         size: Responsive.isTv(context) ? 48.0 : 34.0),
                    const SizedBox(height: 8),
                    Text(c.name,
                      style: const TextStyle(color: AppColors.textWhite, fontSize: 12)),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  IconData _iconFor(String name) {
    switch (name) {
      case 'download': return Icons.download_rounded;
      case 'series':   return Icons.local_movies_rounded;
      case 'movies':   return Icons.movie_rounded;
      case 'misc':     return Icons.extension_rounded;
      case 'ramadan':  return Icons.nightlight_round;
      default:         return Icons.category;
    }
  }
}
