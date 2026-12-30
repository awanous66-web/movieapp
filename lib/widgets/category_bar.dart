import 'package:flutter/material.dart';
import '../models/movie.dart';
import '../theme.dart';

class CategoryBar extends StatelessWidget {
  final List<CategoryItem> items;
  final void Function(CategoryItem) onTap;
  const CategoryBar({super.key, required this.items, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 110,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 12),
        itemCount: items.length,
        separatorBuilder: (_, __) => const SizedBox(width: 10),
        itemBuilder: (_, i) {
          final c = items[i];
          return GestureDetector(
            onTap: () => onTap(c),
            child: Container(
              width: 95,
              decoration: BoxDecoration(
                color: AppColors.bgPanel,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: Colors.white12),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(_iconFor(c.icon), color: AppColors.textWhite, size: 34),
                  const SizedBox(height: 8),
                  Text(c.name,
                    style: const TextStyle(color: AppColors.textWhite, fontSize: 12)),
                ],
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
