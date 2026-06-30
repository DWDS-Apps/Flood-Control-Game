import 'dart:math';
import 'dart:ui';
import 'package:flame/components.dart';
import '../game.dart';

class FloodComponent extends Component with HasGameReference<FloodGame> {
  double _rightX = 0;
  double _time = 0;

  double get rightX => _rightX;

  double get progress => (_rightX / 400).clamp(0.0, 1.0);

  @override
  void update(double dt) {
    final baseSpeed = game.difficultySystem.currentSpeed * 0.08;
    final speed = baseSpeed * game.powerUpSystem.floodSpeedMultiplier;
    _rightX += speed * dt;
    _time += dt;
  }

  @override
  void render(Canvas canvas) {
    if (_rightX <= 0) return;

    final bodyPaint = Paint()..color = const Color(0x702196F3);
    canvas.drawRect(Rect.fromLTWH(0, 0, _rightX, 720), bodyPaint);

    final wavePaint = Paint()
      ..color = const Color(0xB02196F3)
      ..style = PaintingStyle.fill;
    final wavePath = Path();
    wavePath.moveTo(_rightX, 0);
    for (double y = 0; y <= 720; y += 4) {
      final dx = sin((y * 0.3 + _time * 6)) * 3;
      wavePath.lineTo(_rightX + dx, y);
    }
    wavePath.lineTo(0, 720);
    wavePath.close();
    canvas.drawPath(wavePath, wavePaint);

    final edgePaint = Paint()
      ..color = const Color(0xFF64B5F6)
      ..strokeWidth = 3;
    final edgePath = Path();
    edgePath.moveTo(_rightX, 0);
    for (double y = 0; y <= 720; y += 2) {
      final dx = sin((y * 0.3 + _time * 6)) * 3;
      edgePath.lineTo(_rightX + dx, y);
    }
    canvas.drawPath(edgePath, edgePaint);
  }

  void reset() {
    _rightX = 0;
    _time = 0;
  }
}
