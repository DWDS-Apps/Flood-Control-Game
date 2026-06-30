import '../config/difficulty.dart';

class DifficultySystem {
  double elapsedTime = 0;

  double get currentSpeed => Difficulty.getSpeed(elapsedTime);
  double get currentSpawnInterval => Difficulty.getSpawnInterval(elapsedTime);

  void update(double dt) {
    elapsedTime += dt;
  }

  void reset() {
    elapsedTime = 0;
  }
}
