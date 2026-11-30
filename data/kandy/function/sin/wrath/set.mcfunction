# Advancement reward: the player took damage. Blind Fury (cleaver held + Berserker Token carried): pain feeds +5% Heat
advancement revoke @s only kandy:sin/wrath/hurt
execute unless entity @s[tag=kandy.wrath.set] run return 0
execute unless score @s pyro_od matches 0 run return 0
execute unless entity @s[tag=kandy.atonement.wrath] run scoreboard players add @s pyro_heat 5
# Patience's tax: half rate on average (a coin flip per hurt)
execute if entity @s[tag=kandy.atonement.wrath] if predicate kandy:half run scoreboard players add @s pyro_heat 5
execute if score @s pyro_heat matches 100.. at @s run function kandy:sin/wrath/weapon/overdrive
