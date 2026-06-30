import 'package:flutter/material.dart';
import '../models/player_data.dart';
import 'achievements_screen.dart';
import 'game_screen.dart';
import 'leaderboard_screen.dart';
import 'settings_screen.dart';
import 'shop_screen.dart';

class MainMenuScreen extends StatelessWidget {
  final PlayerData playerData;

  const MainMenuScreen({super.key, required this.playerData});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const SizedBox(height: 80),
            Text(
              'FLOOD\nCONTROL',
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.headlineLarge,
            ),
            const SizedBox(height: 8),
            Text(
              'Buwaya Escape',
              style: Theme.of(
                context,
              ).textTheme.bodyLarge?.copyWith(color: Colors.orangeAccent),
            ),
            const SizedBox(height: 8),
            Text(
              'Level ${playerData.level}',
              style: const TextStyle(
                fontFamily: 'monospace',
                fontSize: 14,
                color: Colors.white54,
              ),
            ),
            const SizedBox(height: 60),
            _MenuButton(
              label: 'PLAY',
              onTap: () {
                Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (_) => GameScreen(playerData: playerData),
                  ),
                );
              },
            ),
            const SizedBox(height: 16),
            _MenuButton(
              label: 'SHOP',
              onTap: () {
                Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (_) => ShopScreen(playerData: playerData),
                  ),
                );
              },
            ),
            const SizedBox(height: 16),
            _MenuButton(
              label: 'LEADERBOARDS',
              onTap: () {
                Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (_) => LeaderboardScreen(playerData: playerData),
                  ),
                );
              },
            ),
            const SizedBox(height: 16),
            _MenuButton(
              label: 'ACHIEVEMENTS',
              onTap: () {
                Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (_) => AchievementsScreen(playerData: playerData),
                  ),
                );
              },
            ),
            const SizedBox(height: 16),
            _MenuButton(
              label: 'SETTINGS',
              onTap: () {
                Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (_) => SettingsScreen(playerData: playerData),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

class _MenuButton extends StatelessWidget {
  final String label;
  final VoidCallback onTap;

  const _MenuButton({required this.label, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 240,
      child: ElevatedButton(
        onPressed: onTap,
        style: ElevatedButton.styleFrom(
          padding: const EdgeInsets.symmetric(vertical: 16),
          backgroundColor: Colors.orangeAccent,
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        ),
        child: Text(
          label,
          style: const TextStyle(
            fontFamily: 'monospace',
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}
