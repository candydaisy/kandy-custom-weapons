scoreboard players set #vis hud_v 0
execute if entity @s[tag=kandy.envy.c] if score @s wat_cd matches 1.. run scoreboard players set #vis hud_v 1
execute if score #vis hud_v matches 0 if entity @s[tag=kandy.hud.wat_mark] run function kandy:hud/hide {bar:"wat_mark"}
execute if score #vis hud_v matches 1 run tag @s add kandy.hud.wat_mark
execute if score #vis hud_v matches 1 run function kandy:hud/b/wat_mark with storage kandy:hud
