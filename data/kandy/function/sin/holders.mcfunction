# Once per tick: who holds (.w, main hand), carries (.wi, anywhere) each sin weapon, carries (.c) its charm, and has both (.set)
# Items forged before the sins revamp still count through their old ability/charm keys (as tier 1)
tag @a remove kandy.atonement.pride
tag @a remove kandy.atonement.vanity
tag @a remove kandy.atonement.greed
tag @a remove kandy.atonement.lust
tag @a remove kandy.atonement.envy
tag @a remove kandy.atonement.gluttony
tag @a remove kandy.atonement.wrath
tag @a remove kandy.atonement.sloth
tag @a remove kandy.atonement.melancholy
tag @a remove kandy.wrath.w
tag @a remove kandy.wrath.wi
tag @a remove kandy.wrath.c
tag @a remove kandy.wrath.set
tag @a remove kandy.pride.w
tag @a remove kandy.pride.wi
tag @a remove kandy.pride.c
tag @a remove kandy.pride.set
tag @a remove kandy.greed.w
tag @a remove kandy.greed.wi
tag @a remove kandy.greed.c
tag @a remove kandy.greed.set
tag @a remove kandy.greed.t3
tag @a remove kandy.lust.w
tag @a remove kandy.lust.wi
tag @a remove kandy.lust.c
tag @a remove kandy.lust.set
tag @a remove kandy.envy.w
tag @a remove kandy.envy.wi
tag @a remove kandy.envy.c
tag @a remove kandy.envy.set
tag @a remove kandy.gluttony.w
tag @a remove kandy.gluttony.wi
tag @a remove kandy.gluttony.c
tag @a remove kandy.gluttony.set
tag @a remove kandy.sloth.w
tag @a remove kandy.sloth.wi
tag @a remove kandy.sloth.c
tag @a remove kandy.sloth.set
tag @a remove kandy.melancholy.w
tag @a remove kandy.melancholy.wi
tag @a remove kandy.melancholy.c
tag @a remove kandy.melancholy.set
tag @a remove kandy.melancholy.t3
tag @a remove kandy.vanity.w
tag @a remove kandy.vanity.wi
tag @a remove kandy.vanity.c
tag @a remove kandy.vanity.set

# Players with no custom item at all skip every check
execute as @a if items entity @s container.* *[custom_data] run function kandy:sin/holders_player
execute as @a unless items entity @s container.* *[custom_data] if items entity @s weapon.offhand *[custom_data] run function kandy:sin/holders_player

# The sins quarrel: carrying charms of two different sins turns every sin charm off
scoreboard players set @a kandy.n 0
scoreboard players add @a[tag=kandy.wrath.c] kandy.n 1
scoreboard players add @a[tag=kandy.pride.c] kandy.n 1
scoreboard players add @a[tag=kandy.greed.c] kandy.n 1
scoreboard players add @a[tag=kandy.lust.c] kandy.n 1
scoreboard players add @a[tag=kandy.envy.c] kandy.n 1
scoreboard players add @a[tag=kandy.gluttony.c] kandy.n 1
scoreboard players add @a[tag=kandy.sloth.c] kandy.n 1
scoreboard players add @a[tag=kandy.melancholy.c] kandy.n 1
scoreboard players add @a[tag=kandy.vanity.c] kandy.n 1
tellraw @a[scores={kandy.n=2..},tag=!kandy.quarrel] {text:"Your sins quarrel: no sin charm works while you carry two different sins.",color:"dark_red"}
tag @a[scores={kandy.n=2..}] add kandy.quarrel
tag @a[scores={kandy.n=..1}] remove kandy.quarrel
tag @a[tag=kandy.quarrel] remove kandy.wrath.c
tag @a[tag=kandy.quarrel] remove kandy.pride.c
tag @a[tag=kandy.quarrel] remove kandy.greed.c
tag @a[tag=kandy.quarrel] remove kandy.lust.c
tag @a[tag=kandy.quarrel] remove kandy.envy.c
tag @a[tag=kandy.quarrel] remove kandy.gluttony.c
tag @a[tag=kandy.quarrel] remove kandy.sloth.c
tag @a[tag=kandy.quarrel] remove kandy.melancholy.c
tag @a[tag=kandy.quarrel] remove kandy.vanity.c

# Atonement: a working sin charm carried with its opposing virtue charm cancels that sin's drawback (a quarrelling player has none)
tag @a[tag=kandy.pride.c,tag=kandy.humility.c] add kandy.atonement.pride
tag @a[tag=kandy.vanity.c,tag=kandy.humility.c] add kandy.atonement.vanity
tag @a[tag=kandy.greed.c,tag=kandy.charity.c] add kandy.atonement.greed
tag @a[tag=kandy.lust.c,tag=kandy.chastity.c] add kandy.atonement.lust
tag @a[tag=kandy.envy.c,tag=kandy.kindness.c] add kandy.atonement.envy
tag @a[tag=kandy.gluttony.c,tag=kandy.temperance.c] add kandy.atonement.gluttony
tag @a[tag=kandy.wrath.c,tag=kandy.patience.c] add kandy.atonement.wrath
tag @a[tag=kandy.sloth.c,tag=kandy.diligence.c] add kandy.atonement.sloth
tag @a[tag=kandy.melancholy.c,tag=kandy.diligence.c] add kandy.atonement.melancholy

tag @a[tag=kandy.wrath.w,tag=kandy.wrath.c] add kandy.wrath.set
tag @a[tag=kandy.pride.w,tag=kandy.pride.c] add kandy.pride.set
tag @a[tag=kandy.lust.w,tag=kandy.lust.c] add kandy.lust.set
tag @a[tag=kandy.envy.w,tag=kandy.envy.c] add kandy.envy.set
tag @a[tag=kandy.gluttony.w,tag=kandy.gluttony.c] add kandy.gluttony.set
tag @a[tag=kandy.sloth.w,tag=kandy.sloth.c] add kandy.sloth.set
tag @a[tag=kandy.melancholy.w,tag=kandy.melancholy.c] add kandy.melancholy.set
tag @a[tag=kandy.vanity.w,tag=kandy.vanity.c] add kandy.vanity.set
# Crossbows are often held in the offhand, so Greed's set counts either hand
execute as @a[tag=kandy.greed.c] if items entity @s weapon.* *[custom_data~{sin:"greed",type:"weapon"}] run tag @s add kandy.greed.set
execute as @a[tag=kandy.greed.c] if items entity @s weapon.* *[custom_data~{ability:"Chainwarden"}] run tag @s add kandy.greed.set
