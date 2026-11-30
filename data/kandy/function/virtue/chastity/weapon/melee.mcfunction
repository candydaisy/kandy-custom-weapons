# Advancement reward: struck in melee. A tier 2 bow in hand loses its progress toward tier 3
advancement revoke @s only kandy:virtue/chastity/melee
execute unless entity @s[tag=kandy.chastity.w] run return 0
function kandy:virtue/tier
execute unless score @s kandy.vt matches 2 run return 0
execute unless items entity @s weapon.mainhand *[custom_data~{virtue:"chastity"}] run return 0
function kandy:sin/set_deeds {deeds:0,slot:"weapon.mainhand"}
title @s actionbar {text:"Touched: your Chastity's progress is lost.",color:"#80deea"}
