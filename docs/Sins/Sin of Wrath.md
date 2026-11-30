---
type: sin
sin: Wrath
hidden: false
weapon: "[[Pyroclast Cleaver]]"
charm: "[[Berserker Token]]"
source_path: "data/kandy/function/sin/wrath"
lines: 231
tags: [kandy, sin]
---

# Sin of Wrath

`data/kandy/function/sin/wrath/` · weapon 17 functions / 165 lines · charm 9 functions / 66 lines

Weapon: [[Pyroclast Cleaver]] · Charm: [[Berserker Token]]

## Mechanics

- **Blind Fury** (set bonus): taking damage gives +5% Heat (reaching 100% starts Overdrive), and Battle Frenzy instantly starts Overdrive.
- **Tiers** are earned by indulging the sin, and progress is stored on the cleaver itself (your action bar shows it). Tier 2 comes after 10 Overdrives, tier 3 after 30 kills made during Overdrive at tier 2. Operators can skip ahead with `/function kandy:sin/wrath/weapon/give_tier {tier:2}`. Tier 2 makes Overdrive last 8s and eruptions deal 5. Tier 3 also chains each eruption to the nearest other creature within 4 blocks, but Overheat lasts 6s and sets you on fire.

## Shared rules

- Cooldown, tier and deed bookkeeping: [[Sin Core]], [[Tiers and Deeds]].
- Two different sin charms cancel each other: [[Quarrel and Atonement]].

---
Back to [[Home]] · [[Seven Sins (design)]] · [[Sins.base]] · [[Sin Map.canvas]]
