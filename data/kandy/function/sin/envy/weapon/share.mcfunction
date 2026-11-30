# Run as the target: Kindness's tax. Copy kandy:envy fx to the thief's teammates (counted, so Covet still registers)
execute as @p[tag=kandy.envy_thief] at @s run function kandy:team/tag_allies {r:16}
execute as @a[tag=kandy.ally] run function kandy:sin/envy/weapon/gain with storage kandy:envy fx
tag @a remove kandy.ally
scoreboard players add #n envy_tmp 1
