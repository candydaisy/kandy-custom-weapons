# Run as and at a mightier foe: function kandy:virtue/humility/charm/humble {amt:1.6}
$damage @s $(amt) kandy:predators_fang_execute by @p[tag=kandy.hum_busy]
particle minecraft:dust{color:[0.8,0.7,0.5],scale:1.2} ~ ~1 ~ 0.3 0.4 0.3 0 10
playsound minecraft:block.heavy_core.place player @a[distance=..16] ~ ~ ~ 0.8 0.8
