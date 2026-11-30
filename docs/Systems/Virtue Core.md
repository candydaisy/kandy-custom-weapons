---
type: system
side: server
module: virtue/
lines: 265
source_path: "data/kandy/function/virtue"
tags: [kandy, system]
---

# Virtue Core

`virtue/holders, tick, setup, tier, deed, active, uninstall` · **265 lines** · design: [[Seven Virtues (design)]]

> [!warning] Work in progress (uncommitted at the time of writing). Phase 1, the core, is in. No virtue has its own mechanics yet; the relics and trinkets still run their old code beside it.

The Seven Heavenly Virtues mirror the sins: power with a discipline instead of a drawback. The core is a copy of the [[Sin Core]] shape:

- **setup:** `kandy.cd.<virtue>`, `kandy.cdmax.<virtue>`, `kandy.ccd.<virtue>`, `kandy.ccdmax.<virtue>` for all seven, plus `kandy.vt` (tier) and `kandy.vdeed` (deeds).
- **holders:** tags `kandy.<virtue>.w / .wi / .c / .set`. Runs *before* `sin/tick` so [[Quarrel and Atonement]] can read `.c`. Virtues don't quarrel: any number of virtue charms work together.
- **tier / deed / active:** same as the sin versions, keyed on `realm:"virtue"` and `virtue:"<name>"`. `deed` reuses `sin/set_deeds`.

## Planned pairs (from `virtue/holders`)

| Virtue | Weapon | Charm |
|---|---|---|
| Humility | [[World Breaker]] | [[Predator's Fang]] (to become "Humble Stone") |
| Charity | [[Oathbound Warhorn]] | [[Merchant's Sigil]] |
| Chastity | [[Eclipse Longbow]] | [[Alchemist Catalyst]] |
| Kindness | [[Lifebloom Staff]] | [[Beastmaster's Whistle]] |
| Temperance | none (monastic) | Ascetic's Rosary (new) |
| Patience | none (monastic) | [[Stormcaller Coil]] |
| Diligence | [[Tempest Pike]] | [[Tinker's Whetstone]] |

Monastic virtues have no weapon: their set is the charm with an ordinary item or nothing in the main hand.

Next steps: [[Finish the Virtues]].

---
Back to [[Home]] · [[System Map.canvas]]
