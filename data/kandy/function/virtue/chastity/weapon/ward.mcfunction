# Run as and at a Repelling Singularity marker every tick: foes are pushed out and sealed; the shooter and teammates are welcome
tag @s add ecl.active
scoreboard players operation #owner ecl_tmp = @s ecl_pid
execute as @a if score @s ecl_pid = #owner ecl_tmp run tag @s add ecl.owner
execute as @a[tag=ecl.owner] at @s run function kandy:team/tag_allies {r:64}

particle minecraft:end_rod ~ ~0.5 ~ 2 1 2 0.02 6
particle minecraft:snowflake ~ ~0.5 ~ 2 1 2 0.01 6
particle minecraft:dust{color:[0.7,0.9,1.0],scale:1.5} ~ ~0.5 ~ 1.5 0.6 1.5 0 6

# Push out from the core: mobs firmly, players gently
execute as @e[distance=..5,type=!player,type=!#kandy:unpullable] at @s facing entity @e[type=marker,tag=ecl.active,limit=1] feet rotated ~ 0 if block ^ ^ ^-0.5 #kandy:passable if block ^ ^1 ^-0.5 #kandy:passable run tp @s ^ ^ ^-0.25
execute as @a[distance=..5,tag=!ecl.owner,tag=!kandy.ally,tag=!kandy.immune] at @s facing entity @e[type=marker,tag=ecl.active,limit=1] feet rotated ~ 0 if block ^ ^ ^-0.5 #kandy:passable if block ^ ^1 ^-0.5 #kandy:passable run tp @s ^ ^ ^-0.12
# Sealed inside: no dashes, lunges or other skills; at tier 3 the silence lingers 2s
tag @a[distance=..5,tag=!ecl.owner,tag=!kandy.ally] add kandy.sealed
execute if score @s ecl_t matches 3 run scoreboard players set @a[distance=..5,tag=!ecl.owner,tag=!kandy.ally] ecl_sil 40

# 1 armor-piercing damage every 0.5s to foes inside
scoreboard players operation #m ecl_tmp = @s ecl_life
scoreboard players operation #m ecl_tmp %= #10 ecl_tmp
execute if score #m ecl_tmp matches 0 run function kandy:virtue/chastity/weapon/vortex_pulse

scoreboard players remove @s ecl_life 1
execute if score @s ecl_life matches ..0 run particle minecraft:end_rod ~ ~0.5 ~ 0.5 0.5 0.5 0.4 60
execute if score @s ecl_life matches ..0 run playsound minecraft:block.glass.break player @a[distance=..24] ~ ~ ~ 1 2
execute if score @s ecl_life matches ..0 run kill @s
tag @a remove kandy.ally
tag @a[tag=ecl.owner] remove ecl.owner
tag @s remove ecl.active
