# Run once per arrow, the tick after it spawns
tag @s add ecl.checked
execute if data entity @s weapon.components."minecraft:custom_data"{virtue:"chastity"} run tag @s add ecl.arrow
execute if data entity @s weapon.components."minecraft:custom_data"{ability:"Eclipse"} run tag @s add ecl.arrow
execute unless entity @s[tag=ecl.arrow] run return 0
data merge entity @s {PierceLevel:2b,damage:2.3d}

# Who shot it
data remove storage kandy:eclipse owner
data modify storage kandy:eclipse owner set from entity @s Owner
execute as @a[tag=kandy.chastity.wi] run function kandy:virtue/chastity/weapon/match_shooter
execute as @a[tag=ecl.shooter] run function kandy:virtue/tier
# Tier 2+: pierces one more
execute if entity @a[tag=ecl.shooter,scores={kandy.vt=2..}] run data merge entity @s {PierceLevel:3b}
# Full draw (critical arrow) with the Singularity ready: a Collapsing Singularity arrow
execute if data entity @s {crit:1b} if entity @a[tag=ecl.shooter,scores={kandy.cd.chastity=0}] at @s run function kandy:virtue/chastity/weapon/singular_arrow
tag @a remove ecl.shooter
