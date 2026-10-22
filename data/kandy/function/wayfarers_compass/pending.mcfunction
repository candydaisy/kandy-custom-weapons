# Run as the recalling player every tick while the destination chunk loads
scoreboard players remove @s way_wait 1
data remove storage kandy:wayfarers_compass t
execute store result storage kandy:wayfarers_compass t.x int 1 run scoreboard players get @s way_tx
execute store result storage kandy:wayfarers_compass t.y int 1 run scoreboard players get @s way_ty
execute store result storage kandy:wayfarers_compass t.z int 1 run scoreboard players get @s way_tz
function kandy:wayfarers_compass/try with storage kandy:wayfarers_compass t
