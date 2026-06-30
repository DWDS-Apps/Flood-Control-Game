import 'dart:ui';
import 'package:flame/components.dart';
import '../../theme/game_colors.dart';
import '../game.dart';

enum ObstacleType { small, large }

class ObstacleComponent extends RectangleComponent
    with HasGameReference<FloodGame> {
  final ObstacleType obstacleType;
  final int lane;
  bool hit = false;

  static const List<double> laneXs = [66.0, 200.0, 334.0];
  static const double _groundY = 620;

  ObstacleComponent({required this.obstacleType, required this.lane})
    : super(
        size: obstacleType == ObstacleType.small
            ? Vector2(32, 32)
            : Vector2(48, 48),
        paint: Paint()
          ..color = obstacleType == ObstacleType.small
              ? GameColors.playerOrange
              : GameColors.obstacleRed,
        anchor: Anchor.bottomCenter,
      ) {
    position = Vector2(450, _groundY);
  }

  @override
  void update(double dt) {
    final speed = game.difficultySystem.currentSpeed;
    x -= speed * dt;

    if (x < -50) {
      removeFromParent();
    }
  }
}
