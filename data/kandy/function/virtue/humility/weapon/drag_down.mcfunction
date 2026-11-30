# Run as and at a creature caught in Event Horizon: no levitating, and if it's airborne it's dragged down
effect clear @s minecraft:levitation
execute if entity @s[nbt={OnGround:1b}] run return 0
execute if block ~ ~-0.4 ~ #kandy:passable run tp @s ~ ~-0.4 ~
# Each airborne foe counts once per Event Horizon
execute if entity @s[tag=kandy.hum_downed] run return 0
tag @s add kandy.hum_downed
execute as @p[tag=kandy.puller] at @s run function kandy:virtue/humility/weapon/downed
