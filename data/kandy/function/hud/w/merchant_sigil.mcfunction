scoreboard players set #vis hud_v 0
execute if entity @s[tag=kandy.charity.c] if score @s mer_cd matches 1.. run scoreboard players set #vis hud_v 1
execute if score #vis hud_v matches 0 if entity @s[tag=kandy.hud.mer_haggle] run function kandy:hud/hide {bar:"mer_haggle"}
execute if score #vis hud_v matches 1 run tag @s add kandy.hud.mer_haggle
execute if score #vis hud_v matches 1 run function kandy:hud/b/mer_haggle with storage kandy:hud
