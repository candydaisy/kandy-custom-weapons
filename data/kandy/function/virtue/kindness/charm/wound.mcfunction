# Run as and at a Whistle carrier off cooldown: the first teammate or own pet within 16 blocks at 2 hearts or less
# is healed 4 HP, and you take 4 (30s cooldown)
# shortcut: a datapack can't stop a blow mid-flight, so this catches the fall to 2 hearts, not the killing blow itself
function kandy:team/tag_allies {r:16}
execute as @a[tag=kandy.ally,scores={hp=1..4}] run tag @s add kandy.bst_saved
tag @a remove kandy.ally
scoreboard players operation #o bst_tmp = @s bst_id
execute unless entity @a[tag=kandy.bst_saved] as @e[type=#kandy:beastmasters_whistle_pets,distance=..16] if score @s bst_own = #o bst_tmp run function kandy:virtue/kindness/charm/pet_low
execute unless entity @e[tag=kandy.bst_saved] run return 0
execute as @e[tag=kandy.bst_saved,limit=1,sort=nearest] at @s run function kandy:virtue/kindness/charm/mend_wound
tag @e remove kandy.bst_saved
damage @s 4 minecraft:magic
scoreboard players set @s kandy.ccd.kindness 600
scoreboard players set @s kandy.ccdmax.kindness 600
playsound minecraft:entity.player.hurt player @a[distance=..16] ~ ~ ~ 0.6 0.8
# A save made with a tier 2 staff in hand deepens it (tier 3 after 10)
execute unless entity @s[tag=kandy.kindness.w] run return 0
function kandy:virtue/tier
execute if score @s kandy.vt matches 2 run function kandy:virtue/deed {virtue:"kindness",need:10,what:"lives shielded",name:"Kindness",color:"#95d5b2"}
