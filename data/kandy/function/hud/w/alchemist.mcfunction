scoreboard players set #vis hud_v 0
execute if entity @s[tag=kandy.chastity.c] if score @s alch_cd matches 1.. run scoreboard players set #vis hud_v 1
execute if score #vis hud_v matches 0 if entity @s[tag=kandy.hud.alch_cleanse] run function kandy:hud/hide {bar:"alch_cleanse"}
execute if score #vis hud_v matches 1 run tag @s add kandy.hud.alch_cleanse
execute if score #vis hud_v matches 1 run function kandy:hud/b/alch_cleanse with storage kandy:hud
