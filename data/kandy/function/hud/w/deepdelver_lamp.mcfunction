scoreboard players set #vis hud_v 0
execute if entity @s[tag=kandy.charm.deepdelver_lamp] if score @s dlv_cd matches 1.. run scoreboard players set #vis hud_v 1
execute if score #vis hud_v matches 0 if entity @s[tag=kandy.hud.dlv_ping] run function kandy:hud/hide {bar:"dlv_ping"}
execute if score #vis hud_v matches 1 run tag @s add kandy.hud.dlv_ping
execute if score #vis hud_v matches 1 run function kandy:hud/b/dlv_ping with storage kandy:hud
