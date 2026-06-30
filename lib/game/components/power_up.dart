import 'dart:ui';
import 'package:flame/components.dart';
import '../config/power_ups.dart';
import '../game.dart';

class PowerUpComponent extends RectangleComponent
    with HasGameReference<FloodGame> {
  final PowerUpConfig powerUpConfig;
  final int lane;
  bool collected = false;

  static const List<double> laneXs = [66.0, 200.0, 334.0];
  static const double _groundY = 620;

  PowerUpComponent({required this.powerUpConfig, required this.lane})
    : super(
        size: Vector2(powerUpConfig.width, powerUpConfig.height),
        paint: Paint()..color = powerUpConfig.color,
        anchor: Anchor.bottomCenter,
      ) {
    position = Vector2(450, _groundY);
  }

  @override
  void update(double dt) {
    if (collected) {
      removeFromParent();
      return;
    }
    final speed = game.difficultySystem.currentSpeed;
    x -= speed * dt;

    if (x < -50) {
      removeFromParent();
    }
  }
}
