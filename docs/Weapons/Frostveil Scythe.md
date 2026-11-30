---
type: weapon
category: Sin
sin: "Melancholy"
virtue_planned: ""
base_item: "diamond hoe"
command: "kandy:sin/melancholy/weapon/give"
source_path: "data/kandy/function/sin/melancholy/weapon"
files: 20
lines: 242
tags: [kandy, weapon, sin]
---

# Frostveil Scythe

`data/kandy/function/sin/melancholy/weapon/` · **20 functions, 242 lines** · give: `/function kandy:sin/melancholy/weapon/give`

**Sin item** of [[Sin of Melancholy]]. Base item: diamond hoe.

Design doc: [[Frostveil Scythe (design)]] (original, before the sin rework)

## What it does

8 attack damage, 1.0 attack speed, +0.5 reach. Charged hits stack Hypothermia (-10% speed per stack, clears after 6s). At 5 stacks the target is Frozen Solid for 1.5s (then 5s immune). Hitting a frozen target Shatters it for 6 armor-ignoring damage plus 3 to others within 4 blocks. Sneak-attack: Frost Nova, 4 damage + 2 stacks within 5 blocks and briefly freezes still water (8s cooldown). Downside: Its chill slows you 5% while held, and in powder snow you take an extra 1 freeze damage per second.

- **Core:** Glacial Core
- **Core recipe:** Blue Ice center, 4 Packed Ice on the sides, 4 Snow Blocks in the corners
- **Unlocks when you get:** Hidden: the Melancholy ritual (see Sins)
- **Forge with:** Diamond Hoe + Powder Snow Bucket

## How it is wired

- Detected each tick by [[Sin Core]] (`sin/holders`).
- Recharging skills show on the [[HUD Boss Bars]].
- Crafted through [[Crafting and Cores]].

---
Back to [[Home]] · [[Weapons.base]] · [[Sin Core]]
