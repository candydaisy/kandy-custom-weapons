# Gift of Shelter: everyone tagged kandy.ally is cleansed and gets Resistance II and Regeneration II for 10s;
# at tier 3, Fire Resistance and no Wither for 5s. Close monsters are shoved back
execute as @a[tag=kandy.ally] run function kandy:virtue/charity/weapon/cleanse
effect give @a[tag=kandy.ally] minecraft:resistance 10 1
effect give @a[tag=kandy.ally] minecraft:regeneration 10 1
execute if score @s kandy.vt matches 3 run effect give @a[tag=kandy.ally] minecraft:fire_resistance 5 0
execute if score @s kandy.vt matches 3 run scoreboard players set @a[tag=kandy.ally] wh_purge 100
execute as @e[type=#kandy:monsters,distance=..6] at @s facing entity @p[tag=kandy.wh_caller] feet rotated ~ 0 if block ^ ^ ^-1.5 #kandy:passable if block ^ ^1 ^-1.5 #kandy:passable run tp @s ^ ^ ^-1.5
execute as @e[type=#kandy:monsters,distance=..6] at @s facing entity @p[tag=kandy.wh_caller] feet rotated ~ 0 if block ^ ^ ^-1.5 #kandy:passable if block ^ ^1 ^-1.5 #kandy:passable run tp @s ^ ^ ^-1.5
playsound minecraft:block.amethyst_block.resonate player @a[distance=..24] ~ ~ ~ 1 1
particle minecraft:totem_of_undying ~ ~1 ~ 3 0.5 3 0.2 40
