import '../config/power_ups.dart';
import '../game.dart';

class ActivePowerUp {
  final PowerUpType type;
  double remainingTime;

  ActivePowerUp({required this.type, required this.remainingTime});
}

class PowerUpSystem {
  final FloodGame game;
  final List<ActivePowerUp> activePowerUps = [];

  bool get hasSpeedBoost =>
      activePowerUps.any((p) => p.type == PowerUpType.speedBoost);
  bool get hasMagnet => activePowerUps.any((p) => p.type == PowerUpType.magnet);
  bool get hasShield => activePowerUps.any((p) => p.type == PowerUpType.shield);
  bool get hasDoubleMoney =>
      activePowerUps.any((p) => p.type == PowerUpType.doubleMoney);
  bool get hasSlowFlood =>
      activePowerUps.any((p) => p.type == PowerUpType.slowFlood);
  bool get hasLuckyLuggage =>
      activePowerUps.any((p) => p.type == PowerUpType.luckyLuggage);

  PowerUpSystem(this.game);

  void activate(PowerUpType type, double duration) {
    final existing = activePowerUps.where((p) => p.type == type).firstOrNull;
    if (existing != null) {
      existing.remainingTime = duration;
      return;
    }
    activePowerUps.add(ActivePowerUp(type: type, remainingTime: duration));
  }

  void deactivate(PowerUpType type) {
    activePowerUps.removeWhere((p) => p.type == type);
  }

  void update(double dt) {
    for (final p in activePowerUps.reversed.toList()) {
      p.remainingTime -= dt;
      if (p.remainingTime <= 0) {
        activePowerUps.remove(p);
      }
    }
  }

  PowerUpConfig getConfig(PowerUpType type) {
    final all = [
      ...PowerUpConfig.mvpPowerUps,
      ...PowerUpConfig.postMvpPowerUps,
    ];
    return all.firstWhere((c) => c.type == type);
  }

  void reset() {
    activePowerUps.clear();
  }

  double get speedMultiplier => hasSpeedBoost ? 1.5 : 1.0;
  double get floodSpeedMultiplier => hasSlowFlood ? 0.5 : 1.0;
  double get magnetRadius => hasMagnet ? 150.0 : 0.0;

  bool consumeShield() {
    if (!hasShield) return false;
    deactivate(PowerUpType.shield);
    return true;
  }
}
