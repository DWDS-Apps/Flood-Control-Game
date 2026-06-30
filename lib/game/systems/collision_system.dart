import 'dart:math';
import 'dart:ui';
import '../components/obstacle.dart';
import '../components/luggage.dart';
import '../components/power_up.dart';
import '../game.dart';

class CollisionSystem {
  final FloodGame game;

  CollisionSystem(this.game);

  void checkCollisions() {
    final player = game.player;

    final playerRect = Rect.fromLTWH(
      player.x - player.size.x / 2,
      player.y - player.size.y,
      player.size.x,
      player.size.y,
    );

    for (final child in game.children) {
      if (child is ObstacleComponent && !child.hit) {
        final obsRect = Rect.fromLTWH(
          child.x - child.size.x / 2,
          child.y - child.size.y,
          child.size.x,
          child.size.y,
        );
        if (playerRect.overlaps(obsRect)) {
          child.hit = true;
          game.handleObstacleHit(child);
        }
      }

      if (child is LuggageComponent && !child.collected) {
        final lugRect = Rect.fromLTWH(
          child.x - child.size.x / 2,
          child.y - child.size.y,
          child.size.x,
          child.size.y,
        );
        if (playerRect.overlaps(lugRect)) {
          child.collected = true;
          game.handleLuggageCollect(child);
        }
      }

      if (child is PowerUpComponent && !child.collected) {
        final puRect = Rect.fromLTWH(
          child.x - child.size.x / 2,
          child.y - child.size.y,
          child.size.x,
          child.size.y,
        );
        if (playerRect.overlaps(puRect)) {
          child.collected = true;
          game.handlePowerUpCollect(child);
        }
      }
    }

    _checkMagnetRange();
  }

  void _checkMagnetRange() {
    final magnetRadius = game.powerUpSystem.magnetRadius;
    if (magnetRadius <= 0) return;

    final player = game.player;
    for (final child in game.children) {
      if (child is LuggageComponent && !child.collected) {
        final dx = child.x - player.x;
        final dy = child.y - player.y;
        final dist = (dx * dx + dy * dy);
        if (dist < magnetRadius * magnetRadius) {
          final speed = game.difficultySystem.currentSpeed * 3;
          final angle = atan2(player.y - child.y, player.x - child.x);
          child.x += speed * 0.016 * cos(angle);
          child.y += speed * 0.016 * sin(angle);
        }
      }
    }
  }
}
