# Run as and at a player pulling: foes (not teammates) within 8 blocks (10 from tier 2) are dragged in and down
tag @s add kandy.puller
function kandy:team/tag_allies {r:12}
execute if score @s hum_t matches ..1 run tag @e[distance=1.5..8,type=!#kandy:unpullable,tag=!kandy.immune,tag=!kandy.ally] add kandy.hum_caught
execute if score @s hum_t matches 2.. run tag @e[distance=1.5..10,type=!#kandy:unpullable,tag=!kandy.immune,tag=!kandy.ally] add kandy.hum_caught
tag @a remove kandy.ally
execute as @e[tag=kandy.hum_caught] at @s facing entity @p[tag=kandy.puller] feet rotated ~ 0 if block ^ ^ ^0.5 #kandy:passable if block ^ ^1 ^0.5 #kandy:passable run tp @s ^ ^ ^0.1
execute as @e[tag=kandy.hum_caught] at @s run function kandy:virtue/humility/weapon/drag_down
# Down to Earth (Humble Stone carried): the caught lose their buffs
execute if entity @s[tag=kandy.humility.set] as @e[tag=kandy.hum_caught] run function kandy:virtue/humility/weapon/strip
tag @e[tag=kandy.hum_caught] remove kandy.hum_caught
tag @s remove kandy.puller
