---
type: charm
category: Virtue
sin: ""
virtue: "Kindness"
base_item: "lead"
command: "kandy:virtue/kindness/charm/give"
source_path: "data/kandy/function/virtue/kindness/charm"
files: 19
lines: 135
tags: [kandy, charm, virtue]
---

# Beastmaster's Whistle

`data/kandy/function/virtue/kindness/charm/` · **19 functions, 135 lines** · give: `/function kandy:virtue/kindness/charm/give`

**Virtue of Kindness.** Base item: lead.

Design doc: [[Beastmaster's Whistle (design)]]

## What it does

Your pets within 24 blocks get Resistance II; wolves deal +3 to mobs; calm pets regenerate. Sneak still 1s: recall every pet in this dimension (60s). **Discipline:** Shared Wound, when a teammate or pet within 16 blocks falls to 2 hearts, they're healed 4 HP and you take 4 (30s).

- **Core:** Pack Core
- **Core recipe (center / sides / corners):** Goat Horn / Leads / Steak
- **Forge with:** Lead + Name Tag

## How it is wired

- Detected each tick by [[Virtue Core]] (`virtue/holders.mcfunction`); the set, atonement and tempering tax are listed there and in [[Quarrel and Atonement]].
- Recharging skills show on the [[HUD Boss Bars]].
- Crafted through [[Crafting and Cores]].

---
Back to [[Home]] · [[Charms.base]] · [[Virtue Core]]
