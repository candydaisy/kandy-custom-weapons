---
type: sin
sin: Gluttony
hidden: false
weapon: "[[Dagger of Lingering Souls]]"
charm: "[[Hearthstone]]"
source_path: "data/kandy/function/sin/gluttony"
lines: 633
tags: [kandy, sin]
---

# Sin of Gluttony

`data/kandy/function/sin/gluttony/` · weapon 22 functions / 164 lines · charm 9 functions / 469 lines

Weapon: [[Dagger of Lingering Souls]] · Charm: [[Hearthstone]]

## Mechanics

- **Devour** (right-click the dagger): every echo you left on creatures within 6 blocks goes off at once (3 damage each, armor-piercing), and each one eaten gives +1 hunger. 15s cooldown, and no cooldown if there was nothing to eat.
- **Insatiable:** each echo that lands still costs half a hunger point.
- **Hearty Meals** (Hearthstone, buffed): eating any food gives +4 hunger, +8 saturation and Regeneration I for 5s (it used to be about +2 hunger).
- **Feast** (set bonus): each kill gives +1 max heart for 45s (max 4, lost on death), and Devour also gives a little Saturation.
- **Tiers:** tier 2 after 15 Devours, tier 3 after 25 kills by echoes or Devour (with the dagger in your main hand). Tier 2 echoes deal 4 and stack to 5. Tier 3 Soul Spread reaches 8 blocks and Devour heals about 1 HP per echo, but each echo costs a whole hunger point.
- Daggers made before the rework get Devour the first time you hold them.

## Shared rules

- Cooldown, tier and deed bookkeeping: [[Sin Core]], [[Tiers and Deeds]].
- Two different sin charms cancel each other: [[Quarrel and Atonement]].

---
Back to [[Home]] · [[Seven Sins (design)]] · [[Sins.base]] · [[Sin Map.canvas]]
