---
type: weapon
category: Sin
sin: "Pride"
virtue_planned: ""
base_item: "netherite spear"
command: "kandy:sin/pride/weapon/give"
source_path: "data/kandy/function/sin/pride/weapon"
files: 22
lines: 207
tags: [kandy, weapon, sin]
---

# Dragoon's Wyrmspear

`data/kandy/function/sin/pride/weapon/` · **22 functions, 207 lines** · give: `/function kandy:sin/pride/weapon/give`

**Sin item** of [[Sin of Pride]]. Base item: netherite spear.

Design doc: [[Dragoon's Wyrmspear (design)]] (original, before the sin rework)

## What it does

6 attack damage (+1 over netherite). Jabs on the same target within 2s stack Puncture: +1 damage per stack on your next jabs (max 3). Hits during a held charge Skewer: -15% armor and Slowness II for 3s. Sneak + Jump: Dragoon Leap (about 5 blocks, no fall damage); keep holding Sneak (or press it again) once you stop rising to Dive, landing for 6 damage within 3 blocks (23s cooldown from landing). Downside: Slowness III for 2s after a Dive.

- **Core:** Wyrm Core
- **Core recipe:** Dragon's Breath center, 4 Phantom Membranes on the sides, 4 End Rods in the corners
- **Unlocks when you get:** Getting any Spear or entering the End
- **Forge with:** Netherite Spear + Shulker Shell

## How it is wired

- Detected each tick by [[Sin Core]] (`sin/holders`).
- Recharging skills show on the [[HUD Boss Bars]].
- Crafted through [[Crafting and Cores]].

---
Back to [[Home]] · [[Weapons.base]] · [[Sin Core]]
