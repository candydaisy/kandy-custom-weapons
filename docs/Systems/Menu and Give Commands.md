---
type: system
side: server
module: menu, give_all
lines: 138
source_path: "data/kandy/function/menu.mcfunction"
tags: [kandy, system]
---

# Menu and Give Commands

`menu.mcfunction` (58 lines) · `give_all.mcfunction` (41) · `give_all_cores.mcfunction` (39)

Operator shortcuts that skip crafting.

- `/function kandy:menu`: a clickable chat menu, grouped as **Sins** (each sin's weapon + charm), **Hidden Sins**, **Relics**, **Trinkets**. Each entry has a hover tooltip (stats, downside, recipe) and `[Weapon]` / `[Charm]` / `[Core]` buttons. [[Load and Tick]] prints a link to it on load.
- `/function kandy:give_all`: every weapon and charm except the hidden sins: **37 items** (5 relics, 7 sin weapons, 7 sin charms, 18 trinkets).
- `/function kandy:give_all_cores`: every Core.
- Per item: `/function kandy:<item>/give` and `/give_core`. Sin items live under `kandy:sin/<sin>/weapon/` and `kandy:sin/<sin>/charm/`.
- Sin tiers: `/function kandy:sin/<sin>/weapon/give_tier {tier:3}`.

> [!note] README says `give_all` gives 36 items; the code gives 37. See [[README item count is off by one]].

---
Back to [[Home]]
