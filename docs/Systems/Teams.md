---
type: system
side: server
module: team/
lines: 24
source_path: "data/kandy/function/team"
tags: [kandy, system]
---

# Teams

`data/kandy/function/team/` · **6 functions, 24 lines**

The support relics ([[Lifebloom Staff]], [[Oathbound Warhorn]]) only help your team. No operator needed.

- `/trigger kandy_team set <number>` joins team `<number>` (stored in `kt_id`). Same number, same team.
- `/trigger kandy_team set -1` leaves (`kt_id` = 0).
- **tick:** handles the trigger and re-enables it for everyone.
- **tag_allies {r}:** run as a player, tags teammates within `r` blocks `kandy.ally`. Never yourself; no team means no allies.
- **Withdrawn:** players carrying a Melancholy charm (`kandy.melancholy.c`) are never tagged, so teammates' support skips them ([[Sin of Melancholy]]).

---
Back to [[Home]] · [[System Map.canvas]]
