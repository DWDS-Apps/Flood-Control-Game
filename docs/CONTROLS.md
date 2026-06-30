# Controls — Flood Control: Buwaya Escape

> Finalized input handling spec.

---

## Decision

**Option A (Swipe)** is the primary control scheme per PLAN.md.

Option B (Drag + Tap) is not implemented in MVP.

---

## Gesture Map

| Gesture | Action | Implementation |
|---------|--------|---------------|
| Swipe Left | Move one lane left | `GestureDetector.onHorizontalDragUpdate` — track delta X |
| Swipe Right | Move one lane right | Same handler, opposite direction |
| Swipe Up | Jump | `GestureDetector.onVerticalDragUpdate` — track delta Y |
| Swipe Down | Slide | Same handler as jump, opposite direction |

---

## Thresholds

| Parameter | Value |
|-----------|-------|
| Min swipe distance | 30px (prevents accidental triggers) |
| Swipe detection window | 300ms from touch start |
| Max simultaneous touches | 1 (one-handed play) |
| Lane switch cooldown | 150ms (prevents rapid flickering) |

---

## Input Pipeline

```
Touch down
  └─ record start position & timestamp
Touch move
  └─ calculate delta from start
      ├─ deltaX > 30  →  lane switch (left/right)
      └─ deltaY > 30  →  jump or slide
Touch up
  └─ reset tracking
```

---

## GestureDetector Setup

```dart
GestureDetector(
  onVerticalDragUpdate: (details) {
    if (details.delta.dy < -threshold) player.jump();
    if (details.delta.dy > threshold) player.slide();
  },
  onHorizontalDragUpdate: (details) {
    if (details.delta.dx > threshold) player.moveRight();
    if (details.delta.dx < -threshold) player.moveLeft();
  },
  child: GameWidget(game: game),
)
```

---

## Edge Cases

- **Double swipe** — cooldown prevents jitter; queue a single pending action
- **Swipe during jump** — lane switch is allowed mid-air; jump + slide is ignored
- **Swipe during slide** — lane switch is allowed; slide + jump is ignored
- **Tap (no swipe)** — ignored during gameplay (no tap-to-interact in MVP)
- **Pause** — dedicated pause button on HUD (not gesture-based)
