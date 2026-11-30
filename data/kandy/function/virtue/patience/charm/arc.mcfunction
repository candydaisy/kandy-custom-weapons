# Run as the attacker: function kandy:virtue/patience/charm/arc {amt:4}
$damage @s $(amt) kandy:tempest_lightning by @p[tag=kandy.stc_busy]
execute at @s facing entity @p[tag=kandy.stc_busy] feet rotated ~ 0 if block ^ ^ ^-1.5 #kandy:passable if block ^ ^1 ^-1.5 #kandy:passable run tp @s ^ ^ ^-1.5
execute at @s run particle minecraft:electric_spark ~ ~1 ~ 0.3 0.6 0.3 0.3 30
