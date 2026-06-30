import 'dart:ui';
import 'package:flame/game.dart';
import '../utils/game_logger.dart';
import 'components/player.dart';
import 'components/ground.dart';
import 'components/background.dart';
import 'components/flood.dart';
import 'components/obstacle.dart';
import 'components/luggage.dart';
import 'components/power_up.dart';
import 'components/collection_effect.dart';
import 'systems/collision_system.dart';
import 'systems/scoring_system.dart';
import 'systems/spawn_system.dart';
import 'systems/difficulty_system.dart';
import 'systems/power_up_system.dart';

enum PlayerAction { moveLeft, moveRight, jump, slide, none }

class FloodGame extends FlameGame {
  late PlayerComponent player = PlayerComponent();
  late GroundComponent ground = GroundComponent();
  late BackgroundComponent background = BackgroundComponent();
  late FloodComponent flood = FloodComponent();
  late SpawnSystem spawnSystem = SpawnSystem();
  late CollisionSystem collisionSystem;
  late ScoringSystem scoringSystem = ScoringSystem();
  late DifficultySystem difficultySystem = DifficultySystem();
  late PowerUpSystem powerUpSystem = PowerUpSystem(this);

  bool isGameOver = false;
  bool isPaused = false;
  double elapsedTime = 0;

  void Function()? onScoreChanged;
  void Function()? onGameOver;
  void Function()? onMoneyChanged;
  void Function()? onPowerUpChanged;

  @override
  Future<void> onLoad() async {
    final log = GameLogger.instance;
    log.i('FloodGame', 'onLoad started');
    add(background);
    add(ground);
    add(flood);
    add(player);
    add(spawnSystem);
    collisionSystem = CollisionSystem(this);
    log.i('FloodGame', 'onLoad complete');
  }

  @override
  void update(double dt) {
    if (isGameOver || isPaused) return;

    super.update(dt);

    elapsedTime += dt;
    difficultySystem.update(dt);
    powerUpSystem.update(dt);

    collisionSystem.checkCollisions();

    scoringSystem.addDistance(dt * currentSpeed / 100);

    if (flood.rightX >= player.position.x) {
      triggerGameOver();
    }

    onScoreChanged?.call();
    onMoneyChanged?.call();
    onPowerUpChanged?.call();
  }

  double get currentSpeed =>
      difficultySystem.currentSpeed * powerUpSystem.speedMultiplier;
  double get currentSpawnInterval => difficultySystem.currentSpawnInterval;

  void handleAction(PlayerAction action) {
    switch (action) {
      case PlayerAction.moveLeft:
        player.moveLeft();
        break;
      case PlayerAction.moveRight:
        player.moveRight();
        break;
      case PlayerAction.jump:
        player.jump();
        break;
      case PlayerAction.slide:
        player.slide();
        break;
      case PlayerAction.none:
        break;
    }
  }

  void handleObstacleHit(ObstacleComponent obstacle) {
    final log = GameLogger.instance;
    log.d('FloodGame', 'obstacleHit type=${obstacle.obstacleType.name} lane=${obstacle.lane}');
    add(CollectionEffect(
      text: obstacle.obstacleType == ObstacleType.large ? 'CRASH!' : 'OUCH!',
      color: const Color(0xFFFF4444),
      startX: obstacle.x,
      startY: obstacle.y,
    ));
    if (obstacle.obstacleType == ObstacleType.large) {
      if (powerUpSystem.consumeShield()) {
        log.d('FloodGame', 'shield consumed for large hit');
        return;
      }
      triggerGameOver();
    } else {
      if (!powerUpSystem.consumeShield()) {
        scoringSystem.resetCombo();
        log.d('FloodGame', 'combo reset by small obstacle');
      }
      onScoreChanged?.call();
    }
  }

  void handleLuggageCollect(LuggageComponent luggage) {
    final multiplier = powerUpSystem.hasDoubleMoney ? 2 : 1;
    final isGolden = luggage.tier.type == 'golden';
    final amount = luggage.tier.money * multiplier;
    scoringSystem.addMoney(amount, isGolden: isGolden);
    scoringSystem.incrementCombo();
    GameLogger.instance.d('FloodGame', 'luggageCollect tier=${luggage.tier.type} amount=$amount combo=${scoringSystem.combo}');
    add(CollectionEffect(
      text: '\$$amount',
      color: luggage.tier.color,
      startX: luggage.x,
      startY: luggage.y,
    ));
    onMoneyChanged?.call();
    onScoreChanged?.call();
  }

  void handlePowerUpCollect(PowerUpComponent powerUp) {
    final config = powerUp.powerUpConfig;
    powerUpSystem.activate(config.type, config.duration);
    GameLogger.instance.i('FloodGame', 'powerUpCollect type=${config.name} dur=${config.duration}s');
    add(CollectionEffect(
      text: config.name,
      color: config.color,
      startX: powerUp.x,
      startY: powerUp.y,
    ));
    onPowerUpChanged?.call();
  }

  void triggerGameOver() {
    final log = GameLogger.instance;
    log.i('FloodGame', 'gameOver distance=${scoringSystem.distance.round()}m score=${scoringSystem.getFinalScore()}');
    isGameOver = true;
    onGameOver?.call();
  }

  GameResult getGameResult() {
    return GameResult(
      distance: scoringSystem.distance,
      money: scoringSystem.money,
      luggageRescued: scoringSystem.luggageRescued,
      highestCombo: scoringSystem.highestCombo,
      finalScore: scoringSystem.getFinalScore(),
      goldenCollected: scoringSystem.goldenCollected,
      elapsedSeconds: elapsedTime.round(),
    );
  }

  void resetGame() {
    GameLogger.instance.i('FloodGame', 'resetGame');
    isGameOver = false;
    isPaused = false;
    elapsedTime = 0;

    for (final child in children.toList()) {
      if (child is ObstacleComponent ||
          child is LuggageComponent ||
          child is PowerUpComponent) {
        child.removeFromParent();
      }
    }

    player.lane = 1;
    player.position = Vector2(
      PlayerComponent.laneXs[1],
      PlayerComponent.groundY,
    );
    player.isJumping = false;
    player.isSliding = false;
    player.size = Vector2(64, 64);

    flood.reset();
    spawnSystem.reset();
    difficultySystem.reset();
    scoringSystem.reset();
    powerUpSystem.reset();
  }
}

class GameResult {
  final double distance;
  final int money;
  final int luggageRescued;
  final int highestCombo;
  final int finalScore;
  final bool goldenCollected;
  final int elapsedSeconds;

  GameResult({
    required this.distance,
    required this.money,
    required this.luggageRescued,
    required this.highestCombo,
    required this.finalScore,
    this.goldenCollected = false,
    this.elapsedSeconds = 0,
  });
}
