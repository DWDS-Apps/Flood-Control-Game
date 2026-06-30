class ScoringSystem {
  int score = 0;
  int money = 0;
  double distance = 0;
  int combo = 0;
  int highestCombo = 0;
  int luggageRescued = 0;
  bool goldenCollected = false;

  int get comboMultiplier {
    if (combo >= 10) return 5;
    if (combo >= 6) return 3;
    if (combo >= 3) return 2;
    return 1;
  }

  void addMoney(int amount, {bool isGolden = false}) {
    money += amount;
    luggageRescued++;
    if (isGolden) goldenCollected = true;
  }

  void addDistance(double delta) {
    distance += delta;
  }

  void incrementCombo() {
    combo++;
    if (combo > highestCombo) highestCombo = combo;
  }

  void resetCombo() {
    combo = 0;
  }

  int getFinalScore() {
    final distanceBonus = (distance * 10).round();
    final comboBonus = combo * 50 * comboMultiplier;
    return money + distanceBonus + comboBonus;
  }

  void reset() {
    score = 0;
    money = 0;
    distance = 0;
    combo = 0;
    highestCombo = 0;
    luggageRescued = 0;
    goldenCollected = false;
  }
}
