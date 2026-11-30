# The Singularity opens: 2.5s vortex at this marker, lifted a block off the ground if there's room
execute if block ~ ~1 ~ #kandy:passable run tp @s ~ ~1 ~
tag @s remove ecl.tracker
tag @s add ecl.vortex
# 5s, 7s from tier 2
scoreboard players set @s ecl_life 100
execute if score @s ecl_t matches 2.. run scoreboard players set @s ecl_life 140
execute at @s run particle minecraft:end_rod ~ ~0.5 ~ 0.5 0.5 0.5 0.3 60
playsound minecraft:block.portal.trigger player @a[distance=..24] ~ ~ ~ 0.6 1.8
playsound minecraft:entity.illusioner.cast_spell player @a[distance=..24] ~ ~ ~ 1 1.2
