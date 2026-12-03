# Run as a blade carrier: running is your speed, not the sprint flag (a sprint-hit clears the flag mid-chase)
scoreboard players operation #d lust_tmp = @s sprint
scoreboard players operation #d lust_tmp -= @s lust_prev
scoreboard players operation #d lust_tmp += @s lust_walk
# Faster than walking (~21.6 cm a tick, ~23.8 with Hare's Foot; a sprint is ~28), or just after a charged hit: walking builds Desire too
# shortcut: Speed effects also count (walking with Desire's own Speed I is ~26), measure Pos if that matters
execute if score #d lust_tmp matches 25.. run return run scoreboard players operation @s sprint += @s lust_walk
execute if score @s lust_grace matches 1.. run scoreboard players operation @s sprint += @s lust_walk
