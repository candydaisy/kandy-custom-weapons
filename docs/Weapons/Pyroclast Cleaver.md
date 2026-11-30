---
type: weapon
category: Sin
sin: "Wrath"
virtue_planned: ""
base_item: "netherite axe"
command: "kandy:sin/wrath/weapon/give"
source_path: "data/kandy/function/sin/wrath/weapon"
files: 17
lines: 165
tags: [kandy, weapon, sin]
---

# Pyroclast Cleaver

`data/kandy/function/sin/wrath/weapon/` · **17 functions, 165 lines** · give: `/function kandy:sin/wrath/weapon/give`

**Sin item** of [[Sin of Wrath]]. Base item: netherite axe.

Design doc: [[Pyroclast Cleaver (design)]] (original, before the sin rework)

## What it does

10 attack damage, 0.9 attack speed, disables shields for 6s, Fire Resistance while held. Charged hits build Heat (+10% per hit; it doesn't cool down) and deal +1 fire damage (+2 at 50%+ Heat). At 100% Heat: 6s of Overdrive — Speed, +3 fire damage, swings cleave everything in front, and every hit erupts for 4 damage around the target and sets the floor alight. Sneak + jump-attack: Magma Fissure (10s cooldown) tears 10 blocks of ground ahead, dealing 8 damage, launching and melting armor (-20% for 5s); spends 50% Heat for double damage. Downside: When Overdrive ends you Overheat: Slowness I and Mining Fatigue for 4s, and the cleaver's Fire Resistance stops for that time.

- **Core:** Pyroclast Core
- **Core recipe:** Respawn Anchor center, 4 Magma Cream on the sides, 4 Blaze Rods in the corners
- **Unlocks when you get:** Lava Bucket in the Nether, or killing a Magma Cube
- **Forge with:** Netherite Axe + Fire Charge

## How it is wired

- Detected each tick by [[Sin Core]] (`sin/holders`).
- Recharging skills show on the [[HUD Boss Bars]].
- Crafted through [[Crafting and Cores]].

---
Back to [[Home]] · [[Weapons.base]] · [[Sin Core]]
