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

> [!note] No sin drawback reads the atonement tags yet. That's Phase 2 of the virtues: [[Finish the Virtues]].

Related: [[Sin Core]] · [[Sin Map.canvas]]

---
Back to [[Home]]
