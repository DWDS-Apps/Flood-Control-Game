import 'package:flutter/material.dart';
import 'data/save_manager.dart';
import 'models/player_data.dart';
import 'screens/splash_screen.dart';
import 'theme/app_theme.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: AppTheme.darkGameTheme,
      debugShowCheckedModeBanner: false,
      home: FutureBuilder<PlayerData>(
        future: SaveManager.loadPlayerData(),
        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return const Scaffold(
              body: Center(child: CircularProgressIndicator()),
            );
          }
          return SplashScreen(playerData: snapshot.data!);
        },
      ),
    );
  }
}
