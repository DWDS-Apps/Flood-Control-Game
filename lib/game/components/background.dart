import 'dart:ui';
import 'package:flame/components.dart';
import '../../theme/game_colors.dart';
import '../game.dart';

class BackgroundComponent extends Component with HasGameReference<FloodGame> {
  final List<_Building> _buildings = [];

  BackgroundComponent() {
    _generateBuildings();
  }

  void _generateBuildings() {
    for (double x = 0; x < 1200; x += 60 + (x % 40)) {
      final height = 60.0 + (x * 7) % 200;
      _buildings.add(_Building(x: x, width: 40 + (x * 5) % 60, height: height));
    }
  }

  @override
  void update(double dt) {
    final speed = game.difficultySystem.currentSpeed * 0.3;
    for (final b in _buildings) {
      b.x -= speed * dt;
      if (b.x + b.width < 0) {
        b.x += 1200;
      }
    }
  }

  @override
  void render(Canvas canvas) {
    canvas.drawRect(
      Rect.fromLTWH(0, 0, 400, 720),
      Paint()..color = GameColors.skyBlue,
    );

    final buildingPaint = Paint()..color = GameColors.buildings;
    for (final b in _buildings) {
      if (b.x < 400 && b.x + b.width > 0) {
        canvas.drawRect(
          Rect.fromLTWH(b.x, 620 - b.height, b.width, b.height),
          buildingPaint,
        );
      }
    }
  }
}

class _Building {
  double x;
  final double width;
  final double height;

  _Building({required this.x, required this.width, required this.height});
}
