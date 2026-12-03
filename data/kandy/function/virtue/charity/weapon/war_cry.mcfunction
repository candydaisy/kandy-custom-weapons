# Gift of Might: everyone tagged kandy.ally gets Strength III and Speed III for 12s (16s and Absorption I from tier 2)
execute if score @s kandy.vt matches ..1 run effect give @a[tag=kandy.ally] minecraft:strength 12 2
execute if score @s kandy.vt matches ..1 run effect give @a[tag=kandy.ally] minecraft:speed 12 2
execute if score @s kandy.vt matches ..1 run scoreboard players set @a[tag=kandy.ally] kandy.vgift 240
execute if score @s kandy.vt matches 2.. run effect give @a[tag=kandy.ally] minecraft:strength 16 2
execute if score @s kandy.vt matches 2.. run effect give @a[tag=kandy.ally] minecraft:speed 16 2
execute if score @s kandy.vt matches 2.. run effect give @a[tag=kandy.ally] minecraft:absorption 16 0
execute if score @s kandy.vt matches 2.. run scoreboard players set @a[tag=kandy.ally] kandy.vgift 320
execute as @a[tag=kandy.ally] at @s run particle minecraft:crit ~ ~1 ~ 0.3 0.5 0.3 0.2 10
