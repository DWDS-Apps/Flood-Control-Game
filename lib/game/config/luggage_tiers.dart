import 'dart:math';
import 'dart:ui';

class TierConfig {
  final String type;
  final int money;
  final int spawnWeight;
  final double width;
  final double height;
  final Color color;

  const TierConfig({
    required this.type,
    required this.money,
    required this.spawnWeight,
    required this.width,
    required this.height,
    required this.color,
  });
}

class LuggageTiers {
  static final List<TierConfig> tiers = [
    const TierConfig(
      type: 'small_bag',
      money: 100,
      spawnWeight: 35,
      width: 32,
      height: 24,
      color: Color(0xFF8B4513),
    ),
    const TierConfig(
      type: 'backpack',
      money: 250,
      spawnWeight: 25,
      width: 40,
      height: 48,
      color: Color(0xFF2196F3),
    ),
    const TierConfig(
      type: 'suitcase',
      money: 500,
      spawnWeight: 20,
      width: 48,
      height: 40,
      color: Color(0xFFF44336),
    ),
    const TierConfig(
      type: 'luxury',
      money: 1000,
      spawnWeight: 15,
      width: 48,
      height: 52,
      color: Color(0xFFFFD700),
    ),
    const TierConfig(
      type: 'golden',
      money: 5000,
      spawnWeight: 5,
      width: 52,
      height: 52,
      color: Color(0xFFFFC107),
    ),
  ];

  static int get totalWeight {
    int sum = 0;
    for (final t in tiers) {
      sum += t.spawnWeight;
    }
    return sum;
  }

  static TierConfig getRandomTier() {
    final rand = Random();
    int roll = rand.nextInt(totalWeight);
    for (final t in tiers) {
      roll -= t.spawnWeight;
      if (roll < 0) return t;
    }
    return tiers.last;
  }
}
