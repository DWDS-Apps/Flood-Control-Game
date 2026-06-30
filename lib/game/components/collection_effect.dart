import 'package:flame/components.dart';
import 'package:flutter/painting.dart';
import '../game.dart';

class CollectionEffect extends Component with HasGameReference<FloodGame> {
  final String text;
  final Color color;
  final double startX;
  final double startY;
  double _lifetime = 0.6;
  bool _done = false;

  CollectionEffect({
    required this.text,
    required this.color,
    required this.startX,
    required this.startY,
  });

  @override
  void update(double dt) {
    _lifetime -= dt;
    if (_lifetime <= 0) {
      _done = true;
      removeFromParent();
      return;
    }
  }

  @override
  void render(Canvas canvas) {
    if (_done) return;
    final alpha = (_lifetime / 0.6).clamp(0.0, 1.0);
    final offset = (1.0 - alpha) * 30;
    final tp = TextPainter(
      text: TextSpan(
        text: text,
        style: TextStyle(
          color: color.withValues(alpha: alpha),
          fontSize: 14 + (1 - alpha) * 6,
          fontWeight: FontWeight.bold,
          fontFamily: 'monospace',
        ),
      ),
      textDirection: TextDirection.ltr,
    );
    tp.layout();
    tp.paint(canvas, Offset(startX - tp.width / 2, startY - offset));
  }
}
