# Roadmap: Flood Control — Buwaya Escape

> Generated from [PLAN.md](./PLAN.md)

---

## Phase 0: Project Setup

- [x] Initialize Flutter project with Flame engine
- [x] Set up folder structure (components, systems, assets, etc.)
- [x] Configure game loop (60 FPS target)
- [x] Set up local save system
- [x] Add AGENTS.md for coding agent instructions
- [x] Create placeholder assets (colored rectangles for prototyping)

---

## Phase 1: Core Runner

- [x] Create endless runner ground / lane system
- [x] Implement player entity with auto-run
- [x] Implement lane switching (swipe left / right)
- [x] Implement jump mechanic (swipe up)
- [x] Implement slide mechanic (swipe down)
- [x] Add player running animation (placeholder rect — no sprites yet)
- [x] Add camera follow / world scroll

---

## Phase 2: Flood Mechanic

- [x] Implement rising flood sprite at bottom of screen
- [x] Flood chases player at increasing speed
- [x] Game Over when flood catches player
- [x] Flood speed scales with time
- [x] Visual flood warning indicator

---

## Phase 3: Obstacles

- [x] Obstacle spawn system (random, timed)
- [x] Obstacle types (small: slow down, large: Game Over)
- [x] Collision detection (player vs obstacle)
- [x] Small obstacle: speed penalty
- [x] Large obstacle: immediate Game Over
- [x] Obstacle density increases over time
- [x] Obstacle sprites (placeholder rectangles used)

---

## Phase 4: Luggage & Scoring

- [x] Luggage entity with random spawn
- [x] 5 luggage tiers (Small Bag, Backpack, Suitcase, Luxury, Golden)
- [x] Rare luggage spawn logic
- [x] Money value per luggage tier
- [x] Collection animation / feedback
- [x] HUD: money counter
- [x] HUD: distance counter
- [x] Final score calculation (money + distance + combo + power-ups)
- [x] High score save & display

---

## Phase 5: Combo System

- [x] Track consecutive luggage pickups
- [x] Combo multiplier tiers (x2, x3, x5)
- [x] Reset combo on miss
- [x] Combo HUD display

---

## Phase 6: Power-ups

### MVP (3)
- [x] Speed Boost
- [x] Magnet (attract nearby luggage)
- [x] Shield (block one collision)

### Post-MVP (3)
- [x] Double Money (enabled, spawns in game)
- [x] Slow Flood (enabled, spawns in game)
- [x] Lucky Luggage (enabled, spawns in game)

### Shared
- [x] Power-up spawn logic
- [x] Power-up duration timers
- [x] Visual feedback per power-up (HUD badges)

---

## Phase 7: Game Over Flow

- [x] Game Over screen layout
- [x] Display stats (distance, money, luggage, combo, final score)
- [x] New High Score badge
- [x] Play Again button
- [x] Home button
- [x] Watch Ad to Continue (simulated via AdService, ready for real ads)

---

## Phase 8: Monetization & Ads

- [ ] Integrate rewarded ads (continue, double earnings, bonus luggage)
- [ ] Integrate interstitial ads (between runs)
- [ ] In-app purchase: Remove Ads
- [ ] In-app purchase: Gem Packs
- [ ] In-app purchase: Skin Packs
- [ ] In-app purchase: Starter Bundle

---

## Phase 9: Economy & Shop

- [x] Cash currency system
- [x] Gem (premium) currency system
- [x] Shop UI (skins, cosmetics, animations)
- [x] Skin purchase flow (buy with cash/gems)
- [x] Skin equipping

---

## Phase 10: Character Skins (MVP — 5)

- [x] Business Crocodile (default skin)
- [x] Tourist ($500, level 2)
- [x] Detective ($1500, level 3)
- [x] Lifeguard ($3000, level 5)
- [x] Pirate ($5000, level 8)
- [x] Skin select screen (Shop screen with equip flow)

---

## Phase 11: Progression & XP

- [x] XP system (earned per run)
- [x] XP unlocks (level-gated skins in shop)
- [x] Level-up feedback

---

## Phase 12: Audio

- [x] Audio manager shell (playSfx/playBgm with volume gates)
- [ ] Background music (fast-paced, energetic) — needs asset files
- [ ] SFX: jump — needs asset files
- [ ] SFX: pickup / cash — needs asset files
- [ ] SFX: splash / flood — needs asset files
- [ ] SFX: collision — needs asset files
- [ ] SFX: explosion — needs asset files
- [ ] SFX: victory — needs asset files
- [x] Volume settings (sound/music toggles in Settings)

---

## Phase 13: UI & Menus

- [x] Main Menu (Play, Shop, Leaderboards, Settings)
- [x] Settings screen (sound, music toggles)
- [x] Pause menu
- [x] Leaderboards screen (local stats)
- [x] Achievements screen

---

## Phase 14: Achievements

- [x] First Escape
- [x] Rescue 10 Luggage
- [x] Rescue 100 Luggage
- [x] Millionaire
- [x] Combo Master
- [x] Marathon Runner
- [x] Flood Survivor
- [x] Lucky Collector

---

## Phase 15: Environments (Post-MVP)

- [ ] Flooded Downtown
- [ ] Beach Resort
- [ ] Industrial Area
- [ ] Village
- [ ] Airport

---

## Phase 16: Polish & Release

- [x] Splash screen
- [ ] App icon
- [x] Android APK build
- [ ] Crash reporting (Firebase Crashlytics)
- [ ] Performance profiling (60 FPS validation)
- [ ] Privacy policy page
- [ ] Content rating questionnaire (Google Play)
- [ ] App store screenshots & feature graphic
- [ ] Play Store listing
- [ ] iOS release prep (future)
