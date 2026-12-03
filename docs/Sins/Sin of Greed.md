---
type: sin
sin: Greed
hidden: false
weapon: "[[Chainwarden Arbalest]]"
charm: "[[Plunderer's Coin]]"
source_path: data/kandy/function/sin/greed
lines: 397
tags:
  - kandy
  - sin
---

# Sin of Greed

`data/kandy/function/sin/greed/` · weapon 28 functions / 259 lines · charm 17 functions / 138 lines

Weapon: [[Chainwarden Arbalest]] · Charm: [[Plunderer's Coin]]

## Mechanics

- **Pilfer:** bolt hits steal a level from players (you get it); mobs drop an extra XP orb.
- **Momentum:** Grapple and Reel launch you with real momentum through the hidden `kandy:chain_momentum` enchantment (vanilla `apply_impulse`), because commands can't set a player's motion. A Reeled creature with less health than you is thrown at you instead.
- **Can't Let Go:** putting the arbalest away (out of both hands) while Tethered snaps the chain and doubles the cooldown.
- **Gilded Weight** (Plunderer's Coin, replaces its hunger cost): -5% speed for every 64 gold, emeralds, diamonds or netherite you carry (blocks count 9, nuggets 1/9), up to -25%.
- **Compound Interest** (set bonus, arbalest in either hand): creatures you Tethered always drop their loot twice when you kill them, and a reeled player pays one more level.
- **Tiers:** tier 2 after 15 Reels, tier 3 after 25 kills on creatures you Tethered (counted while the arbalest is in your main hand). Tier 2 Tethers last 6s and Pilfer takes 2 levels. Tier 3 also chains each Tether to a second creature within 4 blocks, but Gilded Weight can reach -35%.

## Shared rules

- Cooldown, tier and deed bookkeeping: [[Sin Core]], [[Tiers and Deeds]].
- Two different sin charms cancel each other: [[Quarrel and Atonement]].

---
Back to [[Home]] · [[Seven Sins (design)]] · [[Sins.base]] · [[Sin Map.canvas]]
