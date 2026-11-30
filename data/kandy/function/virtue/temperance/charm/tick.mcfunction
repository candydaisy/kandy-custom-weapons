# Vow of Fasting: what was eaten this tick (a virtue's gift of food is let through)
execute as @a[tag=kandy.temperance.c] run function kandy:virtue/temperance/charm/fast
execute as @a[tag=!kandy.temperance.c] run scoreboard players operation @s asc_pf = @s asc_food
execute as @a[tag=kandy.temperance.c,scores={asc_gc=1..}] run function kandy:virtue/temperance/charm/forbidden
execute as @a[tag=kandy.temperance.c,scores={asc_eg=1..}] run function kandy:virtue/temperance/charm/forbidden
scoreboard players set @a asc_gc 0
scoreboard players set @a asc_eg 0
# No Absorption or Health Boost, unless a virtue gave it
execute as @a[tag=kandy.temperance.c] unless score @s kandy.vgift matches 1.. run effect clear @s minecraft:absorption
execute as @a[tag=kandy.temperance.c] unless score @s kandy.vgift matches 1.. run effect clear @s minecraft:health_boost

# Sustained Measure: 4 to 7 shanks (8-14 food) gives Resistance I and +5% speed
execute as @a[tag=kandy.temperance.c,scores={asc_food=8..14},tag=!kandy.asc_measure] run function kandy:virtue/temperance/charm/measure
execute as @a[tag=kandy.asc_measure] unless entity @s[tag=kandy.temperance.c,scores={asc_food=8..14}] run function kandy:virtue/temperance/charm/unmeasure
effect give @a[tag=kandy.asc_measure] minecraft:resistance 2 0 true

# Monastic palm: bare-handed with the Rosary, +4 damage
execute as @a[tag=kandy.temperance.set,tag=!kandy.asc_palm] unless items entity @s weapon.mainhand * run function kandy:virtue/temperance/charm/palm
execute as @a[tag=kandy.asc_palm] unless entity @s[tag=kandy.temperance.set] run function kandy:virtue/temperance/charm/unpalm
execute as @a[tag=kandy.asc_palm] if items entity @s weapon.mainhand * run function kandy:virtue/temperance/charm/unpalm

# Once a second: max health is capped at 10 hearts
scoreboard players add #t asc_t 1
execute if score #t asc_t matches 20.. as @a[tag=kandy.temperance.c] run function kandy:virtue/temperance/charm/cap
execute if score #t asc_t matches 20.. as @a[tag=!kandy.temperance.c] run attribute @s minecraft:max_health modifier remove kandy:ascetic_cap
execute if score #t asc_t matches 20.. run scoreboard players set #t asc_t 0
