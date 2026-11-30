# function kandy:virtue/kindness/weapon/healed {n:2}: run as a tier 1 staff holder, $(n) hearts healed count as that many deeds
$scoreboard players set #n lb_tmp $(n)
execute if score #n lb_tmp matches 1.. run function kandy:virtue/deed {virtue:"kindness",need:100,what:"hearts healed",name:"Kindness",color:"#95d5b2"}
execute if score #n lb_tmp matches 2.. run function kandy:virtue/deed {virtue:"kindness",need:100,what:"hearts healed",name:"Kindness",color:"#95d5b2"}
