# Testing — Flood Control: Buwaya Escape

> Test strategy and coverage plan.

---

## Test Levels

| Level | Tool | Scope | Frequency |
|-------|------|-------|-----------|
| Unit | `flutter_test` | Individual classes, systems, models | Per commit |
| Widget | `flutter_test` | Screens, widgets, HUD rendering | Per feature |
| Integration | `integration_test` | Full game loop, screen flow | Per phase |
| Manual | Device testing | Feel, balance, performance | Per build |

---

## What to Unit Test

- **ScoringSystem** — score calculation, combo tracking, reset logic
- **DifficultySystem** — speed/spawn rate curves at time intervals
- **CollisionSystem** — AABB overlap detection, collision type dispatch
- **SaveManager** — read/write/round-trip player data via Hive
- **LuggageTiers** — spawn weight distribution, value lookup
- **PlayerData model** — cash/gems/XP math, skin ownership

Example pattern:

```dart
test('combo resets on miss', () {
  final scoring = ScoringSystem();
  scoring.collectLuggage();       // combo = 1
  scoring.collectLuggage();       // combo = 2
  scoring.missLuggage();          // miss
  expect(scoring.combo, equals(0));
});
```

---

## What to Widget Test

- **MainMenuScreen** — all buttons render and navigate
- **HUD** — money, distance, combo display updates
- **GameOverScreen** — stats display, button callbacks
- **ShopScreen** — skin list, purchase flow, currency display

---

## What to Integration Test

- **Full run** — player starts run, collects luggage, hits obstacle, sees Game Over
- **Screen flow** — Main Menu → Game → Game Over → Main Menu
- **Save persistence** — earn currency in game, verify it persists after restart

---

## Manual Testing Checklist

### Per Build
- [ ] Game runs at 60 FPS on target device
- [ ] Swipe gestures register correctly (all 4 directions)
- [ ] Flood rises at expected speed
- [ ] Obstacles spawn and collide correctly
- [ ] Luggage collection adds money and increases combo
- [ ] Power-ups activate and expire on timer
- [ ] Game Over screen shows correct stats
- [ ] High score persists between runs
- [ ] Audio plays and volume settings work

### Per Release
- [ ] Test on 3+ Android devices (different screen sizes)
- [ ] Test on low-end device (2GB RAM)
- [ ] Test with no network connection
- [ ] Rewarded ad flow completes without crash
- [ ] App does not crash on rapid start/stop

---

## Folder Structure for Tests

```
test/
├── unit/
│   ├── scoring_system_test.dart
│   ├── difficulty_system_test.dart
│   ├── collision_system_test.dart
│   ├── save_manager_test.dart
│   ├── luggage_tiers_test.dart
│   └── player_data_test.dart
├── widget/
│   ├── main_menu_screen_test.dart
│   ├── hud_test.dart
│   ├── game_over_screen_test.dart
│   └── shop_screen_test.dart
└── integration_test/
    ├── full_run_test.dart
    ├── screen_flow_test.dart
    └── save_persistence_test.dart
```

---

## Running Tests

```bash
# Unit & widget tests
flutter test

# With coverage
flutter test --coverage
genhtml coverage/lcov.info -o coverage/html

# Integration tests
flutter test integration_test/
```
