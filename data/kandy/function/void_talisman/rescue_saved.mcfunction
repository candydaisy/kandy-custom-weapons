data remove storage kandy:void_talisman pos
execute store result storage kandy:void_talisman pos.x double 0.01 run scoreboard players get @s void_x
execute store result storage kandy:void_talisman pos.y double 0.01 run scoreboard players get @s void_y
execute store result storage kandy:void_talisman pos.z double 0.01 run scoreboard players get @s void_z
function kandy:void_talisman/rescue_tp with storage kandy:void_talisman pos
