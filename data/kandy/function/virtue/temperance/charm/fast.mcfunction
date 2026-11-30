# Run as a Rosary carrier: food gained since last tick is half burned off by a strong, short Hunger
# shortcut: Hunger X burns about a quarter shank a second once saturation is gone; tune the 2s-per-point if it feels off
scoreboard players operation #d asc_tmp = @s asc_food
scoreboard players operation #d asc_tmp -= @s asc_pf
scoreboard players operation @s asc_pf = @s asc_food
execute unless score #d asc_tmp matches 1.. run return 0
execute if score @s kandy.vgift matches 1.. run return 0
scoreboard players operation #d asc_tmp *= #2 asc_tmp
execute store result storage kandy:virtue asc.t int 1 run scoreboard players get #d asc_tmp
function kandy:virtue/temperance/charm/fast_apply with storage kandy:virtue asc
