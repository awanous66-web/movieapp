import 'package:flutter/material.dart';
import '../data/real_data.dart';
import '../theme.dart';
import '../models/movie.dart';
import '../widgets/hero_banner.dart';
import '../widgets/category_bar.dart';
import '../widgets/movie_row.dart';
import 'player_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bgDark,
      appBar: AppBar(
        backgroundColor: AppColors.bgPanel,
        title: const Text('MovieAPP'),
        actions: [
          IconButton(icon: const Icon(Icons.share), onPressed: () {}),
          IconButton(icon: const Icon(Icons.notifications), onPressed: () {}),
          IconButton(icon: const Icon(Icons.refresh), onPressed: () {}),
        ],
      ),
      body: ListView(
        children: [
          HeroBanner(items: [heroBanner], onPlay: _play),
          const SizedBox(height: 12),
          CategoryBar(items: categories, onTap: (c) => _toast(context, 'تصنيف: ${c.name}')),
          const SizedBox(height: 8),
          MovieRow(title: 'أفلام', movies: rowMovies, onTap: _play),
          MovieRow(title: 'مسلسلات', movies: rowSeries, onTap: _play),
        ],
      ),
    );
  }

  void _play(Movie m) {
    if (m.streamUrl == null) return;
    Navigator.of(_navKey.currentContext!).push(
      MaterialPageRoute(
        builder: (_) => PlayerScreen(title: m.title, url: m.streamUrl!),
      ),
    );
  }

  static final _navKey = GlobalKey<NavigatorState>();

  void _toast(BuildContext context, String msg) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg)));
  }
}
