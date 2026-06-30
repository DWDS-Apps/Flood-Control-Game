import 'package:flame/game.dart';
import 'package:flutter/material.dart';
import '../game/game.dart';
import '../game/controllers/input_controller.dart';
import '../models/ad_service.dart';
import '../models/player_data.dart';
import '../data/save_manager.dart';
import '../data/shop_catalog.dart';
import '../utils/game_logger.dart';
import '../widgets/hud.dart';
import '../theme/game_colors.dart';
import 'main_menu_screen.dart';

class GameScreen extends StatefulWidget {
  final PlayerData playerData;

  const GameScreen({super.key, required this.playerData});

  @override
  State<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends State<GameScreen> {
  late FloodGame _game;
  final InputController _inputController = InputController();
  final AdService _adService = AdService();
  bool _isPaused = false;

  GameResult? _lastResult;
  bool _isNewHighScore = false;
  bool _levelUp = false;
  bool _showGameOver = false;

  @override
  void initState() {
    super.initState();
    _adService.initialize();
    _game = FloodGame();
    _game.onGameOver = _handleGameOver;
    _game.onScoreChanged = () {
      if (!mounted) return;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) setState(() {});
      });
    };
    _game.onMoneyChanged = () {
      if (!mounted) return;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) setState(() {});
      });
    };
    _game.onPowerUpChanged = () {
      if (!mounted) return;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) setState(() {});
      });
    };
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

  Future<void> _processRunResult() async {
    final result = _lastResult!;
    final oldLevel = widget.playerData.level;
    widget.playerData.addCash(result.money);
    widget.playerData.addXp((result.finalScore / 100).round());
    _levelUp = widget.playerData.level > oldLevel;
    if (_levelUp) {
      widget.playerData.autoUnlockSkins(ShopCatalog.allSkins);
    }
    _isNewHighScore = result.finalScore > widget.playerData.highScore;
    if (_isNewHighScore) {
      widget.playerData.setHighScore(result.finalScore);
    }
    widget.playerData.totalRuns++;
    _checkAchievements(result);
    await SaveManager.savePlayerData(widget.playerData);
    if (mounted) setState(() {});
  }

  void _handleGameOver() {
    _lastResult = _game.getGameResult();
    _showGameOver = true;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) setState(() {});
    });
    _processRunResult();
  }

  void _watchAdToContinue() {
    GameLogger.instance.i('GameScreen', 'adContinue requested');
    _adService.showRewardedAd(onComplete: (success) {
      if (!success || !mounted) return;
      GameLogger.instance.i('GameScreen', 'adContinue success=$success');
      if (success) {
        setState(() {
          _showGameOver = false;
          _game.isGameOver = false;
          _game.isPaused = false;
        });
      }
    });
  }

  void _playAgain() {
    GameLogger.instance.i('GameScreen', 'playAgain');
    setState(() {
      _showGameOver = false;
    });
    _game.resetGame();
  }

  void _goHome() {
    GameLogger.instance.i('GameScreen', 'goHome');
    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute(
        builder: (_) => MainMenuScreen(playerData: widget.playerData),
      ),
      (_) => true,
    );
  }

  void _togglePause() {
    GameLogger.instance.d('GameScreen', 'pause=${!_isPaused}');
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
    final floodWarning = _game.flood.progress;

    final activePUs = _game.powerUpSystem.activePowerUps.map((apu) {
      final cfg = _game.powerUpSystem.getConfig(apu.type);
      return ActivePowerUpInfo(
        name: cfg.name,
        remainingTime: apu.remainingTime,
        color: cfg.color,
      );
    }).toList();

    return Scaffold(
      body: LayoutBuilder(
        builder: (context, constraints) {
          return Stack(
            children: [
              SizedBox(
                width: constraints.maxWidth,
                height: constraints.maxHeight,
                child: _inputController.buildGestureDetector(
                  GameWidget(game: _game), _game,
                ),
              ),
              if (!_showGameOver)
                GameHud(
                  money: _game.scoringSystem.money,
                  distance: _game.scoringSystem.distance,
                  combo: _game.scoringSystem.combo,
                  floodProximity: floodWarning.clamp(0.0, 1.0),
                  onPause: _togglePause,
                  activePowerUps: activePUs,
                ),
              if (_isPaused && !_showGameOver)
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
                          onPressed: _goHome,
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
              if (_showGameOver && _lastResult != null)
                _buildGameOverOverlay(),
            ],
          );
        },
      ),
    );
  }

  Widget _buildGameOverOverlay() {
    final r = _lastResult!;
    return Container(
      color: Colors.black87,
      child: Center(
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
              if (_isNewHighScore || _levelUp)
                Padding(
                  padding: const EdgeInsets.only(top: 8),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      if (_isNewHighScore)
                        _Badge(
                          text: 'NEW HIGH SCORE!',
                          color: GameColors.comboGold,
                          textColor: Colors.black,
                        ),
                      if (_isNewHighScore && _levelUp)
                        const SizedBox(width: 8),
                      if (_levelUp)
                        _Badge(
                          text: 'LEVEL ${widget.playerData.level}!',
                          color: Colors.green,
                          textColor: Colors.white,
                        ),
                    ],
                  ),
                ),
              const SizedBox(height: 32),
              _StatRow(label: 'Distance', value: '${r.distance.round()}m'),
              _StatRow(label: 'Money', value: '\$${r.money}'),
              _StatRow(label: 'Luggage', value: '${r.luggageRescued}'),
              _StatRow(label: 'Best Combo', value: 'x${r.highestCombo}'),
              _StatRow(label: 'Level', value: '${widget.playerData.level}'),
              const Divider(height: 32, color: Colors.white24),
              _StatRow(
                label: 'FINAL SCORE',
                value: '${r.finalScore}',
                isBold: true,
              ),
              const SizedBox(height: 40),
              SizedBox(
                width: 240,
                child: ElevatedButton(
                  onPressed: _playAgain,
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
                  onPressed: _goHome,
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
                  onPressed: _watchAdToContinue,
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    backgroundColor: Colors.blueGrey,
                    foregroundColor: Colors.white,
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

class _Badge extends StatelessWidget {
  final String text;
  final Color color;
  final Color textColor;

  const _Badge({
    required this.text,
    required this.color,
    required this.textColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        text,
        style: TextStyle(
          fontFamily: 'monospace',
          fontWeight: FontWeight.bold,
          fontSize: 14,
          color: textColor,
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
