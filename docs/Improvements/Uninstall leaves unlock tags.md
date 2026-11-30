---
type: improvement
area: Cleanup
priority: Low
effort: Small
status: Todo
system: "[[Uninstall]]"
tags: [kandy, improvement]
---

# Uninstall leaves unlock tags

## Problem
[[Hidden Sin Unlocks]] tag players `kandy.melancholy_known` and `kandy.vanity_known`. No uninstall function removes them, so they stay on players after `/function kandy:uninstall`. Harmless on its own, but a reinstall treats those players as already unlocked while their recipe book may say otherwise.

## Suggested fix
Add `tag @a remove kandy.melancholy_known` and `tag @a remove kandy.vanity_known` to `sin/uninstall.mcfunction`. Offline players keep them either way; that's a datapack limit.

---
Back to [[Improvements]]
