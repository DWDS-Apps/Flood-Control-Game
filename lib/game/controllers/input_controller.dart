import 'package:flutter/widgets.dart';
import '../game.dart';

class InputController {
  static const double _swipeThreshold = 30.0;
  static const Duration _cooldown = Duration(milliseconds: 150);

  Offset? _pointerStart;
  DateTime _lastActionTime = DateTime.now();

  Widget buildGestureDetector(Widget child, FloodGame game) {
    return Listener(
      onPointerDown: (event) {
        _pointerStart = event.localPosition;
      },
      child: GestureDetector(
        onHorizontalDragUpdate: (details) {
          if (_pointerStart == null) return;
          if (DateTime.now().difference(_lastActionTime) < _cooldown) return;

          final dx = details.localPosition.dx - _pointerStart!.dx;
          if (dx.abs() > _swipeThreshold) {
            _lastActionTime = DateTime.now();
            game.handleAction(
              dx > 0 ? PlayerAction.moveRight : PlayerAction.moveLeft,
            );
            _pointerStart = details.localPosition;
          }
        },
        onVerticalDragUpdate: (details) {
          if (_pointerStart == null) return;
          if (DateTime.now().difference(_lastActionTime) < _cooldown) return;

          final dy = details.localPosition.dy - _pointerStart!.dy;
          if (dy.abs() > _swipeThreshold) {
            _lastActionTime = DateTime.now();
            game.handleAction(dy < 0 ? PlayerAction.jump : PlayerAction.slide);
            _pointerStart = details.localPosition;
          }
        },
        child: child,
      ),
    );
  }
}
