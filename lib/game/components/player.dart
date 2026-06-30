import 'dart:ui';
import 'package:flame/components.dart';
import '../../theme/game_colors.dart';
import '../game.dart';

class PlayerComponent extends RectangleComponent
    with HasGameReference<FloodGame> {
  int lane = 1;
  bool isJumping = false;
  bool isSliding = false;
  double verticalVelocity = 0;
  double _slideTimer = 0;

  static const double _jumpVelocity = -600;
  static const double _gravity = 1500;
  static const double _slideDuration = 0.5;
  static const double groundY = 540;
  static const List<double> laneXs = [66.0, 200.0, 334.0];

  PlayerComponent()
    : super(
        size: Vector2(64, 64),
        paint: Paint()..color = GameColors.playerOrange,
        anchor: Anchor.bottomCenter,
      ) {
    position = Vector2(laneXs[1], groundY);
  }

  void moveLeft() {
    if (lane > 0) {
      lane--;
      position.x = laneXs[lane];
    }
  }

  void moveRight() {
    if (lane < 2) {
      lane++;
      position.x = laneXs[lane];
    }
  }

  void jump() {
    if (!isJumping && !isSliding) {
      isJumping = true;
      verticalVelocity = _jumpVelocity;
    }
  }

  void slide() {
    if (!isJumping && !isSliding) {
      isSliding = true;
      _slideTimer = _slideDuration;
      size = Vector2(64, 32);
      position.y = groundY;
    }
  }

  @override
  void update(double dt) {
    if (isJumping) {
      verticalVelocity += _gravity * dt;
      position.y += verticalVelocity * dt;
      if (position.y >= groundY) {
        position.y = groundY;
        isJumping = false;
        verticalVelocity = 0;
      }
    }

    if (isSliding) {
      _slideTimer -= dt;
      if (_slideTimer <= 0) {
        isSliding = false;
        size = Vector2(64, 64);
        position.y = groundY;
      }
    }
  }
}
