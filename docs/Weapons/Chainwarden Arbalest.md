---
type: weapon
category: Sin
sin: "Greed"
virtue: ""
base_item: "crossbow"
command: "kandy:sin/greed/weapon/give"
source_path: "data/kandy/function/sin/greed/weapon"
files: 26
lines: 246
tags: [kandy, weapon, sin]
---

# Chainwarden Arbalest

`data/kandy/function/sin/greed/weapon/` · **26 functions, 246 lines** · give: `/function kandy:sin/greed/weapon/give`

**Sin item** of [[Sin of Greed]]. Base item: crossbow.

Design doc: [[Chainwarden Arbalest (design)]] (original, before the sin rework)

## What it does

Bolts Shackle what they hit (Slowness I 2s). A bolt that hits a creature Tethers it for 4s (10s cooldown, from when the Tether ends); Sneak while Tethered to Reel: a creature with less health than you is thrown at you; otherwise (and always against players) you are flung at it, with no fall damage until you land. With no Tether up and the arbalest in hand, Sneak within 3s of your bolt sticking in a block to Grapple: you are flung at it with real momentum (up to 30 blocks, 8s cooldown). Downside: -15% movement speed while a Tether is up.

- **Core:** Chain Core
- **Core recipe:** Lodestone center, 4 Iron Chains on the sides, 4 Tripwire Hooks in the corners
- **Unlocks when you get:** Killing a Pillager or getting a Lodestone
- **Forge with:** Crossbow + Lead

## How it is wired

- Detected each tick by [[Sin Core]] (`sin/holders`).
- Recharging skills show on the [[HUD Boss Bars]].
- Crafted through [[Crafting and Cores]].

---
Back to [[Home]] · [[Weapons.base]] · [[Sin Core]]
