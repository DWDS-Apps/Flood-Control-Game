import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:path_provider/path_provider.dart';

enum LogLevel { debug, info, warn, error }

class GameLogger {
  static final GameLogger _instance = GameLogger._();
  static GameLogger get instance => _instance;

  GameLogger._();

  IOSink? _sink;
  String? _logPath;
  bool _initialized = false;

  Future<void> init() async {
    if (_initialized) return;
    final dir = await getApplicationDocumentsDirectory();
    final logDir = Directory('${dir.path}/logs');
    if (!await logDir.exists()) await logDir.create(recursive: true);

    final timestamp = DateTime.now().toIso8601String().replaceAll(':', '-');
    _logPath = '${logDir.path}/game_$timestamp.txt';
    _sink = File(_logPath!).openWrite(mode: FileMode.write);
    _initialized = true;
    _write(LogLevel.info, 'GameLogger', 'Session started');
    _write(LogLevel.info, 'GameLogger', 'Log path: $_logPath');
  }

  void _write(LogLevel level, String tag, String message) {
    final ts = DateTime.now().toIso8601String();
    final line = '[$ts][${level.name.toUpperCase()}][$tag] $message\n';
    if (_sink != null) {
      _sink!.write(line);
    }
    if (kDebugMode) {
      debugPrint(line.trim());
    }
  }

  void d(String tag, String message) => _write(LogLevel.debug, tag, message);
  void i(String tag, String message) => _write(LogLevel.info, tag, message);
  void w(String tag, String message) => _write(LogLevel.warn, tag, message);
  void e(String tag, String message) => _write(LogLevel.error, tag, message);

  void logError(dynamic error, StackTrace? stack) {
    _write(LogLevel.error, 'CRASH', '$error');
    if (stack != null) {
      final lines = stack.toString().split('\n');
      for (final line in lines.take(20)) {
        _write(LogLevel.error, 'CRASH', line);
      }
    }
  }

  Future<void> flush() async {
    await _sink?.flush();
  }

  Future<void> dispose() async {
    _write(LogLevel.info, 'GameLogger', 'Session ended');
    await _sink?.flush();
    await _sink?.close();
    _initialized = false;
  }
}
