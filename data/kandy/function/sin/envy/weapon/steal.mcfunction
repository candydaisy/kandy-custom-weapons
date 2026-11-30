# function kandy:sin/envy/weapon/steal {e:"speed"}: run as the target, move that effect (same level) to kandy.envy_thief
$execute unless data entity @s active_effects[{id:"minecraft:$(e)"}] run return 0
$data modify storage kandy:envy fx.e set value "$(e)"
$execute store result storage kandy:envy fx.amp int 1 run data get entity @s active_effects[{id:"minecraft:$(e)"}].amplifier
# Kindness's tax: the buff is copied, not stolen, and shared with your teammates within 16 blocks instead of you
execute if entity @p[tag=kandy.envy_thief,tag=kandy.atonement.envy] run return run function kandy:sin/envy/weapon/share
$effect clear @s minecraft:$(e)
execute as @p[tag=kandy.envy_thief] run function kandy:sin/envy/weapon/gain with storage kandy:envy fx
scoreboard players add #n envy_tmp 1
