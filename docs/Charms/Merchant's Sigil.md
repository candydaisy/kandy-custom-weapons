---
type: charm
category: Trinket
sin: ""
virtue_planned: "Charity"
base_item: "charm"
command: "kandy:merchant_sigil/give"
source_path: "data/kandy/function/merchant_sigil"
files: 7
lines: 25
tags: [kandy, charm, trinket]
---

# Merchant's Sigil

`data/kandy/function/merchant_sigil/` · **7 functions, 25 lines** · give: `/function kandy:merchant_sigil/give`

**Trinket.** Base item: charm.

> [!note] Planned for the Virtues as the **Charity** item (`virtue/holders.mcfunction` already detects it). See [[Virtue Core]].

Design doc: [[Merchant's Sigil (design)]]

## What it does

Hero of the Village I and Luck I while carried; +3 XP per villager trade (5s cooldown). Downside: illagers and raiders within 16 blocks get Speed I.

- **Core recipe (center / sides / corners):** Emerald Block / Gold Ingots / Books
- **Unlocks when you:** Trade with a villager
- **Forge with:** Emerald + Bell

## How it is wired

- Detected each tick by [[Item Detection]] (`holders.mcfunction`).
- Recharging skills show on the [[HUD Boss Bars]].
- Crafted through [[Crafting and Cores]].

---
Back to [[Home]] · [[Charms.base]] · [[Item Detection]]
