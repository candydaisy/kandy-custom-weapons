data remove storage kandy:wayfarers_compass t
execute store result storage kandy:wayfarers_compass t.x int 1 run scoreboard players get @s way_tx
execute store result storage kandy:wayfarers_compass t.z int 1 run scoreboard players get @s way_tz
function kandy:wayfarers_compass/release_at with storage kandy:wayfarers_compass t
