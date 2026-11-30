$bossbar add kandy:hud_$(id)_gravity ""
scoreboard players add @s grav_vtx 0
$bossbar set kandy:hud_$(id)_gravity color white
scoreboard players operation #m hud_v = @s kandy.cdmax.humility
execute unless score #m hud_v matches 1.. run scoreboard players set #m hud_v 1
scoreboard players operation #bar hud_v = #m hud_v
scoreboard players operation #bar hud_v -= @s kandy.cd.humility
scoreboard players operation #s hud_v = @s kandy.cd.humility
# While pulling, the bar drains with the pull instead
execute if score @s grav_vtx matches 1.. run scoreboard players set #m hud_v 80
execute if score @s grav_vtx matches 1.. run scoreboard players operation #bar hud_v = @s grav_vtx
execute if score @s grav_vtx matches 1.. run scoreboard players operation #s hud_v = @s grav_vtx
execute if score #bar hud_v matches ..-1 run scoreboard players set #bar hud_v 0
scoreboard players add #s hud_v 19
scoreboard players operation #s hud_v /= #20 hud_v
$execute store result bossbar kandy:hud_$(id)_gravity max run scoreboard players get #m hud_v
$execute store result bossbar kandy:hud_$(id)_gravity value run scoreboard players get #bar hud_v
$execute if score @s grav_vtx matches 0 if score @s kandy.cd.humility matches 0 run bossbar set kandy:hud_$(id)_gravity name [{"text":"World Breaker","color":"#d7ccc8"},{"text":" - Hold Sneak: Event Horizon","color":"white"}]
$execute if score @s grav_vtx matches 1.. run bossbar set kandy:hud_$(id)_gravity name [{"text":"World Breaker","color":"#d7ccc8"},{"text":" - Pulling down ","color":"white"},{"score":{"name":"#s","objective":"hud_v"},"color":"white"},{"text":"s","color":"white"}]
$execute if score @s grav_vtx matches 0 if score @s kandy.cd.humility matches 1.. run bossbar set kandy:hud_$(id)_gravity name [{"text":"World Breaker","color":"#d7ccc8"},{"text":" - Event Horizon ","color":"white"},{"score":{"name":"#s","objective":"hud_v"},"color":"white"},{"text":"s","color":"white"}]
$bossbar set kandy:hud_$(id)_gravity players @s
$bossbar set kandy:hud_$(id)_gravity visible true
