# Run as and at a player struck by Pure Light: the first buff found is stripped
execute store success score #s ecl_tmp run effect clear @s minecraft:strength
execute if score #s ecl_tmp matches 1 run return run function kandy:virtue/chastity/weapon/purified
execute store success score #s ecl_tmp run effect clear @s minecraft:speed
execute if score #s ecl_tmp matches 1 run return run function kandy:virtue/chastity/weapon/purified
execute store success score #s ecl_tmp run effect clear @s minecraft:resistance
execute if score #s ecl_tmp matches 1 run return run function kandy:virtue/chastity/weapon/purified
execute store success score #s ecl_tmp run effect clear @s minecraft:regeneration
execute if score #s ecl_tmp matches 1 run return run function kandy:virtue/chastity/weapon/purified
execute store success score #s ecl_tmp run effect clear @s minecraft:absorption
execute if score #s ecl_tmp matches 1 run return run function kandy:virtue/chastity/weapon/purified
execute store success score #s ecl_tmp run effect clear @s minecraft:haste
execute if score #s ecl_tmp matches 1 run return run function kandy:virtue/chastity/weapon/purified
execute store success score #s ecl_tmp run effect clear @s minecraft:jump_boost
execute if score #s ecl_tmp matches 1 run return run function kandy:virtue/chastity/weapon/purified
execute store success score #s ecl_tmp run effect clear @s minecraft:fire_resistance
execute if score #s ecl_tmp matches 1 run return run function kandy:virtue/chastity/weapon/purified
execute store success score #s ecl_tmp run effect clear @s minecraft:invisibility
execute if score #s ecl_tmp matches 1 run return run function kandy:virtue/chastity/weapon/purified
execute store success score #s ecl_tmp run effect clear @s minecraft:health_boost
execute if score #s ecl_tmp matches 1 run return run function kandy:virtue/chastity/weapon/purified
execute store success score #s ecl_tmp run effect clear @s minecraft:slow_falling
execute if score #s ecl_tmp matches 1 run return run function kandy:virtue/chastity/weapon/purified
