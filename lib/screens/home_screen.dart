import 'package:flutter/material.dart';
import '../data/mock_data.dart';
import '../theme.dart';
import '../widgets/hero_banner.dart';
import '../widgets/category_bar.dart';
import '../widgets/movie_row.dart';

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
          HeroBanner(items: [heroBanner], onPlay: (m) => _toast(context, 'تشغيل: ${m.title}')),
          const SizedBox(height: 12),
          CategoryBar(items: categories, onTap: (c) => _toast(context, 'تصنيف: ${c.name}')),
          const SizedBox(height: 8),
          MovieRow(title: 'إضافات متنوعة', movies: rowMixed, onTap: (m) => _toast(context, 'تشغيل: ${m.title}')),
          MovieRow(title: 'حلقات أجنبية جديدة', movies: rowForeign, onTap: (m) => _toast(context, 'تشغيل: ${m.title}')),
          MovieRow(title: 'حلقات تركية جديدة', movies: rowTurkish, onTap: (m) => _toast(context, 'تشغيل: ${m.title}')),
          const SizedBox(height: 16),
        ],
      ),
    );
  }

  void _toast(BuildContext context, String msg) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg)));
  }
}
