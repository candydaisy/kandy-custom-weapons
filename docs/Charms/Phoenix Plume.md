---
type: charm
category: Sin
sin: "Pride"
virtue_planned: ""
base_item: "charm"
command: "kandy:sin/pride/charm/give"
source_path: "data/kandy/function/sin/pride/charm"
files: 6
lines: 51
tags: [kandy, charm, sin]
---

# Phoenix Plume

`data/kandy/function/sin/pride/charm/` · **6 functions, 51 lines** · give: `/function kandy:sin/pride/charm/give`

**Sin item** of [[Sin of Pride]]. Base item: charm.

Design doc: [[Phoenix Plume (design)]] (original, before the sin rework)

## What it does

At 2 hearts or less: Rebirth - Regeneration III 4s, Absorption II 8s, Fire Resistance 8s and a 4-damage ring of fire (5 min cooldown). Downside: -2 max hearts for 60s afterwards.

- **Core recipe (center / sides / corners):** Totem of Undying / Blaze Rods / Gold Blocks
- **Unlocks when you:** Use a Totem of Undying
- **Forge with:** Blaze Powder + Golden Apple

## How it is wired

- Detected each tick by [[Sin Core]] (`sin/holders`).
- Recharging skills show on the [[HUD Boss Bars]].
- Crafted through [[Crafting and Cores]].

---
Back to [[Home]] · [[Charms.base]] · [[Sin Core]]
