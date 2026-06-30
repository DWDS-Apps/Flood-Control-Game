import 'dart:math';
import 'dart:ui';
import 'package:flame/components.dart';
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
    final rng = Random(1);

    // Dirt layer (below road)
    final dirtPaint = Paint()..color = const Color(0xFF795548);
    canvas.drawRect(Rect.fromLTWH(0, 630, 400, 90), dirtPaint);

    // Road surface
    final roadPaint = Paint()..color = const Color(0xFF424242);
    canvas.drawRect(Rect.fromLTWH(0, 620, 400, 40), roadPaint);

    // Road edge
    final edgePaint = Paint()
      ..color = const Color(0xFF616161)
      ..strokeWidth = 2;
    canvas.drawLine(const Offset(0, 620), const Offset(400, 620), edgePaint);
    canvas.drawLine(const Offset(0, 660), const Offset(400, 660), edgePaint);

    // Lane divider (center line - dashed)
    final dividerPaint = Paint()
      ..color = const Color(0x60FFFFFF)
      ..strokeWidth = 2;
    for (double y = 620 + _scrollOffset; y < 660; y += 40) {
      canvas.drawLine(Offset(133, y), Offset(133, y + 20), dividerPaint);
      canvas.drawLine(Offset(267, y), Offset(267, y + 20), dividerPaint);
    }
    for (double y = 620 + _scrollOffset - 40; y < 660; y += 40) {
      canvas.drawLine(Offset(133, y), Offset(133, y + 20), dividerPaint);
      canvas.drawLine(Offset(267, y), Offset(267, y + 20), dividerPaint);
    }

    // Road texture (subtle noise dots)
    final noisePaint = Paint()..color = const Color(0x15FFFFFF);
    rng.nextInt(100); // seed
    for (int i = 0; i < 30; i++) {
      final nx = ((rng.nextDouble() * 400) + _scrollOffset * 3) % 400;
      final ny = 622 + rng.nextDouble() * 36;
      canvas.drawCircle(Offset(nx, ny), 1, noisePaint);
    }

    // Grass tufts on top edge
    final grassPaint = Paint()..color = const Color(0xFF388E3C);
    for (int i = 0; i < 8; i++) {
      final gx = ((i * 55.0) + _scrollOffset * 2) % 400;
      final grassPath = Path()
        ..moveTo(gx, 620)
        ..lineTo(gx - 2, 614)
        ..lineTo(gx + 2, 614)
        ..close();
      canvas.drawPath(grassPath, grassPaint);
    }

    // Sidewalk / curb strip
    final curbPaint = Paint()..color = const Color(0xFF9E9E9E);
    canvas.drawRect(Rect.fromLTWH(0, 616, 400, 4), curbPaint);
  }
}
