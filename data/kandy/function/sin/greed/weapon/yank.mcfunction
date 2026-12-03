# Run as and at a creature lighter than its reeler (kandy.cw_reeler): throw it at them, about 0.14 blocks/tick per block away
execute store result score #dx cw_tmp run data get entity @p[tag=kandy.cw_reeler] Pos[0] 100
execute store result score #dz cw_tmp run data get entity @p[tag=kandy.cw_reeler] Pos[2] 100
execute store result score #px cw_tmp run data get entity @s Pos[0] 100
execute store result score #pz cw_tmp run data get entity @s Pos[2] 100
scoreboard players operation #dx cw_tmp -= #px cw_tmp
scoreboard players operation #dz cw_tmp -= #pz cw_tmp
execute store result entity @s Motion[0] double 0.0014 run scoreboard players get #dx cw_tmp
execute store result entity @s Motion[2] double 0.0014 run scoreboard players get #dz cw_tmp
data modify entity @s Motion[1] set value 0.45d
tag @s add kandy.cw_yanked
