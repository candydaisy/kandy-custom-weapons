# Advancement reward: the player completed a villager trade. With the Sigil (every 5s at most): an emerald for you,
# 3 XP for each teammate within 16 blocks
advancement revoke @s only kandy:virtue/charity/trade
execute unless entity @s[tag=kandy.charity.c] run return 0
execute if score @s mer_cd matches 1.. run return 0
scoreboard players set @s mer_cd 100
give @s minecraft:emerald 1
execute at @s run function kandy:team/tag_allies {r:16}
xp add @a[tag=kandy.ally] 3 points
tag @a remove kandy.ally
playsound minecraft:entity.experience_orb.pickup player @s ~ ~ ~ 0.6 1.4
