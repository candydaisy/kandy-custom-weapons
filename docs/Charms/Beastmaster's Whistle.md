---
type: charm
category: Trinket
sin: ""
virtue_planned: "Kindness"
base_item: "charm"
command: "kandy:beastmasters_whistle/give"
source_path: "data/kandy/function/beastmasters_whistle"
files: 17
lines: 106
tags: [kandy, charm, trinket]
---

# Beastmaster's Whistle

`data/kandy/function/beastmasters_whistle/` · **17 functions, 106 lines** · give: `/function kandy:beastmasters_whistle/give`

**Trinket.** Base item: charm.

> [!note] Planned for the Virtues as the **Kindness** item (`virtue/holders.mcfunction` already detects it). See [[Virtue Core]].

Design doc: [[Beastmaster's Whistle (design)]]

## What it does

Your tamed wolves within 24 blocks get Resistance I and +3 damage against mobs; your wolves, cats and parrots regenerate 1 HP a second after 5s without damage. Sneak still for 1s to recall all your pets in this dimension (60s cooldown). Downside: Weakness I for 30s when one of your pets dies.

- **Core recipe (center / sides / corners):** Goat Horn / Leads / Steak
- **Unlocks when you:** Tame an animal
- **Forge with:** Lead + Name Tag

## How it is wired

- Detected each tick by [[Item Detection]] (`holders.mcfunction`).
- Recharging skills show on the [[HUD Boss Bars]].
- Crafted through [[Crafting and Cores]].

---
Back to [[Home]] · [[Charms.base]] · [[Item Detection]]
