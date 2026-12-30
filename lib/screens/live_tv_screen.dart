import 'package:flutter/material.dart';
import '../data/real_data.dart';
import '../theme.dart';
import 'player_screen.dart';

class LiveTvScreen extends StatelessWidget {
  const LiveTvScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bgDark,
      appBar: AppBar(title: const Text('البث المباشر')),
      body: ListView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: liveChannels.length,
        itemBuilder: (_, i) {
          final c = liveChannels[i];
          return Focus(
            child: Container(
              margin: const EdgeInsets.only(bottom: 10),
              decoration: BoxDecoration(
                color: AppColors.bgPanel,
                borderRadius: BorderRadius.circular(12),
              ),
              child: ListTile(
                leading: const Icon(Icons.live_tv, color: AppColors.accentPink),
                title: Text(c.title, style: const TextStyle(color: AppColors.textWhite)),
                subtitle: const Text('مباشر', style: TextStyle(color: AppColors.textMuted)),
                trailing: ElevatedButton(
                  style: ElevatedButton.styleFrom(backgroundColor: AppColors.accentPink),
                  onPressed: () {
                    if (c.streamUrl == null) return;
                    Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (_) => PlayerScreen(title: c.title, url: c.streamUrl!),
                      ),
                    );
                  },
                  child: const Text('مشاهدة'),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
