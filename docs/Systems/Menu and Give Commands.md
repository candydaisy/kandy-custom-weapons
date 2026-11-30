---
type: system
side: server
module: menu, give_all
lines: 138
source_path: "data/kandy/function/menu.mcfunction"
tags: [kandy, system]
---

# Menu and Give Commands

`menu.mcfunction` (65 lines) · `give_all.mcfunction` (41) · `give_all_cores.mcfunction` (39)

Operator shortcuts that skip crafting.

- `/function kandy:menu`: a clickable chat menu, grouped as **Sins** (each sin's weapon + charm), **Hidden Sins**, **Virtues** (each virtue's weapon + charm; Temperance and Patience are charm-only), **Trinkets**. Each entry has a hover tooltip (stats, downside, recipe) and `[Weapon]` / `[Charm]` / `[Core]` buttons. [[Load and Tick]] prints a link to it on load.
- `/function kandy:give_all`: every weapon and charm except the hidden sins: **37 items** (7 sin weapons, 7 sin charms, 5 virtue weapons, 7 virtue charms, 11 trinkets).
- `/function kandy:give_all_cores`: every Core.
- Per item: `give` and `give_core` under `kandy:sin/<sin>/weapon|charm/`, `kandy:virtue/<virtue>/weapon|charm/`, or `kandy:<trinket>/`.
- Tiers: `/function kandy:sin/<sin>/weapon/give_tier {tier:3}` and `/function kandy:virtue/<virtue>/weapon/give_tier {tier:3}`.

> [!note] The README now says 37 items, matching the code ([[README item count is off by one]] is done).

---
Back to [[Home]]
