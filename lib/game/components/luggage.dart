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
    final c = tier.color;

    canvas.save();
    canvas.translate(-w / 2, -h);

    // Shadow
    final shadowPaint = Paint()..color = const Color(0x40000000);
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(2, 2, w - 4, h - 2),
        const Radius.circular(4),
      ),
      shadowPaint,
    );

    // Body
    final bodyPaint = Paint()..color = c;
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(0, 4, w, h - 4),
        const Radius.circular(4),
      ),
      bodyPaint,
    );

    // Handle
    final handlePaint = Paint()
      ..color = Color.fromRGBO(
        (c.r * 255 * 0.7).round(),
        (c.g * 255 * 0.7).round(),
        (c.b * 255 * 0.7).round(),
        c.a,
      )
      ..strokeWidth = 2.5
      ..style = PaintingStyle.stroke;
    canvas.drawArc(
      Rect.fromCenter(center: Offset(w / 2, 4), width: 12, height: 8),
      3.14,
      3.14,
      false,
      handlePaint,
    );

    // Strap
    final strapPaint = Paint()
      ..color = const Color(0x40FFFFFF)
      ..strokeWidth = w * 0.12;
    canvas.drawLine(
      Offset(w * 0.15, h * 0.45),
      Offset(w * 0.85, h * 0.45),
      strapPaint,
    );

    // Buckle/clasp
    final claspPaint = Paint()
      ..color = const Color(0x60FFFFFF)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.5;
    canvas.drawRect(
      Rect.fromCenter(center: Offset(w / 2, h * 0.45), width: 6, height: 6),
      claspPaint,
    );

    // Corner reinforcements
    final cornerPaint = Paint()
      ..color = const Color(0x30FFFFFF);
    canvas.drawRect(
      Rect.fromLTWH(1, 5, 4, 4),
      cornerPaint,
    );
    canvas.drawRect(
      Rect.fromLTWH(w - 5, 5, 4, 4),
      cornerPaint,
    );

    canvas.restore();
  }
}
