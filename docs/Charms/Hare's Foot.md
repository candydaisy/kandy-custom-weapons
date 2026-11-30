---
type: charm
category: Sin
sin: "Lust"
virtue_planned: ""
base_item: "charm"
command: "kandy:sin/lust/charm/give"
source_path: "data/kandy/function/sin/lust/charm"
files: 10
lines: 48
tags: [kandy, charm, sin]
---

# Hare's Foot

`data/kandy/function/sin/lust/charm/` · **10 functions, 48 lines** · give: `/function kandy:sin/lust/charm/give`

**Sin item** of [[Sin of Lust]]. Base item: charm.

Design doc: [[Hare's Foot (design)]] (original, before the sin rework)

## What it does

Jump Boost I and +10% speed; a sprint-jump gives a 1.5s Speed II burst (4s cooldown). Downside: -2 armor.

- **Core recipe (center / sides / corners):** Rabbit Hide / Carrots / Feathers
- **Unlocks when you:** Get a Rabbit's Foot
- **Forge with:** Rabbit's Foot + Sugar

## How it is wired

- Detected each tick by [[Sin Core]] (`sin/holders`).
- Recharging skills show on the [[HUD Boss Bars]].
- Crafted through [[Crafting and Cores]].

---
Back to [[Home]] · [[Charms.base]] · [[Sin Core]]
