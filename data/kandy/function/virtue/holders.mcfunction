# Once per tick, before sin/tick: who holds (.w, main hand), carries (.wi, anywhere) each virtue weapon, carries (.c) its charm, and has both (.set)
# Items forged before the virtues still count through their old ability/charm keys (as tier 1)
tag @a remove kandy.humility.w
tag @a remove kandy.humility.wi
tag @a remove kandy.humility.c
tag @a remove kandy.humility.set
tag @a remove kandy.charity.w
tag @a remove kandy.charity.wi
tag @a remove kandy.charity.c
tag @a remove kandy.charity.set
tag @a remove kandy.chastity.w
tag @a remove kandy.chastity.wi
tag @a remove kandy.chastity.c
tag @a remove kandy.chastity.set
tag @a remove kandy.kindness.w
tag @a remove kandy.kindness.wi
tag @a remove kandy.kindness.c
tag @a remove kandy.kindness.set
tag @a remove kandy.temperance.w
tag @a remove kandy.temperance.wi
tag @a remove kandy.temperance.c
tag @a remove kandy.temperance.set
tag @a remove kandy.patience.w
tag @a remove kandy.patience.wi
tag @a remove kandy.patience.c
tag @a remove kandy.patience.set
tag @a remove kandy.diligence.w
tag @a remove kandy.diligence.wi
tag @a remove kandy.diligence.c
tag @a remove kandy.diligence.set

# Players with no custom item at all skip every check
execute as @a if items entity @s container.* *[custom_data] run function kandy:virtue/holders_player
execute as @a unless items entity @s container.* *[custom_data] if items entity @s weapon.offhand *[custom_data] run function kandy:virtue/holders_player

# Virtues live in harmony: any number of virtue charms work together
tag @a[tag=kandy.humility.w,tag=kandy.humility.c] add kandy.humility.set
tag @a[tag=kandy.charity.w,tag=kandy.charity.c] add kandy.charity.set
tag @a[tag=kandy.chastity.w,tag=kandy.chastity.c] add kandy.chastity.set
tag @a[tag=kandy.kindness.w,tag=kandy.kindness.c] add kandy.kindness.set
tag @a[tag=kandy.diligence.w,tag=kandy.diligence.c] add kandy.diligence.set
# Monastic virtues have no weapon: their set is the charm with an ordinary item (no custom data) or nothing in the main hand
execute as @a[tag=kandy.temperance.c] unless items entity @s weapon.mainhand *[custom_data] run tag @s add kandy.temperance.set
execute as @a[tag=kandy.patience.c] unless items entity @s weapon.mainhand *[custom_data] run tag @s add kandy.patience.set
