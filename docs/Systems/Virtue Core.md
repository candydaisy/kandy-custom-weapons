---
type: system
side: server
module: virtue/
lines: 309
source_path: "data/kandy/function/virtue"
tags: [kandy, system]
---

# Virtue Core

`virtue/holders, tick, setup, tier, deed, active, uninstall` · **309 lines** (core) · whole `virtue/` folder: 217 functions, 2,275 lines · design: [[Seven Virtues (design)]]

The Seven Heavenly Virtues mirror the sins: power with a **discipline** instead of a drawback. The core is a copy of the [[Sin Core]] shape, and each virtue keeps its mechanics in `virtue/<virtue>/weapon/` and `virtue/<virtue>/charm/`.

- **setup:** `kandy.cd.<virtue>`, `kandy.cdmax.<virtue>`, `kandy.ccd.<virtue>`, `kandy.ccdmax.<virtue>` for all seven, `kandy.vt` (tier), `kandy.vdeed` (deeds), `kandy.vgift` (ticks left on a buff a virtue gave), then each virtue's own setup.
- **holders:** tags `kandy.<virtue>.w / .wi / .c / .set`. The checks live in `virtue/holders_player`, run only for players carrying a pack item (`kandy:1b`). Runs *before* `sin/tick` so [[Quarrel and Atonement]] can read `.c`. Virtues don't quarrel.
- **tick:** counts cooldowns and `kandy.vgift` down and runs every virtue's weapon and charm tick.
- **tier / deed / active:** same as the sin versions, keyed on `realm:"virtue"`. `deed` reuses `sin/set_deeds` and calls `virtue/<v>/weapon/retier`, which calls the generated `stamp` (item data + lore). `active` refuses players tagged `kandy.sealed` (inside a Collapsing Singularity); `sin/active` does too.
- **Disciplines never block a virtue's gift:** abilities that grant Strength, Speed or Absorption set `kandy.vgift`, and the Humble Stone, Catalyst and Rosary let those through.
- **Migration:** old items with only `ability`/`charm` keys are migrated once by `migrate/slot` when a player carries them: weapons get `stamp {tier:1}`, charms get their virtue data as tier 1 (see [[Item Detection]]).

## The seven

| Virtue | Weapon (cooldown) | Charm | Set bonus | Tier 2 / tier 3 deeds |
|---|---|---|---|---|
| Humility | [[World Breaker]], Event Horizon (20s) | [[Humble Stone]] | Down to Earth | 15 foes pulled from the air / 20 mightier foes felled |
| Charity | [[Oathbound Warhorn]], Gifts (60s, 45s at T3) | [[Merchant's Sigil]] | Open Hands | 30 teammates blessed / 100 tithes shared |
| Chastity | [[Eclipse Longbow]], Collapsing Singularity (14s) | [[Alchemist Catalyst]] | Sacred Veil | 25 cleanses / 30 full-draw hits without being struck in melee |
| Kindness | [[Lifebloom Staff]], Mending Pulse (12s) | [[Beastmaster's Whistle]] | Living Garden | 100 hearts healed / 10 lives shielded |
| Temperance | none (monastic) | [[Ascetic's Rosary]] | St. Anthony's Shield | no tiers |
| Patience | none (monastic) | [[Stormcaller Coil]] | Unshakable Foundation | no tiers |
| Diligence | [[Tempest Pike]], Gale Surge (4s, 3s at T2) | [[Tinker's Whetstone]] | The Eternal Engine | 40 Surges in a fight / 40 pieces mended by the Engine |

Monastic virtues have no weapon: their set is the charm with an ordinary item (no custom data) or nothing in the main hand.

> [!note] Shortcuts taken where vanilla can't do the design exactly (each is a `shortcut:` comment in the code): Grounded doesn't stop Elytra; the Catalyst punishes tainted food rather than refusing it; Sacred Veil softens any first blow, not just projectiles; Shared Wound triggers at 2 hearts, not on the killing blow; Vow of Fasting burns food off with a strong Hunger; Unshakable stops knockback but not ability pulls.

---
Back to [[Home]] · [[System Map.canvas]]
