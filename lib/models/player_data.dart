import 'package:flutter/material.dart';
import 'skin.dart';

class PlayerData extends ChangeNotifier {
  PlayerData();

  int highScore = 0;
  int cash = 0;
  int gems = 0;
  List<String> ownedSkins = ['default'];
  String equippedSkin = 'default';
  List<String> unlockedAchievements = [];
  int xp = 0;
  int totalRuns = 0;

  int get level {
    int lvl = 1;
    int required = 100;
    int accumulated = 0;
    while (xp >= accumulated + required) {
      accumulated += required;
      lvl++;
      required += 50;
    }
    return lvl;
  }

  int get xpForNextLevel {
    int required = 100;
    int accumulated = 0;
    while (xp >= accumulated + required) {
      accumulated += required;
      required += 50;
    }
    return accumulated + required;
  }

  int get xpForCurrentLevel {
    int required = 100;
    int accumulated = 0;
    while (xp >= accumulated + required) {
      accumulated += required;
      required += 50;
    }
    return accumulated;
  }
  bool soundEnabled = true;
  bool musicEnabled = true;

  void addCash(int amount) {
    cash += amount;
    notifyListeners();
  }

  void addGems(int amount) {
    gems += amount;
    notifyListeners();
  }

  void setHighScore(int score) {
    if (score > highScore) {
      highScore = score;
      notifyListeners();
    }
  }

  void addXp(int amount) {
    xp += amount;
    notifyListeners();
  }

  void unlockAchievement(String id) {
    if (!unlockedAchievements.contains(id)) {
      unlockedAchievements.add(id);
      notifyListeners();
    }
  }

  void equipSkin(String id) {
    if (ownedSkins.contains(id)) {
      equippedSkin = id;
      notifyListeners();
    }
  }

  bool buySkin(String id, int cashCost, int gemCost, {int minLevel = 1}) {
    if (level < minLevel) return false;
    if (cash >= cashCost && gems >= gemCost) {
      cash -= cashCost;
      gems -= gemCost;
      ownedSkins.add(id);
      notifyListeners();
      return true;
    }
    return false;
  }

  void autoUnlockSkins(List<Skin> allSkins) {
    bool changed = false;
    for (final skin in allSkins) {
      if (!ownedSkins.contains(skin.id) && level >= skin.minLevel && skin.priceCash == 0 && skin.priceGems == 0) {
        ownedSkins.add(skin.id);
        changed = true;
      }
    }
    if (changed) notifyListeners();
  }

  Map<String, dynamic> toMap() {
    return {
      'highScore': highScore,
      'cash': cash,
      'gems': gems,
      'ownedSkins': ownedSkins,
      'equippedSkin': equippedSkin,
      'unlockedAchievements': unlockedAchievements,
      'xp': xp,
      'level': level,
      'totalRuns': totalRuns,
      'soundEnabled': soundEnabled,
      'musicEnabled': musicEnabled,
    };
  }

  factory PlayerData.fromMap(Map<String, dynamic> map) {
    final data = PlayerData();
    data.highScore = map['highScore'] as int? ?? 0;
    data.cash = map['cash'] as int? ?? 0;
    data.gems = map['gems'] as int? ?? 0;
    data.ownedSkins = List<String>.from(
      map['ownedSkins'] as List? ?? ['default'],
    );
    data.equippedSkin = map['equippedSkin'] as String? ?? 'default';
    data.unlockedAchievements = List<String>.from(
      map['unlockedAchievements'] as List? ?? [],
    );
    data.xp = map['xp'] as int? ?? 0;
    data.totalRuns = map['totalRuns'] as int? ?? 0;
    data.soundEnabled = map['soundEnabled'] as bool? ?? true;
    data.musicEnabled = map['musicEnabled'] as bool? ?? true;
    return data;
  }
}
