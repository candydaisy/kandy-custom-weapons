---
type: charm
category: Virtue
sin: ""
virtue: "Patience"
base_item: "copper ingot"
command: "kandy:virtue/patience/charm/give"
source_path: "data/kandy/function/virtue/patience/charm"
files: 11
lines: 99
tags: [kandy, charm, virtue]
---

# Stormcaller Coil

`data/kandy/function/virtue/patience/charm/` · **11 functions, 99 lines** · give: `/function kandy:virtue/patience/charm/give`

**Virtue of Patience.** Base item: copper ingot.

Design doc: [[Stormcaller Coil (design)]]

## What it does

Walking calmly (not sprinting) builds Static. Struck at 50%+, it arcs into the attacker for up to 6 and throws them back; at 100%, your next strike discharges for +4 and Slowness II. Speed I in the rain. **Discipline:** striking before you're full spends all your Static; two hits within half a second bring Weakness I.

- **Core:** Storm Core
- **Core recipe (center / sides / corners):** Lightning Rod / Copper Blocks / Redstone
- **Forge with:** Copper Ingot + Glowstone Dust

## How it is wired

- Detected each tick by [[Virtue Core]] (`virtue/holders.mcfunction`); the set, atonement and tempering tax are listed there and in [[Quarrel and Atonement]].
- Recharging skills show on the [[HUD Boss Bars]].
- Crafted through [[Crafting and Cores]].

---
Back to [[Home]] · [[Charms.base]] · [[Virtue Core]]
