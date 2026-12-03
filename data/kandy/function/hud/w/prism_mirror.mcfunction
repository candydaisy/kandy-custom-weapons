scoreboard players set #vis hud_v 0
execute if entity @s[tag=kandy.vanity.c] if score @s prm_cd matches 1.. run scoreboard players set #vis hud_v 1
execute if score #vis hud_v matches 0 if entity @s[tag=kandy.hud.prm_facet] run function kandy:hud/hide {bar:"prm_facet"}
execute if score #vis hud_v matches 1 run tag @s add kandy.hud.prm_facet
execute if score #vis hud_v matches 1 run function kandy:hud/b/prm_facet with storage kandy:hud
