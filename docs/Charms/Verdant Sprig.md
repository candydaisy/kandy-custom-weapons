---
type: charm
category: Sin
sin: "Sloth"
virtue_planned: ""
base_item: "charm"
command: "kandy:sin/sloth/charm/give"
source_path: "data/kandy/function/sin/sloth/charm"
files: 8
lines: 78
tags: [kandy, charm, sin]
---

# Verdant Sprig

`data/kandy/function/sin/sloth/charm/` · **8 functions, 78 lines** · give: `/function kandy:sin/sloth/charm/give`

**Sin item** of [[Sin of Sloth]]. Base item: charm.

Design doc: [[Verdant Sprig (design)]] (original, before the sin rework)

## What it does

Idle: after 2s standing still, Resistance I and 1 HP every 3s (every 2s on grass, moss or leaves under open sky). Sneaking on natural ground gives +50% knockback resistance. Downside: Inertia, after 5s still your first 2s of moving are Slowness II.

- **Core recipe (center / sides / corners):** Moss Block / Oak Saplings / Vines
- **Unlocks when you:** Get Moss or a sapling
- **Forge with:** Stick + Glow Berries

## How it is wired

- Detected each tick by [[Sin Core]] (`sin/holders`).
- Recharging skills show on the [[HUD Boss Bars]].
- Crafted through [[Crafting and Cores]].

---
Back to [[Home]] · [[Charms.base]] · [[Sin Core]]
