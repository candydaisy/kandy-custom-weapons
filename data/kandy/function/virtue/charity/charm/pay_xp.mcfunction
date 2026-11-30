# Run as a Sigil carrier who owes #owe points (#owe x #per of the gain is settled)
scoreboard players operation #paid mer_t = #owe mer_t
scoreboard players operation #paid mer_t *= #per mer_t
scoreboard players operation @s mer_xa -= #paid mer_t
execute store result storage kandy:virtue tithe.n int 1 run scoreboard players get #owe mer_t
execute store result storage kandy:virtue tithe.neg int -1 run scoreboard players get #owe mer_t
function kandy:virtue/charity/charm/give_xp with storage kandy:virtue tithe
function kandy:virtue/charity/charm/paid
