# Work out once per tick who holds (main hand) or carries (anywhere) each weapon
tag @a remove kandy.charm.zephyr
tag @a remove kandy.charm.abyssal_pearl
tag @a remove kandy.charm.molten_core
tag @a remove kandy.charm.void_talisman
tag @a remove kandy.charm.deepdelver_lamp
tag @a remove kandy.charm.wayfarers_compass
tag @a remove kandy.charm.enderbrace
tag @a remove kandy.charm.anglers_lure
tag @a remove kandy.charm.harvesters_sheaf
tag @a remove kandy.charm.slayers_tally
tag @a remove kandy.charm.wardlight_lantern
tag @a remove kandy.immune













# Players with no custom item at all skip every check
execute as @a if items entity @s container.* *[custom_data] run function kandy:holders_player
execute as @a unless items entity @s container.* *[custom_data] if items entity @s weapon.offhand *[custom_data] run function kandy:holders_player

# Creative/spectator players can't be pulled
tag @a[gamemode=creative] add kandy.immune
tag @a[gamemode=spectator] add kandy.immune
