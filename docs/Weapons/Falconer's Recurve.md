---
type: weapon
category: Sin
sin: "Envy"
virtue_planned: ""
base_item: "bow"
command: "kandy:sin/envy/weapon/give"
source_path: "data/kandy/function/sin/envy/weapon"
files: 23
lines: 242
tags: [kandy, weapon, sin]
---

# Falconer's Recurve

`data/kandy/function/sin/envy/weapon/` · **23 functions, 242 lines** · give: `/function kandy:sin/envy/weapon/give`

**Sin item** of [[Sin of Envy]]. Base item: bow.

Design doc: [[Falconer's Recurve (design)]] (original, before the sin rework)

## What it does

Keep your crosshair on a creature for 0.75s while drawing to Lock On (it glows; the lock lasts 8s and each homing shot refreshes it). Full-draw arrows fired while locked curve toward the target for 15% less damage. Sneak + full draw: Falcon Volley, 3 extra homing spectral arrows (14s cooldown). Downside: while a lock is up you have Darkness and Slowness II, and locking onto a player makes you glow for 3s.

- **Core:** Falcon Core
- **Core recipe:** Spyglass center, 4 Arrows on the sides, 4 Feathers in the corners
- **Unlocks when you get:** Killing a Phantom or getting a Spyglass
- **Forge with:** Bow + Phantom Membrane

## How it is wired

- Detected each tick by [[Sin Core]] (`sin/holders`).
- Recharging skills show on the [[HUD Boss Bars]].
- Crafted through [[Crafting and Cores]].

---
Back to [[Home]] · [[Weapons.base]] · [[Sin Core]]
