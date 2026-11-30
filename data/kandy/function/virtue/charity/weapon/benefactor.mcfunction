# Run as and at a Warhorn holder. Each new experience orb within 16 blocks is worth 50% more (rounded up), once
execute as @e[type=minecraft:experience_orb,distance=..16,tag=!kandy.wh_orb] run function kandy:virtue/charity/weapon/enrich
# With teammates near, the orbs fly to the closest of them instead of you
function kandy:team/tag_allies {r:16}
execute if entity @a[tag=kandy.ally] as @e[type=minecraft:experience_orb,distance=..16] at @s facing entity @p[tag=kandy.ally] eyes run tp @s ^ ^ ^0.4
tag @a remove kandy.ally
