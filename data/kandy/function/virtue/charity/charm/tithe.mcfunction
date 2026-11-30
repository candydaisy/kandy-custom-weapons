# Run as and at a Sigil carrier. With teammates within 16 blocks, 1 in 4 of what you pick up goes to one of them at random;
# alone, 1 in 5 is offered up and lost
function kandy:team/tag_allies {r:16}
scoreboard players set #per mer_t 5
execute if entity @a[tag=kandy.ally] run scoreboard players set #per mer_t 4

# XP gained since last tick (spending levels doesn't count) builds up what's owed, so small orbs count too
scoreboard players operation #d mer_t = @s mer_xp
scoreboard players operation #d mer_t -= @s mer_xpp
execute if score #d mer_t matches 1.. run scoreboard players operation @s mer_xa += #d mer_t
scoreboard players operation #owe mer_t = @s mer_xa
scoreboard players operation #owe mer_t /= #per mer_t
execute if score #owe mer_t matches 1.. run function kandy:virtue/charity/charm/pay_xp
scoreboard players operation @s mer_xpp = @s mer_xp

function kandy:virtue/charity/charm/coin {item:"emerald",pick:"mer_pe",acc:"mer_ae"}
function kandy:virtue/charity/charm/coin {item:"gold_ingot",pick:"mer_pg",acc:"mer_ag"}
function kandy:virtue/charity/charm/coin {item:"gold_nugget",pick:"mer_pn",acc:"mer_an"}
function kandy:virtue/charity/charm/coin {item:"raw_gold",pick:"mer_pr",acc:"mer_ar"}
tag @a remove kandy.ally
