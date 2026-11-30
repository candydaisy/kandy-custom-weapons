# Run as and at a Humility set holder: Resistance for you and teammates within 8 blocks
function kandy:team/tag_allies {r:8}
tag @s add kandy.ally
execute if score @s hum_t matches ..2 run effect give @a[tag=kandy.ally] minecraft:resistance 4 1
execute if score @s hum_t matches 3.. run effect give @a[tag=kandy.ally] minecraft:resistance 4 2
execute as @a[tag=kandy.ally] at @s run particle minecraft:dust{color:[0.84,0.8,0.78],scale:1.2} ~ ~1 ~ 0.4 0.6 0.4 0 10
tag @a remove kandy.ally
