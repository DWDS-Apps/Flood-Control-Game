import 'dart:ui';
import 'package:flame/components.dart';
import '../../theme/game_colors.dart';
import '../game.dart';

class GroundComponent extends Component with HasGameReference<FloodGame> {
  double _scrollOffset = 0;

  @override
  void update(double dt) {
    _scrollOffset += game.difficultySystem.currentSpeed * dt;
    if (_scrollOffset > 40) _scrollOffset -= 40;
  }

  @override
  void render(Canvas canvas) {
    canvas.drawRect(
      Rect.fromLTWH(0, 620, 400, 100),
      Paint()..color = GameColors.groundGreen,
    );

    final dashPaint = Paint()
      ..color = const Color(0x60FFFFFF)
      ..strokeWidth = 2;

    for (double y = 620 + _scrollOffset; y < 720; y += 40) {
      canvas.drawLine(Offset(133, y), Offset(133, y + 20), dashPaint);
      canvas.drawLine(Offset(267, y), Offset(267, y + 20), dashPaint);
    }
    for (double y = 620 + _scrollOffset - 40; y < 720; y += 40) {
      canvas.drawLine(Offset(133, y), Offset(133, y + 20), dashPaint);
      canvas.drawLine(Offset(267, y), Offset(267, y + 20), dashPaint);
    }

    final edgePaint = Paint()
      ..color = const Color(0xFF2E7D32)
      ..strokeWidth = 3;
    canvas.drawLine(const Offset(0, 620), const Offset(400, 620), edgePaint);
  }
}
