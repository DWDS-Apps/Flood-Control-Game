import 'dart:ui';
import 'package:flame/components.dart';
import '../game.dart';

class FloodComponent extends Component with HasGameReference<FloodGame> {
  double _topY = 720;

  double get topY => _topY;

  @override
  void update(double dt) {
    final baseFloodSpeed = game.difficultySystem.currentSpeed * 0.15;
    final floodSpeed = baseFloodSpeed * game.powerUpSystem.floodSpeedMultiplier;
    _topY -= floodSpeed * dt;
  }

  @override
  void render(Canvas canvas) {
    final height = 720 - _topY;
    if (height <= 0) return;

    canvas.drawRect(
      Rect.fromLTWH(0, _topY, 400, height),
      Paint()..color = const Color(0x802196F3),
    );

    canvas.drawRect(
      Rect.fromLTWH(0, _topY, 400, 4),
      Paint()..color = const Color(0xB02196F3),
    );
  }

  void reset() {
    _topY = 720;
  }
}
