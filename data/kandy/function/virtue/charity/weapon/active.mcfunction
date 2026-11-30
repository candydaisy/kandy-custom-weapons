# Active: blow the Warhorn. Sneaking: Gift of Shelter, otherwise Gift of Might. 60s cooldown (45s at tier 3), shared
function kandy:virtue/tier
function kandy:team/tag_allies {r:16}
execute store result score #n wh_tmp if entity @a[tag=kandy.ally]
tag @s add kandy.ally
tag @s add kandy.wh_caller
execute if predicate kandy:sneaking run function kandy:virtue/charity/weapon/rally
execute unless predicate kandy:sneaking run function kandy:virtue/charity/weapon/war_cry
# Open Hands (Sigil carried): a bite of saturation for everyone blessed
execute if entity @s[tag=kandy.charity.set] run effect give @a[tag=kandy.ally] minecraft:saturation 1 1 true
execute as @a[tag=kandy.ally] at @s run particle minecraft:dust{color:[1.0,0.88,0.3],scale:1.2} ~ ~1 ~ 0.4 0.6 0.4 0 12
execute as @a[tag=kandy.ally] at @s run particle minecraft:wax_on ~ ~1 ~ 0.4 0.6 0.4 0 6

scoreboard players set @s kandy.cd.charity 1200
execute if score @s kandy.vt matches 3 run scoreboard players set @s kandy.cd.charity 900
# Open Hands: 2s off per teammate blessed, down to 40s
scoreboard players operation #n wh_tmp *= #40 wh_tmp
execute if entity @s[tag=kandy.charity.set] run scoreboard players operation @s kandy.cd.charity -= #n wh_tmp
execute if score @s kandy.cd.charity matches ..799 run scoreboard players set @s kandy.cd.charity 800
scoreboard players operation @s kandy.cdmax.charity = @s kandy.cd.charity

# Each teammate blessed deepens a tier 1 horn (tier 2 after 30)
execute if score @s kandy.vt matches 1 as @a[tag=kandy.ally,tag=!kandy.wh_caller] as @p[tag=kandy.wh_caller] run function kandy:virtue/deed {virtue:"charity",need:30,what:"teammates blessed",name:"Charity",color:"#fcd34d"}
tag @a remove kandy.ally
tag @s remove kandy.wh_caller
return 1
