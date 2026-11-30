---
type: charm
category: Trinket
sin: ""
virtue_planned: ""
base_item: "charm"
command: "kandy:deepdelver_lamp/give"
source_path: "data/kandy/function/deepdelver_lamp"
files: 10
lines: 60
tags: [kandy, charm, trinket]
---

# Deepdelver Lamp

`data/kandy/function/deepdelver_lamp/` · **10 functions, 60 lines** · give: `/function kandy:deepdelver_lamp/give`

**Trinket.** Base item: charm.

Design doc: [[Deepdelver Lamp (design)]]

## What it does

Night Vision below Y 40 in the dark. Sneak still for 2s: ores within 6 blocks glow for 5s (30s cooldown). Downside: you glow to other players while underground.

- **Core recipe (center / sides / corners):** Lantern / Glow Ink Sacs / Raw Iron
- **Unlocks when you:** Get deepslate or loot a mineshaft chest
- **Forge with:** Glowstone Dust + Amethyst Shard

## How it is wired

- Detected each tick by [[Item Detection]] (`holders.mcfunction`).
- Recharging skills show on the [[HUD Boss Bars]].
- Crafted through [[Crafting and Cores]].

---
Back to [[Home]] · [[Charms.base]] · [[Item Detection]]
