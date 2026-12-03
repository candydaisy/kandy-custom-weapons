$item modify entity @s $(slot) {type:"minecraft:set_enchantments",enchantments:{"kandy:chain_momentum":1}}
function kandy:sin/greed/weapon/nofall
playsound minecraft:block.chain.break player @a[distance=..16] ~ ~ ~ 1 1.4
