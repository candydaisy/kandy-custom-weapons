---
type: system
side: server
module: team/
lines: 24
source_path: "data/kandy/function/team"
tags: [kandy, system]
---

# Teams

`data/kandy/function/team/` · **7 functions, 33 lines**

Virtue abilities that help or spare others ([[Lifebloom Staff]], [[Oathbound Warhorn]], [[Merchant's Sigil]]'s Tithe, Event Horizon, the Collapsing Singularity, Gale Surge) only help or spare your team. No operator needed.

- `/trigger kandy_team set <number>` joins team `<number>` (stored in `kt_id`). Same number, same team.
- `/trigger kandy_team set -1` leaves (`kt_id` = 0).
- **tick:** handles the trigger and re-enables it for everyone.
- **tag_allies {r}:** run as a player, tags teammates within `r` blocks `kandy.ally`. Never yourself; no team means no allies.
- **poorest:** tags your lowest-level teammate(s) within 16 blocks `kandy.poorest` (Charity's tax on Greed, [[Quarrel and Atonement]]).
- **Withdrawn:** players carrying a Melancholy charm (`kandy.melancholy.c`) are never tagged, so teammates' support skips them ([[Sin of Melancholy]]), unless Diligence atones it.

---
Back to [[Home]] · [[System Map.canvas]]
