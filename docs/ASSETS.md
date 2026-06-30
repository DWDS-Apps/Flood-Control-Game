# Assets: Flood Control — Buwaya Escape

> Spec sheet for all art, audio, and font assets required by the game.

---

## Global Rules

| Property | Value |
|----------|-------|
| Pixel art scale | 1x = 16×16 base, rendered at 4× (64×64 logical) |
| Format (sprites) | PNG — indexed or RGBA with transparency |
| Format (UI) | PNG — RGBA |
| Format (audio) | MP3 (music), OGG / WAV (SFX) |
| Framerate | 60 FPS (game), 12 FPS (sprite animation playback) |
| Orientation | Sprites face RIGHT by default (flip via code for left) |
| Color space | sRGB |
| Max texture size | 2048×2048 (spritesheet) |

---

## Coordinate System

- Game resolution: **400×720** (portrait, 9:16 ratio)
- 3 lanes: left (x=66), center (x=200), right (x=334)
- Ground Y: **620** (bottom of running surface)
- Player standing Y (feet): **540**
- Flood starts at Y: **720** (off-screen bottom), rises upward

---

## Lane Reference Grid

```
  ┌──────┬──────┬──────┐
  │  66  │ 200  │ 334  │  ← center X per lane
  │ L    │ C    │ R    │
  │      │      │      │
  │      │      │      │
  └──────┴──────┴──────┘
  ↑                    ↑
  0                  400
```

All obstacles and luggage snap to these X centers.

---

## Player Character

### Base Spritesheet

| Animation | Frames | Size (each) | Notes |
|-----------|--------|-------------|-------|
| `idle` | 2 | 64×64 | Slight bounce, holding luggage |
| `run` | 6 | 64×64 | Full run cycle, arms pumping |
| `jump` | 3 | 64×64 | Takeoff → peak → landing |
| `slide` | 2 | 64×48 | Crouch slide (shorter height) |
| `hit` | 2 | 64×64 | Stumble backward |
| `victory` | 4 | 64×64 | Celebration dance |

### Skin Variants (each repeats the same frames)

| Skin | Palette / Theme |
|------|-----------------|
| `default` | Green croc head, blue shirt, brown pants |
| `tourist` | Hawaiian shirt, straw hat, sunglasses |
| `detective` | Trench coat, fedora, magnifying glass |
| `lifeguard` | Red swim trunks, whistle, sunglasses |
| `pirate` | Eye patch, pirate hat, striped shirt |
| `ninja` | Black suit, mask, katana |
| `construction` | Orange vest, hard hat, tool belt |
| `billionaire` | Suit, tie, gold watch, top hat |

> Each skin folder: `assets/images/characters/player_{skin_name}/`

---

## Luggage Sprites

| Type | Size | Spawn Weight | Visual |
|------|------|-------------|--------|
| `small_bag` | 32×24 | 35% | Small duffel, brown |
| `backpack` | 40×48 | 25% | School backpack, blue |
| `suitcase` | 48×40 | 20% | Rolling suitcase, red |
| `luxury` | 48×52 | 15% | Leather briefcase, gold trim |
| `golden` | 52×52 | 5% | Solid gold, sparkle overlay |

Each luggage gets **1 idle frame** (resting) and **2 pickup frames** (pop open / burst with coins).

Path: `assets/images/luggage/{type}.png` and `assets/images/luggage/{type}_pickup.png` (spritesheet strip).

---

## Flood Sprite

| Asset | Size | Notes |
|-------|------|-------|
| `flood.png` | 400×128 | Full-width water tile with wave animation |
| `flood_warning.png` | 400×64 | Semi-transparent red overlay, shown when flood is close |

2-frame wave animation cycled at 4 FPS.

Path: `assets/images/environment/flood.png`

---

## Obstacle Sprites

| Type | Category | Size | Notes |
|------|----------|------|-------|
| `tree.png` | large | 48×80 | Fallen tree trunk |
| `car.png` | large | 64×48 | Floating car (top-down angled) |
| `barrier.png` | small | 24×40 | Traffic barrier |
| `cone.png` | small | 24×48 | Construction cone |
| `debris.png` | small | 32×32 | Rubble / trash pile |
| `sign.png` | small | 24×56 | Street sign |
| `bench.png` | small | 48×28 | Park bench (low profile) |
| `pole.png` | large | 16×72 | Utility pole (narrow but tall) |

Path: `assets/images/obstacles/{name}.png`

---

## Power-Up Sprites

| Type | Size | Color | Shape |
|------|------|-------|-------|
| `speed_boost` | 32×32 | Yellow | Lightning bolt icon |
| `magnet` | 32×32 | Purple | Magnet icon with pull lines |
| `shield` | 32×32 | Blue | Shield with star |
| `double_money` | 32×32 | Green | Dollar sign with x2 |
| `slow_flood` | 32×32 | Cyan | Water drop with slowdown arrows |
| `lucky_luggage` | 32×32 | Gold | Clover / lucky icon |

