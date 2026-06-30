import 'package:flutter/material.dart';
import '../models/player_data.dart';
import '../theme/game_colors.dart';

class LeaderboardScreen extends StatelessWidget {
  final PlayerData playerData;

  const LeaderboardScreen({super.key, required this.playerData});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('LEADERBOARDS'), centerTitle: true),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: GameColors.comboGold.withValues(alpha: 0.15),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: GameColors.comboGold, width: 1),
              ),
              child: Column(
                children: [
                  const Text(
                    'HIGH SCORE',
                    style: TextStyle(
                      fontFamily: 'monospace',
                      fontSize: 14,
                      color: Colors.white54,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    '${playerData.highScore}',
                    style: const TextStyle(
                      fontFamily: 'monospace',
                      fontSize: 48,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 32),
            _StatItem(
              icon: '🏃',
              label: 'Total Runs',
              value: '${playerData.totalRuns}',
            ),
            const SizedBox(height: 16),
            _StatItem(
              icon: '💰',
              label: 'Total Cash Earned',
              value: '\$${playerData.cash}',
            ),
            const SizedBox(height: 16),
            _StatItem(
              icon: '📦',
              label: 'Skins Owned',
              value: '${playerData.ownedSkins.length}',
            ),
            const SizedBox(height: 32),
            const Text(
              'Online leaderboards coming soon',
              style: TextStyle(
                fontFamily: 'monospace',
                fontSize: 12,
                color: Colors.white24,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _StatItem extends StatelessWidget {
  final String icon;
  final String label;
  final String value;

  const _StatItem({
    required this.icon,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(icon, style: const TextStyle(fontSize: 24)),
        const SizedBox(width: 16),
        Text(
          label,
          style: const TextStyle(
            fontFamily: 'monospace',
            fontSize: 14,
            color: Colors.white70,
          ),
        ),
        const Spacer(),
        Text(
          value,
          style: const TextStyle(
            fontFamily: 'monospace',
            fontSize: 16,
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }
}
