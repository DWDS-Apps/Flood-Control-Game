import 'package:flutter/material.dart';
import '../models/player_data.dart';
import '../theme/game_colors.dart';

class AchievementsScreen extends StatelessWidget {
  final PlayerData playerData;

  const AchievementsScreen({super.key, required this.playerData});

  static const List<Map<String, String>> _allAchievements = [
    {
      'id': 'first_escape',
      'name': 'First Escape',
      'desc': 'Complete your first run.',
    },
    {
      'id': 'rescue_10',
      'name': 'Luggage Collector',
      'desc': 'Rescue 10 luggage in one run.',
    },
    {
      'id': 'rescue_100',
      'name': 'Master Packer',
      'desc': 'Rescue 100 luggage in one run.',
    },
    {
      'id': 'millionaire',
      'name': 'Millionaire',
      'desc': 'Earn \$10,000 in a single run.',
    },
    {
      'id': 'combo_master',
      'name': 'Combo Master',
      'desc': 'Reach a x5 combo multiplier.',
    },
    {
      'id': 'marathon',
      'name': 'Marathon Runner',
      'desc': 'Run 1000m in a single run.',
    },
    {
      'id': 'survivor',
      'name': 'Flood Survivor',
      'desc': 'Survive for 3 minutes.',
    },
    {
      'id': 'lucky',
      'name': 'Lucky Collector',
      'desc': 'Collect a Golden Suitcase.',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('ACHIEVEMENTS'), centerTitle: true),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: _allAchievements.length,
        itemBuilder: (context, index) {
          final ach = _allAchievements[index];
          final unlocked = playerData.unlockedAchievements.contains(ach['id']);

          return Card(
            color: unlocked
                ? GameColors.comboGold.withValues(alpha: 0.1)
                : Colors.black26,
            margin: const EdgeInsets.only(bottom: 12),
            child: ListTile(
              leading: Icon(
                unlocked ? Icons.emoji_events : Icons.lock_outline,
                color: unlocked ? GameColors.comboGold : Colors.white24,
                size: 32,
              ),
              title: Text(
                ach['name']!,
                style: TextStyle(
                  fontFamily: 'monospace',
                  color: unlocked ? Colors.white : Colors.white54,
                ),
              ),
              subtitle: Text(
                ach['desc']!,
                style: TextStyle(
                  fontSize: 12,
                  color: unlocked ? Colors.white54 : Colors.white24,
                ),
              ),
              trailing: unlocked
                  ? const Icon(Icons.check, color: Colors.green)
                  : null,
            ),
          );
        },
      ),
    );
  }
}
