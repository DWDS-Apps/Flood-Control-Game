import 'dart:ui';
import 'package:flame/components.dart';
import '../config/luggage_tiers.dart';
import '../game.dart';

class LuggageComponent extends RectangleComponent
    with HasGameReference<FloodGame> {
  final TierConfig tier;
  final int lane;
  bool collected = false;

  static const List<double> laneXs = [66.0, 200.0, 334.0];
  static const double _groundY = 620;

  LuggageComponent({required this.tier, required this.lane})
    : super(
        size: Vector2(tier.width, tier.height),
        paint: Paint()..color = tier.color,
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
