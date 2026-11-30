# Run as and at a pike holder: each full second on the move adds 1% speed and attack speed (max 15%, 20% from tier 2);
# a second standing still loses it all
execute store result score #x tem_tmp run data get entity @s Pos[0] 100
execute store result score #z tem_tmp run data get entity @s Pos[2] 100
scoreboard players set #moved tem_tmp 0
execute unless score #x tem_tmp = @s tem_mx run scoreboard players set #moved tem_tmp 1
execute unless score #z tem_tmp = @s tem_mz run scoreboard players set #moved tem_tmp 1
execute unless predicate kandy:tempest_grounded run scoreboard players set #moved tem_tmp 1
scoreboard players operation @s tem_mx = #x tem_tmp
scoreboard players operation @s tem_mz = #z tem_tmp
execute if score #moved tem_tmp matches 0 run scoreboard players add @s tem_still 1
execute if score #moved tem_tmp matches 0 if score @s tem_still matches 20.. if score @s tem_mom matches 1.. run return run function kandy:virtue/diligence/weapon/momentum_reset
execute if score #moved tem_tmp matches 0 run return 0
scoreboard players set @s tem_still 0
scoreboard players add @s tem_mt 1
execute unless score @s tem_mt matches 20.. run return 0
scoreboard players set @s tem_mt 0
function kandy:virtue/tier
scoreboard players set #cap tem_tmp 15
execute if score @s kandy.vt matches 2.. run scoreboard players set #cap tem_tmp 20
execute if score @s tem_mom >= #cap tem_tmp run return 0
scoreboard players add @s tem_mom 1
execute store result storage kandy:tempest m.amt double 0.01 run scoreboard players get @s tem_mom
function kandy:virtue/diligence/weapon/momentum_apply with storage kandy:tempest m
