# Advancement reward: a full-draw Longbow arrow hit something. Pure Light on everything it pierced
advancement revoke @s only kandy:virtue/chastity/hit
tag @s add kandy.attacker
execute as @e[distance=..64,tag=!kandy.attacker,nbt={HurtTime:10s}] if function kandy:util/hurt_by_attacker run tag @s add ecl.marked
tag @s remove kandy.attacker
effect give @e[tag=ecl.marked] minecraft:glowing 4 0
effect give @e[tag=ecl.marked] minecraft:weakness 4 0
execute as @e[tag=ecl.marked] at @s run particle minecraft:end_rod ~ ~1 ~ 0.3 0.5 0.3 0.02 10
# Players also lose one buff
scoreboard players set #pure ecl_tmp 0
execute as @a[tag=ecl.marked] at @s run function kandy:virtue/chastity/weapon/purify
# Bow in hand: buffs stripped deepen a tier 1 bow (with the Catalyst's cleanses, tier 2 after 25);
# full-draw hits deepen a tier 2 bow (tier 3 after 30, lost if you're struck in melee)
function kandy:virtue/tier
execute if entity @s[tag=kandy.chastity.w] if score @s kandy.vt matches 1 if score #pure ecl_tmp matches 1.. run function kandy:virtue/deed {virtue:"chastity",need:25,what:"cleanses",name:"Chastity",color:"#80deea"}
execute if entity @s[tag=kandy.chastity.w] if score @s kandy.vt matches 2 run function kandy:virtue/deed {virtue:"chastity",need:30,what:"full-draw hits, untouched",name:"Chastity",color:"#80deea"}
# Lets a Singularity tracker find what its arrow hit
tag @e[tag=ecl.marked] add ecl.recent
tag @e[tag=ecl.marked] remove ecl.marked