Path: `assets/images/power_ups/{type}.png`

---

## Environment / Background

| Asset | Size | Notes |
|------|------|-------|
| `background_city.png` | 400×720 | Far background — skyline (parallax layer 1) |
| `background_city_buildings.png` | 400×720 | Mid-ground buildings (parallax layer 2) |
| `ground.png` | 400×64 | Road / sidewalk repeating tile |
| `ground_lane_markers.png` | 400×64 | Lane divider overlay (semi-transparent) |

Parallax layers scroll at:
- Layer 1 (sky): **0.1×** player speed
- Layer 2 (buildings): **0.3×** player speed
- Ground: **1.0×** player speed

---

## UI Assets

| Asset | Size | Notes |
|-------|------|-------|
| `btn_play.png` | 200×64 | Main menu Play button |
| `btn_shop.png` | 64×64 | Shop icon |
| `btn_settings.png` | 64×64 | Gear icon |
| `btn_pause.png` | 48×48 | Pause icon (HUD) |
| `btn_play_again.png` | 200×64 | Game Over replay button |
| `btn_home.png` | 64×64 | Home button |
| `btn_ad.png` | 200×64 | Watch ad button |
| `logo.png` | 320×120 | Game title logo |
| `icon_coin.png` | 24×24 | Money icon (HUD) |
| `icon_gem.png` | 24×24 | Gem icon (HUD) |
| `icon_distance.png` | 24×24 | Distance icon (HUD) |
| `icon_combo.png` | 24×24 | Combo flame icon |
| `high_score_badge.png` | 120×32 | New High Score badge |
| `progress_bar_bg.png` | 200×16 | XP bar background |
| `progress_bar_fill.png` | 200×16 | XP bar fill (green) |

Path: `assets/images/ui/{name}.png`

---

## Audio Assets

### Background Music

| File | Duration | Tempo | Mood |
|------|----------|-------|------|
| `bgm_gameplay.mp3` | ~60s loop | 140 BPM | Energetic, electronic |
| `bgm_menu.mp3` | ~30s loop | 90 BPM | Chill, upbeat |

Path: `assets/audio/bgm/{file}`

### Sound Effects

| File | Format | Duration | Notes |
|------|--------|----------|-------|
| `sfx_jump.wav` | WAV | ~0.2s | Quick upward whoosh |
| `sfx_slide.wav` | WAV | ~0.3s | Scuff / slide sound |
| `sfx_pickup.wav` | WAV | ~0.3s | Ding / coin collect |
| `sfx_cash.wav` | WAV | ~0.5s | Cash register cha-ching |
| `sfx_combo.wav` | WAV | ~0.4s | Ascending chime |
| `sfx_splash.wav` | WAV | ~0.3s | Water splash |
| `sfx_flood_roar.wav` | WAV | ~1.0s | Flood surge warning |
| `sfx_hit.wav` | WAV | ~0.3s | Thud / collision |
| `sfx_game_over.wav` | WAV | ~1.0s | Descending sad tone |
| `sfx_power_up.wav` | WAV | ~0.5s | Sparkle / power-up activation |
| `sfx_explosion.wav` | WAV | ~0.5s | Explosion / large obstacle break |
| `sfx_button.wav` | WAV | ~0.15s | UI button tap |
| `sfx_victory.wav` | WAV | ~0.8s | Fanfare / triumph |
| `sfx_counting.wav` | WAV | ~0.5s | Score counting tick |

Path: `assets/audio/sfx/{file}`

---

## Fonts

| File | Weight | Use |
|------|--------|-----|
| `Bouncy-Bold.ttf` | Bold | Score numbers, HUD values |
| `Bouncy-Regular.ttf` | Regular | Buttons, labels, menus |

> Bouncy is a rounded sans-serif friendly for cartoon games.
> Fallback: `GoogleFonts.bubblegumSans()` or `SupermercadoOne`.

Path: `assets/fonts/{file}`

---

## Spritesheet Packaging (Production)

For release build, individual frames should be packed into spritesheets:

| Spritesheet | Content | Max Size |
|-------------|---------|----------|
| `player_default.png` | All animations for default skin | 512×512 |
| `player_tourist.png` | All animations for tourist skin | 512×512 |
| `obstacles.png` | All obstacle types | 256×256 |
| `luggage.png` | All luggage + pickup frames | 256×256 |
| `power_ups.png` | All power-ups | 256×128 |
| `ui_elements.png` | All UI buttons & icons | 512×512 |

Development can use individual frame files; packaging to spritesheets happens before release.

---

## Tooling Recommendations

| Tool | Purpose |
|------|---------|
| Aseprite | Pixel art sprites & animations |
| Inkscape | Vector UI elements (export to PNG) |
| Audacity / sfxr | Sound effect creation |
| LMMS / Bosca Ceoil | Music composition |
| TexturePacker | Spritesheet packing |
| flutter_gen | Type-safe asset references in code |
