# Run as and at a player, target tagged kandy.cw_aim: face it and launch with real momentum
# (a command can't set a player's Motion, so kandy:chain_momentum's apply_impulse does it on this tick's player update)
scoreboard players set @s cw_fling 1
execute if entity @e[tag=kandy.cw_aim,distance=8..] run scoreboard players set @s cw_fling 2
execute if entity @e[tag=kandy.cw_aim,distance=16..] run scoreboard players set @s cw_fling 3
execute if entity @e[tag=kandy.cw_aim,distance=24..] run scoreboard players set @s cw_fling 4
# Remember where you were looking: fling_restore turns you back right after the impulse, same tick
execute store result score @s cw_yaw run data get entity @s Rotation[0] 100
execute store result score @s cw_pitch run data get entity @s Rotation[1] 100
# Aim above the target so the arc lands on it: farther needs more lift
execute if score @s cw_fling matches 1 at @e[tag=kandy.cw_aim,sort=nearest,limit=1] run rotate @s facing ~ ~1 ~
execute if score @s cw_fling matches 2 at @e[tag=kandy.cw_aim,sort=nearest,limit=1] run rotate @s facing ~ ~2 ~
execute if score @s cw_fling matches 3 at @e[tag=kandy.cw_aim,sort=nearest,limit=1] run rotate @s facing ~ ~3.5 ~
execute if score @s cw_fling matches 4 at @e[tag=kandy.cw_aim,sort=nearest,limit=1] run rotate @s facing ~ ~5 ~
# The impulse comes from the held arbalest; add it there on first use (one hand only, or it fires twice)
execute if items entity @s weapon.mainhand *[custom_data~{sin:"greed",type:"weapon"}] run return run function kandy:sin/greed/weapon/fling_end {slot:"weapon.mainhand"}
function kandy:sin/greed/weapon/fling_end {slot:"weapon.offhand"}
