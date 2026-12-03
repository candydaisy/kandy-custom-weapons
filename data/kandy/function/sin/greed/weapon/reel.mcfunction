# Reel (Sneak while Tethered), run as and at the tetherer: creatures with less health than you are yanked to you;
# otherwise you're flung at the nearest. Players are never yanked: a command can't set their momentum
scoreboard players operation #id cw_tmp = @s ecl_pid
execute as @e[tag=kandy.cw_tethered,distance=..24] if score @s cw_by = #id cw_tmp run tag @s add kandy.cw_mine
execute store result score #me cw_tmp run data get entity @s Health 10
tag @s add kandy.cw_reeler
execute as @e[tag=kandy.cw_mine,type=!minecraft:player] store result score @s cw_tmp run data get entity @s Health 10
execute as @e[tag=kandy.cw_mine,type=!minecraft:player] if score @s cw_tmp < #me cw_tmp at @s run function kandy:sin/greed/weapon/yank
tag @s remove kandy.cw_reeler
tag @e[tag=kandy.cw_mine,tag=!kandy.cw_yanked,sort=nearest,limit=1] add kandy.cw_aim
execute if entity @e[tag=kandy.cw_aim] run function kandy:sin/greed/weapon/fling
tag @e[tag=kandy.cw_aim] remove kandy.cw_aim
function kandy:sin/greed/weapon/reel_done
tag @e[tag=kandy.cw_yanked] remove kandy.cw_yanked
tag @e[tag=kandy.cw_mine] remove kandy.cw_mine
