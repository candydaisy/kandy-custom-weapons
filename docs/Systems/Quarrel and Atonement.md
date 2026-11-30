---
type: system
side: server
module: sin/holders
lines: 40
source_path: "data/kandy/function/sin/holders.mcfunction"
tags: [kandy, system]
---

# Quarrel and Atonement

End of `sin/holders.mcfunction`

## The quarrel: one sin at a time
`kandy.n` counts how many *different* sins' charms you carry. At 2 or more you get the `kandy.quarrel` tag, a one-time red message ("Your sins quarrel..."), and **every** sin charm tag (`kandy.<sin>.c`) is removed for that tick. Sin charms stop working, and so do set bonuses. Trinkets don't count, so they work next to any sin.

## Atonement (in progress)
A working sin charm carried with its opposing virtue charm gets `kandy.atonement.<sin>`:

| Sin | Atoned by |
|---|---|
| Pride, Vanity | Humility |
| Greed | Charity |
| Lust | Chastity |
| Envy | Kindness |
| Gluttony | Temperance |
| Wrath | Patience |
| Sloth, Melancholy | Diligence |

Atonement runs *after* the quarrel, so a quarrelling player gets none. The virtue charm tags come from [[Virtue Core]], which runs earlier in the tick ([[Load and Tick]]).

Each sin's drawback checks the tag and skips itself; a **tempering tax** applies instead:

| Sin | Drawback removed | Tax |
|---|---|---|
| Pride | The Fall, Slowness III after a Dive | Leap rises only ~4 blocks; no Above Them |
| Vanity | Blemished | Flawless 1 lower; no Glancing heal |
| Greed | Gilded Weight | Pilfered levels and Double Plunder go to your poorest teammate (`team/poorest`), lost when alone |
| Lust | Obsession bleed | Desire builds at half speed; Embrace reaches 3 blocks |
| Envy | Tunnel Vision | Covet copies buffs to your teammates instead of stealing them |
| Gluttony | Insatiable, Hearthstone hunger | One Feast heart at most; Devour feeds teammates |
| Wrath | Overheat, Frenzy crash | Heat at half rate; no Overdrive before 15s of steady fighting |
| Sloth | Inertia, Heavy | No idle Pressure (Dead Weight) |
| Melancholy | Withdrawn, Chill | No Solitude damage; no night Strength |

Related: [[Sin Core]] · [[Sin Map.canvas]]

---
Back to [[Home]]
