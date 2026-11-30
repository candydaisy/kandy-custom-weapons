# Stored Potential: 1% per half block walked or crouched (sprinting doesn't count), max 100. Only while the Coil is carried
scoreboard players add @a[tag=kandy.patience.c] stc_static 0
scoreboard players add @a[tag=kandy.patience.c] stc_acc 0
execute as @a[tag=kandy.patience.c] run scoreboard players operation @s stc_acc += @s stc_walk
execute as @a[tag=kandy.patience.c] run scoreboard players operation @s stc_acc += @s stc_crouch
execute as @a[tag=kandy.patience.c] run scoreboard players operation @s stc_tmp = @s stc_acc
execute as @a[tag=kandy.patience.c] run scoreboard players operation @s stc_tmp /= #50 stc_tmp
execute as @a[tag=kandy.patience.c] run scoreboard players operation @s stc_static += @s stc_tmp
execute as @a[tag=kandy.patience.c] run scoreboard players operation @s stc_acc %= #50 stc_tmp
scoreboard players set @a stc_walk 0
scoreboard players set @a stc_crouch 0
scoreboard players set @a[scores={stc_static=101..}] stc_static 100
# Without the Coil, Static is gone
scoreboard players set @a[tag=!kandy.patience.c,scores={stc_static=1..}] stc_static 0
scoreboard players add @a[tag=kandy.patience.c] stc_last 1

# Charged: a crackle around you while at 100%
execute as @a[tag=kandy.patience.c,scores={stc_static=100}] at @s run particle minecraft:electric_spark ~ ~1 ~ 0.3 0.5 0.3 0.05 1
# Rain under open sky: Speed I
execute as @a[tag=kandy.patience.c] if predicate kandy:stormcaller_coil_open_rain run effect give @s minecraft:speed 2 0 true

# Unshakable Foundation (monastic set): no knockback
execute as @a[tag=kandy.patience.set,tag=!kandy.stc_firm] run function kandy:virtue/patience/charm/firm
execute as @a[tag=kandy.stc_firm,tag=!kandy.patience.set] run function kandy:virtue/patience/charm/unfirm
