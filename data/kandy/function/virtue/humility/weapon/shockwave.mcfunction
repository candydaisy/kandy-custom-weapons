# Run as and at a tier 3 wielder whose slam landed: 6 damage to other foes within 4 blocks of each slammed creature
function kandy:team/tag_allies {r:16}
execute as @e[tag=kandy.victim,tag=kandy.grav_slam] at @s run tag @e[distance=0.01..4,type=!#kandy:unpullable,tag=!kandy.victim,tag=!kandy.hum_busy,tag=!kandy.ally,tag=!kandy.immune] add kandy.hum_quake
execute as @e[tag=kandy.hum_quake] run damage @s 6 kandy:worldbreaker_slam by @p[tag=kandy.hum_busy]
execute as @e[tag=kandy.victim,tag=kandy.grav_slam] at @s run particle minecraft:block{block_state:{Name:"minecraft:dirt"}} ~ ~0.2 ~ 2 0.1 2 0 60
tag @e[tag=kandy.hum_quake] remove kandy.hum_quake
tag @a remove kandy.ally
