import 'package:flame/game.dart';
import 'package:flutter/material.dart';
import '../game/game.dart';
import '../game/controllers/input_controller.dart';
import '../models/player_data.dart';
import '../data/save_manager.dart';
import '../widgets/hud.dart';
import 'game_over_screen.dart';

class GameScreen extends StatefulWidget {
  final PlayerData playerData;

  const GameScreen({super.key, required this.playerData});

  @override
  State<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends State<GameScreen> {
  late FloodGame _game;
  final InputController _inputController = InputController();
  bool _isPaused = false;

  @override
  void initState() {
    super.initState();
    _game = FloodGame();
    _game.onGameOver = _handleGameOver;
    _game.onScoreChanged = () => setState(() {});
    _game.onMoneyChanged = () => setState(() {});
    _game.onPowerUpChanged = () => setState(() {});
  }

  void _checkAchievements(GameResult result) {
    final p = widget.playerData;
    if (p.totalRuns >= 1) p.unlockAchievement('first_escape');
    if (result.luggageRescued >= 10) p.unlockAchievement('rescue_10');
    if (result.luggageRescued >= 100) p.unlockAchievement('rescue_100');
    if (result.money >= 10000) p.unlockAchievement('millionaire');
    if (result.highestCombo >= 10) p.unlockAchievement('combo_master');
    if (result.distance >= 1000) p.unlockAchievement('marathon');
    if (result.elapsedSeconds >= 180) p.unlockAchievement('survivor');
    if (result.goldenCollected) p.unlockAchievement('lucky');
  }

  void _handleGameOver() async {
    final result = _game.getGameResult();
    final oldLevel = widget.playerData.level;
    widget.playerData.addCash(result.money);
    widget.playerData.addXp((result.finalScore / 100).round());
    final levelUp = widget.playerData.level > oldLevel;
    final isNewHighScore = result.finalScore > widget.playerData.highScore;
    if (isNewHighScore) {
      widget.playerData.setHighScore(result.finalScore);
    }
    widget.playerData.totalRuns++;
    _checkAchievements(result);
    await SaveManager.savePlayerData(widget.playerData);

    if (!mounted) return;
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(
        builder: (_) => GameOverScreen(
          result: result,
          playerData: widget.playerData,
          isNewHighScore: isNewHighScore,
          levelUp: levelUp,
        ),
      ),
    );
  }

  void _togglePause() {
    setState(() {
      _isPaused = !_isPaused;
      _game.isPaused = _isPaused;
    });
  }

  @override
  void dispose() {
    _game.onGameOver = null;
    _game.onScoreChanged = null;
    _game.onMoneyChanged = null;
    _game.onPowerUpChanged = null;
    _game.removeAll(_game.children);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final floodWarning = _game.flood.topY < 540
        ? (540 - _game.flood.topY) / 540
        : 0.0;

    final activePUs = _game.powerUpSystem.activePowerUps.map((apu) {
      final cfg = _game.powerUpSystem.getConfig(apu.type);
      return ActivePowerUpInfo(
        name: cfg.name,
        remainingTime: apu.remainingTime,
        color: cfg.color,
      );
    }).toList();

    return Scaffold(
      body: Stack(
        children: [
          _inputController.buildGestureDetector(GameWidget(game: _game), _game),
          GameHud(
            money: _game.scoringSystem.money,
            distance: _game.scoringSystem.distance,
            combo: _game.scoringSystem.combo,
            floodProximity: floodWarning.clamp(0.0, 1.0),
            onPause: _togglePause,
            activePowerUps: activePUs,
          ),
          if (_isPaused)
            Container(
              color: Colors.black54,
              child: Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Text(
                      'PAUSED',
                      style: TextStyle(
                        color: Colors.white,
                        fontFamily: 'monospace',
                        fontSize: 36,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 24),
                    ElevatedButton(
                      onPressed: _togglePause,
                      style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 48,
                          vertical: 16,
                        ),
                      ),
                      child: const Text('RESUME'),
                    ),
                    const SizedBox(height: 16),
                    ElevatedButton(
                      onPressed: () {
                        Navigator.of(context).pop();
                      },
                      style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 48,
                          vertical: 16,
                        ),
                      ),
                      child: const Text('QUIT'),
                    ),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }
}
