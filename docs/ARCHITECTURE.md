# Architecture: Flood Control — Buwaya Escape

> Technical architecture for the Flutter + Flame Engine implementation.

---

## Tech Stack

| Layer | Choice |
|-------|--------|
| Framework | Flutter (stable) |
| Game Engine | Flame Engine |
| Audio | flame_audio |
| Local Storage | Hive (game data), SharedPreferences (settings) |
| Ads | google_mobile_ads |
| IAP | in_app_purchase |
| State Management | Flame Game loop + ChangeNotifier |

---

## Folder Structure

```
lib/
├── main.dart                      # App entry, runApp + GameWidget
├── app.dart                       # MaterialApp, routing, theme
│
├── game/
│   ├── game.dart                  # FlameGame subclass (main game loop)
│   ├── components/
│   │   ├── player.dart            # PlayerComponent
│   │   ├── flood.dart             # FloodComponent (rising water)
│   │   ├── obstacle.dart          # ObstacleComponent
│   │   ├── luggage.dart           # LuggageComponent (collectible)
│   │   ├── power_up.dart          # PowerUpComponent
│   │   ├── ground.dart            # Ground / lane tiles
│   │   └── background.dart        # Parallax background layers
│   ├── systems/
│   │   ├── spawn_system.dart      # Enemy/obstacle/luggage spawner
│   │   ├── collision_system.dart  # Hit detection & response
│   │   ├── scoring_system.dart    # Score, combo, money tracking
│   │   ├── difficulty_system.dart # Speed/density scaling over time
│   │   └── power_up_system.dart   # Power-up lifecycle & effects
│   ├── controllers/
│   │   └── input_controller.dart  # Swipe / tap input handling
│   └── config/
│       ├── difficulty.dart        # Difficulty curves & configs
│       ├── luggage_tiers.dart     # Luggage types, values, spawn rates
│       └── power_ups.dart         # Power-up definitions & durations
│
├── screens/
│   ├── main_menu_screen.dart
│   ├── game_screen.dart           # Hosts the GameWidget
│   ├── game_over_screen.dart
│   ├── shop_screen.dart
│   ├── leaderboard_screen.dart
│   ├── settings_screen.dart
│   └── achievements_screen.dart
│
├── widgets/
│   ├── hud.dart                   # In-game HUD overlay
│   ├── combo_indicator.dart       # Combo streak display
│   ├── flood_warning.dart         # Flood proximity warning
│   └── currency_display.dart      # Cash / gem balance display
│
├── models/
│   ├── player_data.dart           # Player saved data (cash, gems, skins, etc.)
│   ├── skin.dart                  # Skin model
│   ├── achievement.dart           # Achievement model
│   └── high_score.dart            # High score entry model
│
├── data/
│   ├── save_manager.dart          # Read/write local save data
│   └── shop_catalog.dart          # Shop item definitions
│
├── audio/
│   └── audio_manager.dart         # BGM / SFX playback control
│
├── ads/
│   └── ad_manager.dart            # Rewarded & interstitial ad integration
│
├── theme/
│   ├── app_theme.dart             # Colors, text styles, spacing
│   └── game_colors.dart           # Game-specific color constants
│
└── utils/
    ├── math_utils.dart            # Clamp, lerp, random helpers
    └── constants.dart             # App-wide constants
```

---

## Core Loop (per frame)

```
1. InputController  →  read swipe/tap, set player intent
2. DifficultySystem  →  update speed, spawn rates
3. SpawnSystem      →  spawn obstacles / luggage / power-ups
4. PlayerComponent  →  apply movement, jump, slide, lane change
5. FloodComponent   →  advance flood toward player
6. CollisionSystem  →  detect overlaps, trigger callbacks
7. ScoringSystem    →  update score, combo, money
8. PowerUpSystem    →  tick timers, apply/remove effects
9. Camera / Scroll  →  advance world
10. HUD             →  refresh overlayed stats
```

---

## Entity Component Design

All game entities extend `Flame` `Component` (or `SpriteAnimationComponent`).

