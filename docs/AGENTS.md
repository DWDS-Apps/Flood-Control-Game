# AGENTS — Flood Control: Buwaya Escape

> Instructions for AI coding agents working on this project.

---

## Project Context

- **Engine:** Flutter + Flame Engine
- **Platform:** Android (MVP), iOS (future)
- **Theme:** Endless runner — crocodile-headed character escaping a flood while collecting luggage
- **Resolution:** 400×720 portrait (9:16)

---

## Folder Structure

All game code lives in `lib/`. See `docs/ARCHITECTURE.md` for full layout.

Key directories:
- `lib/game/` — Flame game loop, components, systems, configs
- `lib/screens/` — Flutter screens (menu, shop, settings, etc.)
- `lib/widgets/` — HUD and reusable UI widgets
- `lib/models/` — Data models (player data, skins, achievements)
- `lib/data/` — Save/load and shop catalog
- `lib/audio/` — BGM/SFX management

---

## Coding Conventions

- **State management:** Flame Game loop + ChangeNotifier for Flutter screens
- **No ECS library** — use Flame's built-in `Component` system
- **HUD** — Flutter widgets overlaid on `GameWidget`, not Flame components
- **Config** — all tuning values in `lib/game/config/` (no magic numbers)
- **Swipe input** — `GestureDetector` wrapping `GameWidget`
- **Naming:** `snake_case` for files, `camelCase` for variables/functions, `PascalCase` for classes

---

## Commands

| Command | Description |
|---------|-------------|
| `flutter run` | Run on connected device/emulator |
| `flutter test` | Run unit & widget tests |
| `flutter build apk` | Build Android release APK |
| `dart format .` | Format all Dart code |
| `dart analyze .` | Static analysis / lint |

---

## Reading Docs First

Before writing any code, read the relevant doc:

1. **PLAN.md** — game design, mechanics, features
2. **ARCHITECTURE.md** — folder structure, component design, systems
3. **ASSETS.md** — sprite sizes, naming, animation frames
4. **CONTROLS.md** — input handling (swipe gestures)
5. **ROADMAP.md** — current phase and what to build next

Always check ROADMAP.md to see what phase is active before starting work.

---

## Asset Placeholder Rule

If real art assets don't exist yet, use colored rectangles (`Paint()..color = ...`) for prototyping. Never block development waiting for art.

---

## Save System

- Use **Hive** for game data (cash, gems, skins, high scores, XP)
- Use **SharedPreferences** for settings (sound, music, sensitivity)
- Save after every run ends; no auto-save during gameplay

---

## Commit Style

- Concise, lowercase, no period
- Prefix with component: `player: fix lane switch animation`, `flood: adjust speed curve`
- One logical change per commit
- Do NOT commit unless explicitly asked
