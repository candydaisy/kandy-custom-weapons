---
type: weapon
category: Relic
sin: ""
virtue_planned: "Charity"
base_item: "goat horn"
command: "kandy:warhorn/give"
source_path: "data/kandy/function/warhorn"
files: 9
lines: 46
tags: [kandy, weapon, relic]
---

# Oathbound Warhorn

`data/kandy/function/warhorn/` · **9 functions, 46 lines** · give: `/function kandy:warhorn/give`

**Relic.** Base item: goat horn.

> [!note] Planned for the Virtues as the **Charity** item (`virtue/holders.mcfunction` already detects it). See [[Virtue Core]].

Design doc: [[Oathbound Warhorn (design)]]

## What it does

Works from either hand. Blow: War Cry, you and teammates within 16 blocks get Strength III + Speed III for 10s. Sneak + blow: Rally, you and teammates within 16 blocks are cleansed (Weakness, Poison, Slowness, Mining Fatigue, Darkness, leaving pack drawbacks alone) and get Resistance III for 10s; monsters within 6 blocks are shoved back. 90s cooldown, shared. Only helps your team (see Teams). Downside: monsters within 24 blocks get Speed I and you glow for 8s.

- **Core:** Oath Core
- **Core recipe:** Bell center, 4 White Banners on the sides, 4 Gold Ingots in the corners
- **Unlocks when you get:** Getting a Goat Horn or winning a Raid
- **Forge with:** Goat Horn + Totem of Undying

## How it is wired

- Detected each tick by [[Item Detection]] (`holders.mcfunction`).
- Recharging skills show on the [[HUD Boss Bars]].
- Crafted through [[Crafting and Cores]].

---
Back to [[Home]] · [[Weapons.base]] · [[Item Detection]]