| Entity | Key Behaviors |
|--------|---------------|
| `PlayerComponent` | Auto-run, lane switch, jump, slide, collision |
| `FloodComponent` | Chase player, speed curve, visual warning |
| `ObstacleComponent` | Scroll with world, collision category (small/large) |
| `LuggageComponent` | Scroll with world, pickup trigger, random tier |
| `PowerUpComponent` | Scroll with world, pickup trigger, type |

---

## Lane System

- 3 lanes (left, center, right)
- Lane width = screen width / 3
- Player snaps to nearest lane on swipe
- Obstacles and luggage spawn in random lanes

---

## Collision Detection

- Axis-aligned bounding box (AABB) checks via Flame's `PositionComponent` intersection
- Collision layers:
  - Player ↔ Obstacle → speed penalty or Game Over
  - Player ↔ Luggage → collect + money + combo
  - Player ↔ PowerUp → activate effect

---

## Difficulty Curve

```
Time 0:00 → speed = 300, spawn_interval = 2.0s
Time 1:00 → speed = 350, spawn_interval = 1.5s
Time 2:00 → speed = 400, spawn_interval = 1.2s
Time 3:00 → speed = 450, spawn_interval = 1.0s
...
Cap at speed = 700, spawn_interval = 0.5s
```

Defined in `lib/game/config/difficulty.dart` as a linear interpolation table.

---

## Scoring Formula

```
finalScore = luggageMoney + distanceBonus + comboBonus + powerUpBonus

distanceBonus = distance * 10
comboBonus   = comboCount * 50 * comboMultiplier
powerUpBonus = (doubleMoney ? luggageMoney : 0)
```

---

## Save Data (Local)

Stored via Hive (game data) and SharedPreferences (settings):

```json
{
  "highScore": 10200,
  "cash": 50000,
  "gems": 120,
  "ownedSkins": ["default", "tourist"],
  "equippedSkin": "tourist",
  "unlockedAchievements": ["first_escape"],
  "xp": 450,
  "level": 3,
  "totalRuns": 42,
  "settings": {
    "soundEnabled": true,
    "musicEnabled": true,
    "sensitivity": 1.0
  }
}
```

---

## Ad Integration

- `AdManager` wraps `google_mobile_ads`
- Rewarded ad: Continue, Double Earnings, Bonus Luggage
- Interstitial ad: between game sessions (min interval 60s)
- Ads disabled in test mode automatically

---

## Asset Naming Convention

```
assets/
├── images/
│   ├── characters/
│   │   ├── player_default/
│   │   │   ├── run_0.png ... run_5.png
│   │   │   ├── jump_0.png ... jump_1.png
│   │   │   └── slide_0.png ... slide_1.png
│   │   ├── player_tourist/
│   │   └── ...
│   ├── environment/
│   │   ├── ground.png
│   │   ├── background_city.png
│   │   ├── flood.png
│   │   └── ...
│   ├── obstacles/
│   ├── luggage/
│   ├── power_ups/
│   └── ui/
├── audio/
│   ├── bgm/
│   └── sfx/
└── fonts/
```

---

## Dependencies (pubspec.yaml)

```yaml
dependencies:
  flutter:
    sdk: flutter
  flame:
  flame_audio:
  shared_preferences:
  google_mobile_ads:
  in_app_purchase:
  hive:
  hive_flutter:
```

---

## State Flow

```
MainMenuScreen
    │
    ▼
GameScreen → GameWidget → FlameGame
    │                            │
    │                      ┌─────┴──────┐
    │                      ▼            ▼
    │              Game Over?      Game Over?
    │              No → Continue   Yes → GameOverScreen
    │                                      │
    └──────────────────────────────────────┘
         ┌─────────────┴─────────────┐
         ▼                           ▼
    MainMenuScreen              Play Again
```

---

## Key Design Decisions

1. **No ECS library** — Flame's built-in component system is sufficient for an endless runner. No need for FlameForge or Ash.

2. **Single game file** — `game.dart` extends `FlameGame` and orchestrates systems. Keeps interdependencies explicit.

3. **Overlay HUD** — HUD is a Flutter widget stack on top of `GameWidget`, not Flame components. Easier to style and maintain.

4. **Difficulty as config** — All tuning values live in `lib/game/config/` for quick iteration. No hardcoded magic numbers.

5. **Swipe input** — Use a `GestureDetector` wrapper around `GameWidget`. Converts raw gestures to game actions.
