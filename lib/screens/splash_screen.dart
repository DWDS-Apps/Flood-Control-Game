import 'package:flutter/material.dart';
import '../models/player_data.dart';
import 'main_menu_screen.dart';

class SplashScreen extends StatefulWidget {
  final PlayerData playerData;

  const SplashScreen({super.key, required this.playerData});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(milliseconds: 500), () {
      if (!mounted) return;
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(
          builder: (_) => MainMenuScreen(playerData: widget.playerData),
        ),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: GestureDetector(
        onTap: () {
          Navigator.of(context).pushReplacement(
            MaterialPageRoute(
              builder: (_) => MainMenuScreen(playerData: widget.playerData),
            ),
          );
        },
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Spacer(flex: 3),
              Text(
                'FLOOD\nCONTROL',
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                  fontSize: 48,
                  height: 1.1,
                ),
              ),
              const SizedBox(height: 16),
              Text(
                'Buwaya Escape',
                style: TextStyle(
                  fontFamily: 'monospace',
                  fontSize: 18,
                  color: Colors.orangeAccent.withValues(alpha: 0.8),
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'Level ${widget.playerData.level}',
                style: const TextStyle(
                  fontFamily: 'monospace',
                  fontSize: 14,
                  color: Colors.white38,
                ),
              ),
              const Spacer(flex: 2),
              const Text(
                'TAP TO START',
                style: TextStyle(
                  fontFamily: 'monospace',
                  fontSize: 16,
                  color: Colors.white54,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'v1.0.0',
                style: TextStyle(
                  fontFamily: 'monospace',
                  fontSize: 12,
                  color: Colors.white24,
                ),
              ),
              const Spacer(flex: 1),
            ],
          ),
        ),
      ),
    );
  }
}
