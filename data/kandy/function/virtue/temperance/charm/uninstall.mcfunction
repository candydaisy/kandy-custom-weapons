execute as @a run attribute @s minecraft:max_health modifier remove kandy:ascetic_cap
execute as @a run attribute @s minecraft:movement_speed modifier remove kandy:ascetic_measure
execute as @a run attribute @s minecraft:attack_damage modifier remove kandy:ascetic_palm
tag @a remove kandy.asc_measure
tag @a remove kandy.asc_palm
scoreboard objectives remove asc_food
scoreboard objectives remove asc_pf
scoreboard objectives remove asc_gc
scoreboard objectives remove asc_eg
scoreboard objectives remove asc_t
scoreboard objectives remove asc_tmp
data remove storage kandy:virtue asc
advancement revoke @a only kandy:virtue/temperance/blow
# Left over from Reaper's Knuckle
execute as @a run attribute @s minecraft:max_health modifier remove kandy:reapers_soul
execute as @a run attribute @s minecraft:max_absorption modifier remove kandy:reapers_cap
scoreboard objectives remove rpr_s
scoreboard objectives remove rpr_t
scoreboard objectives remove rpr_death
