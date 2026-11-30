---
type: weapon
category: Sin
sin: "Vanity"
virtue_planned: ""
base_item: "golden sword"
command: "kandy:sin/vanity/weapon/give"
source_path: "data/kandy/function/sin/vanity/weapon"
files: 25
lines: 254
tags: [kandy, weapon, sin]
---

# Chronos Stiletto

`data/kandy/function/sin/vanity/weapon/` · **25 functions, 254 lines** · give: `/function kandy:sin/vanity/weapon/give`

**Sin item** of [[Sin of Vanity]]. Base item: golden sword.

Design doc: [[Chronos Stiletto (design)]] (original, before the sin rework)

## What it does

6 attack damage, 1.8 attack speed, +5% speed while held. Charged hits stack a Paradox (max 3) that strikes for 1.5 per stack 3s later, ignoring armor. Right-click: 6s Temporal Anchor; sneak + right-click to rewind there, recover some health and cleanse debuffs (20s cooldown). Critical hits freeze mobs in time for 2s, or heavily slow players for 1s (10s per target). Downside: A rewind leaves you with Weakness I for 3s.

- **Core:** Chronos Core
- **Core recipe:** Recovery Compass center, 4 Clocks on the sides, 4 Amethyst Shards in the corners
- **Unlocks when you get:** Hidden: the Vanity streak (see Sins)
- **Forge with:** Golden Sword + Echo Shard

## How it is wired

- Detected each tick by [[Sin Core]] (`sin/holders`).
- Recharging skills show on the [[HUD Boss Bars]].
- Crafted through [[Crafting and Cores]].

---
Back to [[Home]] · [[Weapons.base]] · [[Sin Core]]
