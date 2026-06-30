import 'dart:async';
import 'package:flutter/material.dart';
import 'app.dart';
import 'utils/game_logger.dart';

void main() {
  runZonedGuarded(
    () {
      WidgetsFlutterBinding.ensureInitialized();
      GameLogger.instance.init().then((_) {
        runApp(const App());
      });
    },
    (error, stack) {
      GameLogger.instance.logError(error, stack);
      GameLogger.instance.flush();
    },
  );
}
