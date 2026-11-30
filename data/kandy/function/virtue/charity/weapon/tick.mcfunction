# Pre-virtue horns pick up the Charity item data the first time they're held (either hand)
execute as @a[tag=kandy.charity.w] if items entity @s weapon.mainhand *[custom_data~{ability:"Warhorn"}] unless items entity @s weapon.mainhand *[custom_data~{virtue:"charity"}] run function kandy:virtue/charity/weapon/stamp {tier:1,slot:"weapon.mainhand"}
execute as @a[tag=kandy.charity.w] if items entity @s weapon.offhand *[custom_data~{ability:"Warhorn"}] unless items entity @s weapon.offhand *[custom_data~{virtue:"charity"}] run function kandy:virtue/charity/weapon/stamp {tier:1,slot:"weapon.offhand"}

# Ready again (kandy.cd.charity counts down in virtue/tick, right after this)
execute as @a[scores={kandy.cd.charity=1},tag=kandy.charity.wi] at @s run playsound minecraft:item.goat_horn.sound.0 player @s ~ ~ ~ 0.3 1.6
# Blowing the Warhorn (either hand) is its active
execute as @a[scores={wh_used=1..},tag=kandy.charity.w] at @s run function kandy:virtue/active {virtue:"charity"}
scoreboard players set @a[scores={wh_used=1..}] wh_used 0

# Tier 3 Gift of Shelter keeps Wither off for 5s
execute as @a[scores={wh_purge=1..}] run effect clear @s minecraft:wither
scoreboard players remove @a[scores={wh_purge=1..}] wh_purge 1

# Benefactor: experience near the horn is richer and goes to your teammates
execute as @a[tag=kandy.charity.w] at @s run function kandy:virtue/charity/weapon/benefactor
