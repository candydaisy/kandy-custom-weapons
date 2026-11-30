---
type: charm
category: Sin
sin: "Wrath"
virtue_planned: ""
base_item: "charm"
command: "kandy:sin/wrath/charm/give"
source_path: "data/kandy/function/sin/wrath/charm"
files: 9
lines: 66
tags: [kandy, charm, sin]
---

# Berserker Token

`data/kandy/function/sin/wrath/charm/` · **9 functions, 66 lines** · give: `/function kandy:sin/wrath/charm/give`

**Sin item** of [[Sin of Wrath]]. Base item: charm.

Design doc: [[Berserker Token (design)]] (original, before the sin rework)

## What it does

At 4 hearts or less: 8s Battle Frenzy (Strength I, Speed I, Night Vision); charged hits heal 2 hearts (3s cooldown). Then a 3s Slowness/Weakness crash. Recharges in 60s.

- **Core recipe (center / sides / corners):** Wither Skeleton Skull / Ghast Tears / Redstone Blocks
- **Unlocks when you:** Kill a Wither or drop to 2 hearts
- **Forge with:** Ghast Tear + Enchanted Golden Apple

## How it is wired

- Detected each tick by [[Sin Core]] (`sin/holders`).
- Recharging skills show on the [[HUD Boss Bars]].
- Crafted through [[Crafting and Cores]].

---
Back to [[Home]] · [[Charms.base]] · [[Sin Core]]
