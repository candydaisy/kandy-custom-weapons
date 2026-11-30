---
type: weapon
category: Sin
sin: "Sloth"
virtue_planned: ""
base_item: "shield"
command: "kandy:sin/sloth/weapon/give"
source_path: "data/kandy/function/sin/sloth/weapon"
files: 18
lines: 209
tags: [kandy, weapon, sin]
---

# Abyssal Bulwark

`data/kandy/function/sin/sloth/weapon/` · **18 functions, 209 lines** · give: `/function kandy:sin/sloth/weapon/give`

**Sin item** of [[Sin of Sloth]]. Base item: shield.

Design doc: [[Abyssal Bulwark (design)]] (original, before the sin rework)

## What it does

Works in either hand: +0.25 knockback resistance, +2 armor toughness, axes disable it for half as long. Blocking stores Abyssal Pressure (max 5, fades after 10s) and gives Resistance I (II at 4+). Tap Sneak just before a blocked melee hit to Parry: the attacker gets Slowness IV + Weakness II for 2s, +3 Pressure (4s cooldown). Sneak + Jump: Tidal Surge cone up to 7 blocks, 4/7/10 damage by charges, plus Slowness II and Mining Fatigue II for 4s (players are also lifted briefly) (8s cooldown). Downside: Heavy: -10% movement speed while held in either hand, and Tidal Surge's recoil gives you Slowness II for 2s.

- **Core:** Abyssal Core
- **Core recipe:** Sponge center, 4 Dark Prismarine on the sides, 4 Prismarine Crystals in the corners
- **Unlocks when you get:** Killing an Elder Guardian or getting Dark Prismarine
- **Forge with:** Shield + Heart of the Sea

## How it is wired

- Detected each tick by [[Sin Core]] (`sin/holders`).
- Recharging skills show on the [[HUD Boss Bars]].
- Crafted through [[Crafting and Cores]].

---
Back to [[Home]] · [[Weapons.base]] · [[Sin Core]]
