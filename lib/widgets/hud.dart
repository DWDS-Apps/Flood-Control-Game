import 'package:flutter/material.dart';
import '../theme/game_colors.dart';

class GameHud extends StatelessWidget {
  final int money;
  final double distance;
  final int combo;
  final double floodProximity;
  final VoidCallback onPause;
  final List<ActivePowerUpInfo> activePowerUps;

  const GameHud({
    super.key,
    required this.money,
    required this.distance,
    required this.combo,
    required this.floodProximity,
    required this.onPause,
    this.activePowerUps = const [],
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Positioned(
          top: 0,
          left: 0,
          right: 0,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 48, 16, 0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _HudItem(
                  icon: '\$',
                  value: '$money',
                  color: GameColors.luggageYellow,
                ),
                _HudItem(
                  icon: '~',
                  value: '${distance.round()}m',
                  color: GameColors.hudWhite,
                ),
                if (combo > 0)
                  _HudItem(
                    icon: '🔥',
                    value: 'x$combo',
                    color: GameColors.comboGold,
                  ),
                GestureDetector(
                  onTap: onPause,
                  child: Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: Colors.black26,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Icon(
                      Icons.pause,
                      color: Colors.white,
                      size: 28,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        if (activePowerUps.isNotEmpty)
          Positioned(
            top: 100,
            left: 0,
            right: 0,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: activePowerUps.map((pu) {
                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 4),
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: pu.color.withValues(alpha: 0.8),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      '${pu.name} ${pu.remainingTime.round()}s',
                      style: const TextStyle(
                        color: Colors.white,
                        fontFamily: 'monospace',
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                );
              }).toList(),
            ),
          ),
        if (floodProximity > 0.5)
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: Container(
              height: 40,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.transparent,
                    GameColors.floodBlue.withValues(
                      alpha: 0.3 * floodProximity,
                    ),
                  ],
                ),
              ),
            ),
          ),
      ],
    );
  }
}

class ActivePowerUpInfo {
  final String name;
  final double remainingTime;
  final Color color;

  const ActivePowerUpInfo({
    required this.name,
    required this.remainingTime,
    required this.color,
  });
}

class _HudItem extends StatelessWidget {
  final String icon;
  final String value;
  final Color color;

  const _HudItem({
    required this.icon,
    required this.value,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: Colors.black26,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        '$icon $value',
        style: TextStyle(
          color: color,
          fontFamily: 'monospace',
          fontWeight: FontWeight.bold,
          fontSize: 16,
        ),
      ),
    );
  }
}
