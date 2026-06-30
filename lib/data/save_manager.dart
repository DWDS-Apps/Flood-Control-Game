import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/player_data.dart';

class SaveManager {
  static const String _playerDataKey = 'player_data';
  static const String _soundKey = 'sound_enabled';
  static const String _musicKey = 'music_enabled';

  static Future<void> savePlayerData(PlayerData data) async {
    final prefs = await SharedPreferences.getInstance();
    final json = jsonEncode(data.toMap());
    await prefs.setString(_playerDataKey, json);
  }

  static Future<PlayerData> loadPlayerData() async {
    final prefs = await SharedPreferences.getInstance();
    final json = prefs.getString(_playerDataKey);
    if (json == null) return PlayerData();
    try {
      final map = jsonDecode(json) as Map<String, dynamic>;
      return PlayerData.fromMap(map);
    } catch (_) {
      return PlayerData();
    }
  }

  static Future<void> saveSettings(bool sound, bool music) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_soundKey, sound);
    await prefs.setBool(_musicKey, music);
  }

  static Future<Map<String, bool>> loadSettings() async {
    final prefs = await SharedPreferences.getInstance();
    return {
      'soundEnabled': prefs.getBool(_soundKey) ?? true,
      'musicEnabled': prefs.getBool(_musicKey) ?? true,
    };
  }
}
