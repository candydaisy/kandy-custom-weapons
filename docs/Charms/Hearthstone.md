---
type: charm
category: Sin
sin: "Gluttony"
virtue_planned: ""
base_item: "charm"
command: "kandy:sin/gluttony/charm/give"
source_path: "data/kandy/function/sin/gluttony/charm"
files: 9
lines: 469
tags: [kandy, charm, sin]
---

# Hearthstone

`data/kandy/function/sin/gluttony/charm/` · **9 functions, 469 lines** · give: `/function kandy:sin/gluttony/charm/give`

**Sin item** of [[Sin of Gluttony]]. Base item: charm.

Design doc: [[Hearthstone (design)]] (original, before the sin rework)

## What it does

Eating any food gives +4 hunger, +8 saturation and Regeneration I for 5s; near a lit campfire, furnace or smoker you get Regeneration I. Downside: hunger drains ~20% faster.

- **Core recipe (center / sides / corners):** Campfire / Coal Blocks / Bread
- **Unlocks when you:** Get cooked food
- **Forge with:** Charcoal + Baked Potato

## How it is wired

- Detected each tick by [[Sin Core]] (`sin/holders`).
- Recharging skills show on the [[HUD Boss Bars]].
- Crafted through [[Crafting and Cores]].

---
Back to [[Home]] · [[Charms.base]] · [[Sin Core]]
