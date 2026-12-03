scoreboard players set #vis hud_v 0
execute if entity @s[tag=kandy.lust.c] if score @s hare_cd matches 1.. run scoreboard players set #vis hud_v 1
execute if score #vis hud_v matches 0 if entity @s[tag=kandy.hud.hare_hop] run function kandy:hud/hide {bar:"hare_hop"}
execute if score #vis hud_v matches 1 run tag @s add kandy.hud.hare_hop
execute if score #vis hud_v matches 1 run function kandy:hud/b/hare_hop with storage kandy:hud
