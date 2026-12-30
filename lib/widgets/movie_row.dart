import 'package:flutter/material.dart';
import '../models/movie.dart';
import '../theme.dart';
import '../utils/responsive.dart';
import 'poster_card.dart';

class MovieRow extends StatelessWidget {
  final String title;
  final List<Movie> movies;
  final void Function(Movie) onTap;
  const MovieRow({super.key, required this.title, required this.movies, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          child: Text(title,
            style: const TextStyle(
              color: AppColors.textWhite, fontSize: 18, fontWeight: FontWeight.bold)),
        ),
        SizedBox(
          height: Responsive.rowHeight(context),
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 12),
            itemCount: movies.length,
            separatorBuilder: (_, __) => const SizedBox(width: 10),
            itemBuilder: (_, i) => PosterCard(movie: movies[i], onTap: () => onTap(movies[i])),
          ),
        ),
      ],
    );
  }
}
