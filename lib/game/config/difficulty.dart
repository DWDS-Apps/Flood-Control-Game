class Difficulty {
  static const double baseSpeed = 300.0;
  static const double maxSpeed = 700.0;
  static const double baseSpawnInterval = 2.0;
  static const double minSpawnInterval = 0.5;
  static const double speedIncreasePerMinute = 50.0;
  static const double spawnIntervalDecreasePerMinute = 0.3;

  static double getSpeed(double elapsedSeconds) {
    final minutes = elapsedSeconds / 60.0;
    final speed = baseSpeed + speedIncreasePerMinute * minutes;
    return speed.clamp(baseSpeed, maxSpeed);
  }

  static double getSpawnInterval(double elapsedSeconds) {
    final minutes = elapsedSeconds / 60.0;
    final interval =
        baseSpawnInterval - spawnIntervalDecreasePerMinute * minutes;
    return interval.clamp(minSpawnInterval, baseSpawnInterval);
  }
}
