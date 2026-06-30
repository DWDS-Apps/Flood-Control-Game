import 'dart:math';
import 'package:flame/components.dart';
import '../components/obstacle.dart';
import '../components/luggage.dart';
import '../components/power_up.dart';
import '../config/luggage_tiers.dart';
import '../config/power_ups.dart';
import '../game.dart';

class SpawnSystem extends Component with HasGameReference<FloodGame> {
  double _timer = 0;
  final Random _random = Random();

  @override
  void update(double dt) {
    if (game.isGameOver) return;

    _timer += dt;
    final interval = game.difficultySystem.currentSpawnInterval;

    if (_timer >= interval) {
      _timer = 0;
      _spawn();
    }
  }

  void _spawn() {
    final lane = _random.nextInt(3);
    final roll = _random.nextDouble();

    if (roll < 0.1) {
      final config =
          PowerUpConfig.all[_random.nextInt(PowerUpConfig.all.length)];
      final powerUp = PowerUpComponent(powerUpConfig: config, lane: lane);
      game.add(powerUp);
    } else if (roll < 0.5) {
      final isLarge = _random.nextDouble() < 0.3;
      final obstacle = ObstacleComponent(
        obstacleType: isLarge ? ObstacleType.large : ObstacleType.small,
        lane: lane,
      );
      game.add(obstacle);
    } else {
      final tier = LuggageTiers.getRandomTier();
      final luggage = LuggageComponent(tier: tier, lane: lane);
      game.add(luggage);
    }
  }

  void reset() {
    _timer = 0;
  }
}
