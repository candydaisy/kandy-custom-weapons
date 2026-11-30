scoreboard players set @s grav_vtx 0
scoreboard players set @s kandy.cd.humility 400
scoreboard players set @s kandy.cdmax.humility 400
tag @e[tag=kandy.hum_downed] remove kandy.hum_downed
execute at @s run playsound minecraft:block.respawn_anchor.deplete player @a[distance=..16] ~ ~ ~ 1 0.8
