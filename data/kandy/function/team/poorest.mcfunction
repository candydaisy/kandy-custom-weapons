# Run as and at a player: tag their lowest-level teammate(s) within 16 blocks kandy.poorest (none without a team)
tag @a remove kandy.poorest
function kandy:team/tag_allies {r:16}
execute as @a[tag=kandy.ally] store result score @s kt_tmp run xp query @s levels
scoreboard players set #min kt_tmp 2147483647
scoreboard players operation #min kt_tmp < @a[tag=kandy.ally] kt_tmp
execute as @a[tag=kandy.ally] if score @s kt_tmp = #min kt_tmp run tag @s add kandy.poorest
tag @a remove kandy.ally
