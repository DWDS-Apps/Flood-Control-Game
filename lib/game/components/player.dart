import 'dart:ui';
import 'package:flame/components.dart';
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
        paint: Paint()..color = const Color(0x00000000),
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

  @override
  void render(Canvas canvas) {
    final w = size.x;
    final h = size.y;

    canvas.save();
    canvas.translate(-w / 2, -h);

    final bodyY = h * 0.35;
    final bodyH = h * 0.65;

    // Tail
    final tailPaint = Paint()..color = const Color(0xFF388E3C);
    final tailPath = Path()
      ..moveTo(6, bodyY + bodyH * 0.4)
      ..lineTo(-8, bodyY + bodyH * 0.7)
      ..lineTo(-4, bodyY + bodyH * 0.1)
      ..close();
    canvas.drawPath(tailPath, tailPaint);

    // Body
    final bodyPaint = Paint()..color = const Color(0xFF4CAF50);
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(2, bodyY, w - 14, bodyH),
        const Radius.circular(6),
      ),
      bodyPaint,
    );

    // Belly (lighter underside)
    final bellyPaint = Paint()..color = const Color(0xFF81C784);
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(6, bodyY + bodyH * 0.5, w - 22, bodyH * 0.5),
        const Radius.circular(4),
      ),
      bellyPaint,
    );

    // Head
    final headPaint = Paint()..color = const Color(0xFF4CAF50);
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(w - 28, bodyY - 4, 24, bodyH * 0.7),
        const Radius.circular(5),
      ),
      headPaint,
    );

    // Snout
    final snoutPaint = Paint()..color = const Color(0xFF66BB6A);
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(w - 8, bodyY + bodyH * 0.25, 10, bodyH * 0.3),
        const Radius.circular(2),
      ),
      snoutPaint,
    );

    // Jaw line
    final jawPaint = Paint()
      ..color = const Color(0xFF2E7D32)
      ..strokeWidth = 1.5;
    canvas.drawLine(
      Offset(w - 8, bodyY + bodyH * 0.4),
      Offset(w - 28, bodyY + bodyH * 0.4),
      jawPaint,
    );

    // Teeth (small triangles below jaw)
    final teethPaint = Paint()..color = const Color(0xFFFFFFFF);
    for (int i = 0; i < 3; i++) {
      final tx = w - 22 + i * 7;
      final toothPath = Path()
        ..moveTo(tx, bodyY + bodyH * 0.4)
        ..lineTo(tx + 2, bodyY + bodyH * 0.4 + 5)
        ..lineTo(tx + 4, bodyY + bodyH * 0.4)
        ..close();
      canvas.drawPath(toothPath, teethPaint);
    }

    // Eye (white)
    final eyeWhite = Paint()..color = const Color(0xFFFFFFFF);
    canvas.drawCircle(Offset(w - 16, bodyY + 4), 6, eyeWhite);
    // Pupil
    final pupilPaint = Paint()..color = const Color(0xFF000000);
    canvas.drawCircle(Offset(w - 14, bodyY + 4), 3, pupilPaint);

    // Nostril
    final nosePaint = Paint()..color = const Color(0xFF2E7D32);
    canvas.drawCircle(Offset(w - 4, bodyY + bodyH * 0.3), 1.5, nosePaint);

    // Spikes on back
    final spikePaint = Paint()..color = const Color(0xFF2E7D32);
    for (int i = 0; i < 3; i++) {
      final sx = w - 20 - i * 10;
      final spikePath = Path()
        ..moveTo(sx, bodyY)
        ..lineTo(sx - 3, bodyY - 7)
        ..lineTo(sx + 3, bodyY - 7)
        ..close();
      canvas.drawPath(spikePath, spikePaint);
    }

    canvas.restore();
  }
}
