# Run as a player holding a virtue weapon, after virtue/tier. The virtue grows with practice, counted on the weapon itself:
# function kandy:virtue/deed {virtue:"humility",need:15,what:"foes grounded",name:"Humility",color:"#d7ccc8"}
# At $(need) deeds the weapon rises one tier through its virtue's retier function, which also resets the count
# The weapon is read from the main hand, or from the offhand when that's where this virtue's weapon is (Warhorn)
data modify storage kandy:virtue up.slot set value "weapon.mainhand"
$execute unless items entity @s weapon.mainhand *[custom_data~{virtue:"$(virtue)"}] if items entity @s weapon.offhand *[custom_data~{virtue:"$(virtue)"}] run data modify storage kandy:virtue up.slot set value "weapon.offhand"
function kandy:util/held
execute if data storage kandy:virtue up{slot:"weapon.offhand"} run data modify storage kandy:held item set from entity @s equipment.offhand
execute store result score @s kandy.vdeed run data get storage kandy:held item.components."minecraft:custom_data".deeds
scoreboard players add @s kandy.vdeed 1
scoreboard players operation #up kandy.vdeed = @s kandy.vt
scoreboard players add #up kandy.vdeed 1
execute store result storage kandy:virtue up.tier int 1 run scoreboard players get #up kandy.vdeed
$execute if score @s kandy.vdeed matches $(need).. run return run function kandy:virtue/$(virtue)/weapon/retier with storage kandy:virtue up
data modify storage kandy:virtue deeds set value {}
execute store result storage kandy:virtue deeds.deeds int 1 run scoreboard players get @s kandy.vdeed
data modify storage kandy:virtue deeds.slot set from storage kandy:virtue up.slot
function kandy:sin/set_deeds with storage kandy:virtue deeds
$title @s actionbar [{text:"$(name) grows: ",color:"$(color)"},{score:{name:"@s",objective:"kandy.vdeed"},color:"white"},{text:"/$(need) $(what)",color:"white"}]
