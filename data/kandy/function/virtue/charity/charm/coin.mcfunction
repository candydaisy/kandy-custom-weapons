# function kandy:virtue/charity/charm/coin {item:"emerald",pick:"mer_pe",acc:"mer_ae"}: tithe one of these once enough were picked up
$scoreboard players operation @s $(acc) += @s $(pick)
$scoreboard players set @s $(pick) 0
$execute if score @s $(acc) >= #per mer_t run function kandy:virtue/charity/charm/pay_coin {item:"$(item)",acc:"$(acc)"}
