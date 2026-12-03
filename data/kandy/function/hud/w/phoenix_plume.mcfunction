scoreboard players set #vis hud_v 0
execute if entity @s[tag=kandy.pride.c] if score @s kandy.ccd.pride matches 1.. run scoreboard players set #vis hud_v 1
execute if score #vis hud_v matches 0 if entity @s[tag=kandy.hud.phx_rebirth] run function kandy:hud/hide {bar:"phx_rebirth"}
execute if score #vis hud_v matches 1 run tag @s add kandy.hud.phx_rebirth
execute if score #vis hud_v matches 1 run function kandy:hud/b/phx_rebirth with storage kandy:hud

scoreboard players set #vis hud_v 0
execute if score @s phx_ash matches 1.. run scoreboard players set #vis hud_v 1
execute if score #vis hud_v matches 0 if entity @s[tag=kandy.hud.phx_ash] run function kandy:hud/hide {bar:"phx_ash"}
execute if score #vis hud_v matches 1 run tag @s add kandy.hud.phx_ash
execute if score #vis hud_v matches 1 run function kandy:hud/b/phx_ash with storage kandy:hud
