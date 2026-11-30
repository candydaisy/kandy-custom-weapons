# Run as and at a sprinting foe, facing the Longbow holder: 2 blocks back (as far as there's room) and Slowness I for 2s
execute if block ^ ^ ^-1 #kandy:passable if block ^ ^1 ^-1 #kandy:passable run tp @s ^ ^ ^-1
execute at @s if block ^ ^ ^-1 #kandy:passable if block ^ ^1 ^-1 #kandy:passable run tp @s ^ ^ ^-1
effect give @s minecraft:slowness 2 0
scoreboard players set @s ecl_push 20
particle minecraft:snowflake ~ ~1 ~ 0.3 0.5 0.3 0.05 12
playsound minecraft:block.glass.break player @a[distance=..16] ~ ~ ~ 0.6 2
