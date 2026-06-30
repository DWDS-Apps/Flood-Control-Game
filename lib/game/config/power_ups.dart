import 'dart:ui';

enum PowerUpType {
  speedBoost,
  magnet,
  shield,
  doubleMoney,
  slowFlood,
  luckyLuggage,
}

class PowerUpConfig {
  final PowerUpType type;
  final String name;
  final double duration;
  final double width;
  final double height;
  final Color color;

  const PowerUpConfig({
    required this.type,
    required this.name,
    required this.duration,
    required this.width,
    required this.height,
    required this.color,
  });

  static const List<PowerUpConfig> mvpPowerUps = [
    PowerUpConfig(
      type: PowerUpType.speedBoost,
      name: 'SPEED',
      duration: 5.0,
      width: 32,
      height: 32,
      color: Color(0xFFFFEB3B),
    ),
    PowerUpConfig(
      type: PowerUpType.magnet,
      name: 'MAGNET',
      duration: 7.0,
      width: 32,
      height: 32,
      color: Color(0xFF9C27B0),
    ),
    PowerUpConfig(
      type: PowerUpType.shield,
      name: 'SHIELD',
      duration: 6.0,
      width: 32,
      height: 32,
      color: Color(0xFF2196F3),
    ),
  ];

  static const List<PowerUpConfig> postMvpPowerUps = [
    PowerUpConfig(
      type: PowerUpType.doubleMoney,
      name: '2X\$',
      duration: 8.0,
      width: 32,
      height: 32,
      color: Color(0xFF4CAF50),
    ),
    PowerUpConfig(
      type: PowerUpType.slowFlood,
      name: 'SLOW',
      duration: 5.0,
      width: 32,
      height: 32,
      color: Color(0xFF00BCD4),
    ),
    PowerUpConfig(
      type: PowerUpType.luckyLuggage,
      name: 'LUCKY',
      duration: 10.0,
      width: 32,
      height: 32,
      color: Color(0xFFFFD700),
    ),
  ];

  static List<PowerUpConfig> get all => [...mvpPowerUps, ...postMvpPowerUps];
}
