---
type: weapon
category: Sin
sin: "Gluttony"
virtue_planned: ""
base_item: "golden sword"
command: "kandy:sin/gluttony/weapon/give"
source_path: "data/kandy/function/sin/gluttony/weapon"
files: 22
lines: 164
tags: [kandy, weapon, sin]
---

# Dagger of Lingering Souls

`data/kandy/function/sin/gluttony/weapon/` · **22 functions, 164 lines** · give: `/function kandy:sin/gluttony/weapon/give`

**Sin item** of [[Sin of Gluttony]]. Base item: golden sword.

## What it does

Fast dagger: 6 attack damage, 2.0 attack speed. Every charged hit leaves an echo on the target that deals 3 armor-piercing damage a second later, credited to you. Echoes stack up to 4. Soul Spread: when an echoed creature dies, its remaining echoes jump to the nearest other creature within 5 blocks. Downside: Every echo that lands costs you half a hunger point.

- **Core:** Soul Core
- **Core recipe:** Sculk Catalyst center, 4 Ghast Tears on the sides, 4 Echo Shards in the corners
- **Unlocks when you get:** Echo Shard
- **Forge with:** Golden Sword + Block of Gold

## How it is wired

- Detected each tick by [[Sin Core]] (`sin/holders`).
- Recharging skills show on the [[HUD Boss Bars]].
- Crafted through [[Crafting and Cores]].

---
Back to [[Home]] · [[Weapons.base]] · [[Sin Core]]
