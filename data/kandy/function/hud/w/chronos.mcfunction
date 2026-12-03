scoreboard players set #vis hud_v 0
execute if entity @s[tag=kandy.vanity.w] run scoreboard players set #vis hud_v 1
execute if entity @s[tag=kandy.vanity.wi] if score @s chr_anc matches 1.. run scoreboard players set #vis hud_v 1
execute if entity @s[tag=kandy.vanity.wi] if score @s kandy.cd.vanity matches 1.. run scoreboard players set #vis hud_v 1
execute if score #vis hud_v matches 0 if entity @s[tag=kandy.hud.chr_rewind] run function kandy:hud/hide {bar:"chr_rewind"}
execute if score #vis hud_v matches 1 run tag @s add kandy.hud.chr_rewind
execute if score #vis hud_v matches 1 run function kandy:hud/b/chr_rewind with storage kandy:hud
