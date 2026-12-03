scoreboard players set #vis hud_v 0
execute if score @s bers_fr matches 1.. run scoreboard players set #vis hud_v 1
execute if score #vis hud_v matches 0 if entity @s[tag=kandy.hud.bers_frenzy] run function kandy:hud/hide {bar:"bers_frenzy"}
execute if score #vis hud_v matches 1 run tag @s add kandy.hud.bers_frenzy
execute if score #vis hud_v matches 1 run function kandy:hud/b/bers_frenzy with storage kandy:hud

scoreboard players set #vis hud_v 0
execute if entity @s[tag=kandy.wrath.c] if score @s kandy.ccd.wrath matches 1.. unless score @s bers_fr matches 1.. run scoreboard players set #vis hud_v 1
execute if score #vis hud_v matches 0 if entity @s[tag=kandy.hud.bers_cd] run function kandy:hud/hide {bar:"bers_cd"}
execute if score #vis hud_v matches 1 run tag @s add kandy.hud.bers_cd
execute if score #vis hud_v matches 1 run function kandy:hud/b/bers_cd with storage kandy:hud
