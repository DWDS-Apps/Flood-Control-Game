import 'package:flutter/material.dart';
import '../game/game.dart';
import '../models/player_data.dart';
import '../data/save_manager.dart';
import '../theme/game_colors.dart';
import 'game_screen.dart';
import 'main_menu_screen.dart';

class GameOverScreen extends StatelessWidget {
  final GameResult result;
  final PlayerData playerData;
  final bool isNewHighScore;
  final bool levelUp;

  const GameOverScreen({
    super.key,
    required this.result,
    required this.playerData,
    required this.isNewHighScore,
    this.levelUp = false,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'GAME OVER',
                style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                  color: GameColors.obstacleRed,
                ),
              ),
              if (isNewHighScore || levelUp)
                Padding(
                  padding: const EdgeInsets.only(top: 8),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      if (isNewHighScore)
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 8,
                          ),
                          decoration: BoxDecoration(
                            color: GameColors.comboGold,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: const Text(
                            'NEW HIGH SCORE!',
                            style: TextStyle(
                              fontFamily: 'monospace',
                              fontWeight: FontWeight.bold,
                              fontSize: 14,
                              color: Colors.black,
                            ),
                          ),
                        ),
                      if (isNewHighScore && levelUp)
                        const SizedBox(width: 8),
                      if (levelUp)
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 8,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.green,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Text(
                            'LEVEL ${playerData.level}!',
                            style: const TextStyle(
                              fontFamily: 'monospace',
                              fontWeight: FontWeight.bold,
                              fontSize: 14,
                              color: Colors.white,
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
              const SizedBox(height: 32),
              _StatRow(label: 'Distance', value: '${result.distance.round()}m'),
              _StatRow(label: 'Money', value: '\$${result.money}'),
              _StatRow(label: 'Luggage', value: '${result.luggageRescued}'),
              _StatRow(label: 'Best Combo', value: 'x${result.highestCombo}'),
              const Divider(height: 32, color: Colors.white24),
              _StatRow(label: 'Level', value: '${playerData.level}'),
              const SizedBox(height: 8),
              _StatRow(
                label: 'FINAL SCORE',
                value: '${result.finalScore}',
                isBold: true,
              ),
              const SizedBox(height: 40),
              SizedBox(
                width: 240,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.of(context).pushReplacement(
                      MaterialPageRoute(
                        builder: (_) => GameScreen(playerData: playerData),
                      ),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    backgroundColor: Colors.green,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: const Text(
                    'PLAY AGAIN',
                    style: TextStyle(fontFamily: 'monospace', fontSize: 18),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              SizedBox(
                width: 240,
                child: ElevatedButton(
                  onPressed: () async {
                    await SaveManager.savePlayerData(playerData);
                    if (!context.mounted) return;
                    Navigator.of(context).pushAndRemoveUntil(
                      MaterialPageRoute(
                        builder: (_) => MainMenuScreen(playerData: playerData),
                      ),
                      (_) => true,
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    backgroundColor: Colors.grey,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: const Text(
                    'HOME',
                    style: TextStyle(fontFamily: 'monospace', fontSize: 18),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              SizedBox(
                width: 240,
                child: ElevatedButton(
                  onPressed: null,
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    backgroundColor: Colors.blueGrey,
                    foregroundColor: Colors.white38,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: const Text(
                    'WATCH AD TO CONTINUE',
                    style: TextStyle(fontFamily: 'monospace', fontSize: 14),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _StatRow extends StatelessWidget {
  final String label;
  final String value;
  final bool isBold;

  const _StatRow({
    required this.label,
    required this.value,
    this.isBold = false,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: TextStyle(
              fontFamily: 'monospace',
              fontSize: isBold ? 20 : 16,
              color: Colors.white70,
              fontWeight: isBold ? FontWeight.bold : FontWeight.normal,
            ),
          ),
          Text(
            value,
            style: TextStyle(
              fontFamily: 'monospace',
              fontSize: isBold ? 20 : 16,
              color: Colors.white,
              fontWeight: isBold ? FontWeight.bold : FontWeight.normal,
            ),
          ),
        ],
      ),
    );
  }
}
