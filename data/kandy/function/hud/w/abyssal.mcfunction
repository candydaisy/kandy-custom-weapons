scoreboard players set #vis hud_v 0
execute if entity @s[tag=kandy.sloth.w] run scoreboard players set #vis hud_v 1
execute if entity @s[tag=kandy.sloth.w] run scoreboard players set #vis hud_v 1
execute if score #vis hud_v matches 0 if entity @s[tag=kandy.hud.bulw_pressure] run function kandy:hud/hide {bar:"bulw_pressure"}
execute if score #vis hud_v matches 1 run tag @s add kandy.hud.bulw_pressure
execute if score #vis hud_v matches 1 run function kandy:hud/b/bulw_pressure with storage kandy:hud

scoreboard players set #vis hud_v 0
execute if entity @s[tag=kandy.sloth.w] run scoreboard players set #vis hud_v 1
execute if entity @s[tag=kandy.sloth.w] run scoreboard players set #vis hud_v 1
execute if entity @s[tag=kandy.sloth.wi] if score @s kandy.cd.sloth matches 1.. run scoreboard players set #vis hud_v 1
execute if score #vis hud_v matches 0 if entity @s[tag=kandy.hud.bulw_surge] run function kandy:hud/hide {bar:"bulw_surge"}
execute if score #vis hud_v matches 1 run tag @s add kandy.hud.bulw_surge
execute if score #vis hud_v matches 1 run function kandy:hud/b/bulw_surge with storage kandy:hud
