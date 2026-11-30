scoreboard players remove @a[scores={mer_cd=1..}] mer_cd 1

# Every 2s, Guild Tithe: Hero of the Village I and Luck II (a stronger Hero of the Village from a raid is kept by vanilla)
scoreboard players add #t mer_t 1
execute if score #t mer_t matches 40.. run effect give @a[tag=kandy.charity.c] minecraft:hero_of_the_village 6 0 true
execute if score #t mer_t matches 40.. run effect give @a[tag=kandy.charity.c] minecraft:luck 6 1 true
execute if score #t mer_t matches 40.. run scoreboard players set #t mer_t 0

# The Tithe
execute as @a[tag=kandy.charity.c] at @s run function kandy:virtue/charity/charm/tithe
# Without the Sigil nothing is owed, so pickups made then aren't tithed later
scoreboard players set @a[tag=!kandy.charity.c] mer_pe 0
scoreboard players set @a[tag=!kandy.charity.c] mer_pg 0
scoreboard players set @a[tag=!kandy.charity.c] mer_pn 0
scoreboard players set @a[tag=!kandy.charity.c] mer_pr 0
execute as @a[tag=!kandy.charity.c] run scoreboard players operation @s mer_xpp = @s mer_xp
