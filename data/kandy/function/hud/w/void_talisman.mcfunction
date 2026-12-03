scoreboard players set #vis hud_v 0
execute if entity @s[tag=kandy.charm.void_talisman] if score @s void_cd matches 1.. run scoreboard players set #vis hud_v 1
execute if score #vis hud_v matches 0 if entity @s[tag=kandy.hud.void_rescue] run function kandy:hud/hide {bar:"void_rescue"}
execute if score #vis hud_v matches 1 run tag @s add kandy.hud.void_rescue
execute if score #vis hud_v matches 1 run function kandy:hud/b/void_rescue with storage kandy:hud

scoreboard players set #vis hud_v 0
execute if entity @s[tag=kandy.charm.void_talisman] if score @s void_cloak_cd matches 1.. run scoreboard players set #vis hud_v 1
execute if score #vis hud_v matches 0 if entity @s[tag=kandy.hud.void_cloak] run function kandy:hud/hide {bar:"void_cloak"}
execute if score #vis hud_v matches 1 run tag @s add kandy.hud.void_cloak
execute if score #vis hud_v matches 1 run function kandy:hud/b/void_cloak with storage kandy:hud
