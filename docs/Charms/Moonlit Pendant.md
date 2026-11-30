---
type: charm
category: Sin
sin: "Melancholy"
virtue_planned: ""
base_item: "charm"
command: "kandy:sin/melancholy/charm/give"
source_path: "data/kandy/function/sin/melancholy/charm"
files: 5
lines: 30
tags: [kandy, charm, sin]
---

# Moonlit Pendant

`data/kandy/function/sin/melancholy/charm/` · **5 functions, 30 lines** · give: `/function kandy:sin/melancholy/charm/give`

**Sin item** of [[Sin of Melancholy]]. Base item: charm.

Design doc: [[Moonlit Pendant (design)]] (original, before the sin rework)

## What it does

At night under open sky: Strength I and Night Vision, plus Speed I on a full moon. Any Overworld night (roof or not): +2 max hearts, which start empty and vanish at dawn. Downside: Slowness I and -10% attack speed in daylight.

- **Core recipe (center / sides / corners):** Phantom Membrane / Iron Ingots / Glowstone Dust
- **Unlocks when you:** Hidden: the Melancholy ritual (see Sins)
- **Forge with:** Firework Star + Nether Star

## How it is wired

- Detected each tick by [[Sin Core]] (`sin/holders`).
- Recharging skills show on the [[HUD Boss Bars]].
- Crafted through [[Crafting and Cores]].

---
Back to [[Home]] · [[Charms.base]] · [[Sin Core]]
