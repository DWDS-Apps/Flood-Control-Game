# Roadmap: Flood Control — Buwaya Escape

> Generated from [PLAN.md](./PLAN.md)

---

## Phase 0: Project Setup

- [ ] Initialize Flutter project with Flame engine
- [ ] Set up folder structure (components, systems, assets, etc.)
- [ ] Configure game loop (60 FPS target)
- [ ] Set up local save system
- [ ] Add AGENTS.md for coding agent instructions
- [ ] Create placeholder assets (colored rectangles for prototyping)

---

## Phase 1: Core Runner

- [ ] Create endless runner ground / lane system
- [ ] Implement player entity with auto-run
- [ ] Implement lane switching (swipe left / right)
- [ ] Implement jump mechanic (swipe up)
- [ ] Implement slide mechanic (swipe down)
- [ ] Add player running animation
- [ ] Add camera follow / world scroll

---

## Phase 2: Flood Mechanic

- [ ] Implement rising flood sprite at bottom of screen
- [ ] Flood chases player at increasing speed
- [ ] Game Over when flood catches player
- [ ] Flood speed scales with time
- [ ] Visual flood warning indicator

---

## Phase 3: Obstacles

- [ ] Obstacle spawn system (random, timed)
- [ ] Obstacle types (small: slow down, large: Game Over)
- [ ] Collision detection (player vs obstacle)
- [ ] Small obstacle: speed penalty
- [ ] Large obstacle: immediate Game Over
- [ ] Obstacle density increases over time
- [ ] Obstacle sprites (trees, cars, barriers, cones, debris, signs, benches, poles)

---

## Phase 4: Luggage & Scoring

- [ ] Luggage entity with random spawn
- [ ] 5 luggage tiers (Small Bag, Backpack, Suitcase, Luxury, Golden)
- [ ] Rare luggage spawn logic
- [ ] Money value per luggage tier
- [ ] Collection animation / feedback
- [ ] HUD: money counter
- [ ] HUD: distance counter
- [ ] Final score calculation (money + distance + combo + power-ups)
- [ ] High score save & display

---

## Phase 5: Combo System

- [ ] Track consecutive luggage pickups
- [ ] Combo multiplier tiers (x2, x3, x5)
- [ ] Reset combo on miss
- [ ] Combo HUD display

---

## Phase 6: Power-ups

### MVP (3)
- [ ] Speed Boost
- [ ] Magnet (attract nearby luggage)
- [ ] Shield (block one collision)

### Post-MVP (3)
- [ ] Double Money
- [ ] Slow Flood
- [ ] Lucky Luggage (rarer spawns)

### Shared
- [ ] Power-up spawn logic
- [ ] Power-up duration timers
- [ ] Visual feedback per power-up

---

## Phase 7: Game Over Flow

- [ ] Game Over screen layout
- [ ] Display stats (distance, money, luggage, combo, final score)
- [ ] New High Score badge
- [ ] Play Again button
- [ ] Home button
- [ ] Watch Ad to Continue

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

- [ ] Cash currency system
- [ ] Gem (premium) currency system
- [ ] Shop UI (skins, cosmetics, animations)
- [ ] Skin purchase flow
- [ ] Skin equipping

---

## Phase 10: Character Skins (MVP — 5)

- [ ] Business Crocodile
- [ ] Tourist
- [ ] Detective
- [ ] Lifeguard
- [ ] Pirate
- [ ] Skin select screen

---

## Phase 11: Progression & XP

- [ ] XP system (earned per run)
- [ ] XP unlocks (skins, hats, animations, trails)
- [ ] Level-up feedback

---

## Phase 12: Audio

- [ ] Background music (fast-paced, energetic)
- [ ] SFX: jump
- [ ] SFX: pickup / cash
- [ ] SFX: splash / flood
- [ ] SFX: collision
- [ ] SFX: explosion
- [ ] SFX: victory
- [ ] Volume settings

---

## Phase 13: UI & Menus

- [ ] Main Menu (Play, Shop, Leaderboards, Settings)
- [ ] Settings screen (sound, sensitivity, etc.)
- [ ] Pause menu
- [ ] Leaderboards screen (local MVP)
- [ ] Achievements screen

---

## Phase 14: Achievements

- [ ] First Escape
- [ ] Rescue 10 Luggage
- [ ] Rescue 100 Luggage
- [ ] Millionaire
- [ ] Combo Master
- [ ] Marathon Runner
- [ ] Flood Survivor
- [ ] Lucky Collector

---

## Phase 15: Environments (Post-MVP)

- [ ] Flooded Downtown
- [ ] Beach Resort
- [ ] Industrial Area
- [ ] Village
- [ ] Airport

---

## Phase 16: Polish & Release

- [ ] Splash screen
- [ ] App icon
- [ ] Android APK build
- [ ] Crash reporting (Firebase Crashlytics)
- [ ] Performance profiling (60 FPS validation)
- [ ] Privacy policy page
- [ ] Content rating questionnaire (Google Play)
- [ ] App store screenshots & feature graphic
- [ ] Play Store listing
- [ ] iOS release prep (future)
