# Run as a mace holder: count how long Sneak has been held; at 1s, Event Horizon (if not already pulling)
execute unless predicate kandy:sneaking run return run scoreboard players set @s grav_snk 0
scoreboard players add @s grav_snk 1
execute if score @s grav_snk matches 20 if score @s grav_vtx matches 0 at @s run function kandy:virtue/active {virtue:"humility"}
