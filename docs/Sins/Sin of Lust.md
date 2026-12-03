---
type: sin
sin: Lust
hidden: false
weapon: "[[Blood Pact Blade]]"
charm: "[[Hare's Foot]]"
source_path: "data/kandy/function/sin/lust"
lines: 239
tags: [kandy, sin]
---

# Sin of Lust

`data/kandy/function/sin/lust/` · weapon 25 functions / 191 lines · charm 10 functions / 48 lines

Weapon: [[Blood Pact Blade]] · Charm: [[Hare's Foot]]

## Mechanics

- **Desire** (Swiftwind's old Momentum): running builds it, 0–1000, and it drains 11 a tick. "Running" is your speed, not the sprint flag: while the blade is carried, walked distance counts too when you move 25+ cm a tick (a sprint is ~28, a walk ~21.6). For 0.5s after a charged hit Desire doesn't drain and any movement counts, so a sprint-hit no longer breaks the chase. With the blade in hand: +1 reach at 500, Speed I at 1000. Taking a hit cools it by 250.
- **Embrace** (right-click the blade): lunge at the creature you're looking at, up to 6 blocks, for 500 Desire; landing it deals 4 damage and throws everything within a few blocks of you (players too) with the hidden `kandy:lust_embrace` enchantment's explosion: no damage, no blocks touched, you aren't pushed. Strength steps up with the Desire you had: knockback ×2 / ×3 / ×4 at 500 / 750 / 1000. 12s cooldown.
- **Obsession:** the bleed at 2 hearts or less, with charged hits healing 2 hearts only while you bleed.
- **Bared** (Hare's Foot): its -2 armor.
- **Fever** (set bonus): Hare's Foot's sprint-jump burst also gives 250 Desire, and an Embrace made at full Desire starts no cooldown.
- **Tiers:** tier 2 after 10 Embraces that land, tier 3 after 15 kills while bleeding. Tier 2 Embraces reach 8 blocks and bleed-heals add a burst of Regeneration (about 1.5 hearts more). Tier 3 Embraces give Weakness I for 3s, but you start bleeding at 3 hearts.
- Blood Pact Blades made before the rework get Embrace the first time you hold them.

## Shared rules

- Cooldown, tier and deed bookkeeping: [[Sin Core]], [[Tiers and Deeds]].
- Two different sin charms cancel each other: [[Quarrel and Atonement]].

---
Back to [[Home]] · [[Seven Sins (design)]] · [[Sins.base]] · [[Sin Map.canvas]]
