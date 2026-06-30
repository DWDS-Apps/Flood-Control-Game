import 'dart:math';
import 'package:flame/components.dart';
import 'package:flutter/painting.dart';
import '../config/power_ups.dart';
import '../game.dart';

class PowerUpComponent extends RectangleComponent
    with HasGameReference<FloodGame> {
  final PowerUpConfig powerUpConfig;
  final int lane;
  bool collected = false;
  double _time = 0;

  static const List<double> laneXs = [66.0, 200.0, 334.0];
  static const double _groundY = 620;

  PowerUpComponent({required this.powerUpConfig, required this.lane})
    : super(
        size: Vector2(powerUpConfig.width, powerUpConfig.height),
        paint: Paint()..color = const Color(0x00000000),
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
    _time += dt;
    final speed = game.difficultySystem.currentSpeed;
    x -= speed * dt;

    if (x < -50) {
      removeFromParent();
    }
  }

  @override
  void render(Canvas canvas) {
    final w = size.x;
    final h = size.y;
    final c = powerUpConfig.color;
    final pulse = 1.0 + 0.15 * sin(_time * 4);

    canvas.save();
    canvas.translate(-w / 2, -h);

    // Outer glow
    final glowPaint = Paint()
      ..color = c.withValues(alpha: 60.0 / 255.0)
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 6);
    canvas.drawCircle(Offset(w / 2, h / 2), w / 2 * pulse, glowPaint);

    // Background circle
    final bgPaint = Paint()..color = c;
    canvas.drawCircle(Offset(w / 2, h / 2), w / 2 - 2, bgPaint);

    // Inner highlight
    final highlightPaint = Paint()
      ..color = const Color(0x60FFFFFF);
    canvas.drawCircle(Offset(w / 2 - 3, h / 2 - 3), w / 4, highlightPaint);

    // Icon letter
    final letter = _getIconLetter(powerUpConfig.type);
    final tp = TextPainter(
      text: TextSpan(
        text: letter,
        style: TextStyle(
          color: const Color(0xFFFFFFFF),
          fontSize: w * 0.5,
          fontWeight: FontWeight.bold,
          fontFamily: 'monospace',
        ),
      ),
      textDirection: TextDirection.ltr,
    );
    tp.layout();
    tp.paint(
      canvas,
      Offset(w / 2 - tp.width / 2, h / 2 - tp.height / 2),
    );

    canvas.restore();
  }

  String _getIconLetter(PowerUpType type) {
    switch (type) {
      case PowerUpType.speedBoost:
        return 'S';
      case PowerUpType.magnet:
        return 'M';
      case PowerUpType.shield:
        return 'D';
      case PowerUpType.doubleMoney:
        return '\$';
      case PowerUpType.slowFlood:
        return 'W';
      case PowerUpType.luckyLuggage:
        return '★';
    }
  }
}
