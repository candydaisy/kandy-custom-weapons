scoreboard players set #vis hud_v 0
execute if entity @s[tag=kandy.patience.c] if score @s stc_static matches 1.. run scoreboard players set #vis hud_v 1
execute if score #vis hud_v matches 0 if entity @s[tag=kandy.hud.stc_static] run function kandy:hud/hide {bar:"stc_static"}
execute if score #vis hud_v matches 1 run tag @s add kandy.hud.stc_static
execute if score #vis hud_v matches 1 run function kandy:hud/b/stc_static with storage kandy:hud
