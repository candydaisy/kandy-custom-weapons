# Run as and at a Longbow holder: foes (players, the only ones that sprint) sprinting within 5 blocks are thrown back
# shortcut: any sprinting foe in range counts, not only ones heading at you; add a facing check if it fires too often
function kandy:team/tag_allies {r:6}
tag @s add kandy.ecl_self
execute as @a[distance=0.1..5,predicate=kandy:hares_foot_sprinting,tag=!kandy.ally,tag=!kandy.ecl_self,tag=!kandy.immune] unless score @s ecl_push matches 1.. at @s facing entity @p[tag=kandy.ecl_self] feet rotated ~ 0 run function kandy:virtue/chastity/weapon/repel
tag @a remove kandy.ally
tag @s remove kandy.ecl_self
