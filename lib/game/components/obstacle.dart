import 'dart:ui';
import 'package:flame/components.dart';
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
            ? Vector2(32, 48)
            : Vector2(48, 40),
        paint: Paint()..color = const Color(0x00000000),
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

  @override
  void render(Canvas canvas) {
    final w = size.x;
    final h = size.y;

    canvas.save();
    canvas.translate(-w / 2, -h);

    if (obstacleType == ObstacleType.small) {
      _renderCone(canvas, w, h);
    } else {
      _renderSpikeTrap(canvas, w, h);
    }

    canvas.restore();
  }

  void _renderCone(Canvas canvas, double w, double h) {
    // Cone body (triangle)
    final conePaint = Paint()..color = const Color(0xFFFF9800);
    final conePath = Path()
      ..moveTo(w / 2, 0)
      ..lineTo(4, h)
      ..lineTo(w - 4, h)
      ..close();
    canvas.drawPath(conePath, conePaint);

    // White stripes
    final stripePaint = Paint()..color = const Color(0xFFFFFFFF);
    canvas.drawRect(
      Rect.fromLTWH(w / 2 - 6, h * 0.3, 12, 4),
      stripePaint,
    );
    canvas.drawRect(
      Rect.fromLTWH(w / 2 - 8, h * 0.55, 16, 4),
      stripePaint,
    );

    // Cone base
    final basePaint = Paint()..color = const Color(0xFFE65100);
    canvas.drawRect(
      Rect.fromLTWH(2, h - 4, w - 4, 4),
      basePaint,
    );
  }

  void _renderSpikeTrap(Canvas canvas, double w, double h) {
    // Main body
    final bodyPaint = Paint()..color = const Color(0xFF616161);
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(2, h * 0.3, w - 4, h * 0.7),
        const Radius.circular(3),
      ),
      bodyPaint,
    );

    // Hazard stripes
    final stripePaint = Paint()..color = const Color(0xFFFFEB3B);
    for (int i = 0; i < 4; i++) {
      final sx = 4.0 + i * (w - 8) / 4;
      canvas.drawRect(
        Rect.fromLTWH(sx, h * 0.35, (w - 8) / 8, h * 0.6),
        stripePaint,
      );
    }

    // Spikes on top
    final spikePaint = Paint()..color = const Color(0xFFF44336);
    final spikeCount = w ~/ 8;
    for (int i = 0; i < spikeCount; i++) {
      final sx = (i + 0.5) * w / spikeCount;
      final spikePath = Path()
        ..moveTo(sx, h * 0.3)
        ..lineTo(sx - 4, 0)
        ..lineTo(sx + 4, 0)
        ..close();
      canvas.drawPath(spikePath, spikePaint);
    }

    // Skull-like mark in center
    final markPaint = Paint()..color = const Color(0xFFB71C1C);
    canvas.drawCircle(Offset(w / 2, h * 0.55), 4, markPaint);
    canvas.drawRect(
      Rect.fromLTWH(w / 2 - 3, h * 0.55, 6, 4),
      markPaint,
    );
  }
}
