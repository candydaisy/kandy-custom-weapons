# Run as a carrier off cooldown: cleanse supported debuffs and turn them into short buffs.
# Debuffs the pack's own weapons apply as drawbacks are left alone.
scoreboard players set #any alch_tmp 0

scoreboard players set #fx alch_tmp 0
execute store success score #fx alch_tmp run effect clear @s minecraft:poison
execute if score #fx alch_tmp matches 1 run effect give @s minecraft:regeneration 4 0
execute if score #fx alch_tmp matches 1 run scoreboard players set #any alch_tmp 1

scoreboard players set #fx alch_tmp 0
execute store success score #fx alch_tmp run effect clear @s minecraft:wither
execute if score #fx alch_tmp matches 1 run effect give @s minecraft:regeneration 4 0
execute if score #fx alch_tmp matches 1 run scoreboard players set #any alch_tmp 1

scoreboard players set #fx alch_tmp 0
execute if entity @s[tag=!kandy.lust.wi,tag=!kandy.humility.w,tag=!kandy.pride.c] store success score #fx alch_tmp run effect clear @s minecraft:slowness
execute if entity @s[tag=!kandy.lust.wi,tag=!kandy.humility.w] if score #fx alch_tmp matches 1 run effect give @s minecraft:speed 4 0
execute if entity @s[tag=!kandy.lust.wi,tag=!kandy.humility.w] if score #fx alch_tmp matches 1 run scoreboard players set #any alch_tmp 1

# Weakness is only cleansed, never turned into Strength
scoreboard players set #fx alch_tmp 0
execute store success score #fx alch_tmp run effect clear @s minecraft:weakness
execute if score #fx alch_tmp matches 1 run scoreboard players set #any alch_tmp 1

scoreboard players set #fx alch_tmp 0
execute store success score #fx alch_tmp run effect clear @s minecraft:mining_fatigue
execute if score #fx alch_tmp matches 1 run effect give @s minecraft:haste 8 0
execute if score #fx alch_tmp matches 1 run scoreboard players set #any alch_tmp 1

scoreboard players set #fx alch_tmp 0
execute if entity @s[tag=!kandy.lust.wi] store success score #fx alch_tmp run effect clear @s minecraft:darkness
execute if entity @s[tag=!kandy.lust.wi] if score #fx alch_tmp matches 1 run effect give @s minecraft:night_vision 10 0
execute if entity @s[tag=!kandy.lust.wi] if score #fx alch_tmp matches 1 run scoreboard players set #any alch_tmp 1

scoreboard players set #fx alch_tmp 0
execute store success score #fx alch_tmp run effect clear @s minecraft:blindness
execute if score #fx alch_tmp matches 1 run effect give @s minecraft:night_vision 10 0
execute if score #fx alch_tmp matches 1 run scoreboard players set #any alch_tmp 1

execute if score #any alch_tmp matches 0 run return 0
scoreboard players set @s alch_cd 300
# A tier 3 Longbow in hand: 10s
execute if entity @s[tag=kandy.chastity.w] run function kandy:virtue/tier
execute if entity @s[tag=kandy.chastity.w] if score @s kandy.vt matches 3 run scoreboard players set @s alch_cd 200
# Cleanses with the bow in hand deepen a tier 1 bow (tier 2 after 25)
execute if entity @s[tag=kandy.chastity.w] if score @s kandy.vt matches 1 run function kandy:virtue/deed {virtue:"chastity",need:25,what:"cleanses",name:"Chastity",color:"#80deea"}
particle minecraft:happy_villager ~ ~1 ~ 0.5 0.5 0.5 0 10
particle minecraft:witch ~ ~1 ~ 0.4 0.5 0.4 0.02 8
playsound minecraft:block.glass.break player @a[distance=..16] ~ ~ ~ 0.8 2
