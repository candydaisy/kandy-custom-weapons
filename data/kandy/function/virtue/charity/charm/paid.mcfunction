# Run as a Sigil carrier whose tithe just went out
particle minecraft:wax_on ~ ~1 ~ 0.3 0.4 0.3 0 3
# Tithes that reach a teammate deepen a tier 2 horn in hand (tier 3 after 100)
execute unless entity @a[tag=kandy.ally] run return 0
execute unless entity @s[tag=kandy.charity.w] run return 0
function kandy:virtue/tier
execute if score @s kandy.vt matches 2 run function kandy:virtue/deed {virtue:"charity",need:100,what:"tithes shared",name:"Charity",color:"#fcd34d"}
