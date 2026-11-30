# Run as a Whetstone carrier: how long they've stood still (turning doesn't count)
execute store result score #x tnk_tmp run data get entity @s Pos[0] 100
execute store result score #y tnk_tmp run data get entity @s Pos[1] 100
execute store result score #z tnk_tmp run data get entity @s Pos[2] 100
scoreboard players set #moved tnk_tmp 0
execute unless score #x tnk_tmp = @s tnk_ix run scoreboard players set #moved tnk_tmp 1
execute unless score #y tnk_tmp = @s tnk_iy run scoreboard players set #moved tnk_tmp 1
execute unless score #z tnk_tmp = @s tnk_iz run scoreboard players set #moved tnk_tmp 1
scoreboard players operation @s tnk_ix = #x tnk_tmp
scoreboard players operation @s tnk_iy = #y tnk_tmp
scoreboard players operation @s tnk_iz = #z tnk_tmp
execute if score #moved tnk_tmp matches 1 run scoreboard players set @s tnk_idle 0
execute if score #moved tnk_tmp matches 1 if entity @s[tag=kandy.tnk_fidget] run return run function kandy:virtue/diligence/charm/fidget_off
execute if score #moved tnk_tmp matches 1 run return 0
scoreboard players add @s tnk_idle 1
execute if score @s tnk_idle matches 20.. unless entity @s[tag=kandy.tnk_fidget] run function kandy:virtue/diligence/charm/fidget_on
execute if score @s tnk_idle matches 80.. run tag @s add kandy.tnk_tired
execute if score @s tnk_idle matches 80.. run effect give @s minecraft:mining_fatigue 2 0 true
