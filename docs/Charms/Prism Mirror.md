---
type: charm
category: Sin
sin: "Vanity"
virtue_planned: ""
base_item: "charm"
command: "kandy:sin/vanity/charm/give"
source_path: "data/kandy/function/sin/vanity/charm"
files: 10
lines: 64
tags: [kandy, charm, sin]
---

# Prism Mirror

`data/kandy/function/sin/vanity/charm/` · **10 functions, 64 lines** · give: `/function kandy:sin/vanity/charm/give`

**Sin item** of [[Sin of Vanity]]. Base item: charm.

Design doc: [[Prism Mirror (design)]] (original, before the sin rework)

## What it does

Projectiles that hit you reflect 30% of their damage at the shooter; every 15s one projectile hit is healed straight back. Downside: melee hits deal +1 damage to you.

- **Core recipe (center / sides / corners):** Glass / Quartz Blocks / Amethyst Shards
- **Unlocks when you:** Hidden: the Vanity streak (see Sins)
- **Forge with:** Nether Quartz + Glass Pane

## How it is wired

- Detected each tick by [[Sin Core]] (`sin/holders`).
- Recharging skills show on the [[HUD Boss Bars]].
- Crafted through [[Crafting and Cores]].

---
Back to [[Home]] · [[Charms.base]] · [[Sin Core]]
