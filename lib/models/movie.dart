class Movie {
  final String title;
  final String? poster;
  final int? year;
  final double? rating;
  final String? episodeBadge;
  final String? streamUrl;

  Movie({
    required this.title,
    this.poster,
    this.year,
    this.rating,
    this.episodeBadge,
    this.streamUrl,
  });
}

class CategoryItem {
  final String name;
  final String icon;
  CategoryItem(this.name, this.icon);
}
