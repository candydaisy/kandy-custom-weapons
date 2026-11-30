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

# Humility: World Breaker + Humble Stone
execute as @a if items entity @s weapon.mainhand *[custom_data~{virtue:"humility",type:"weapon"}] run tag @s add kandy.humility.w
execute as @a if items entity @s weapon.mainhand *[custom_data~{ability:"Gravity"}] run tag @s add kandy.humility.w
execute as @a if items entity @s container.* *[custom_data~{virtue:"humility",type:"weapon"}] run tag @s add kandy.humility.wi
execute as @a if items entity @s container.* *[custom_data~{ability:"Gravity"}] run tag @s add kandy.humility.wi
execute as @a if items entity @s weapon.offhand *[custom_data~{virtue:"humility",type:"weapon"}] run tag @s add kandy.humility.wi
execute as @a if items entity @s weapon.offhand *[custom_data~{ability:"Gravity"}] run tag @s add kandy.humility.wi
execute as @a if items entity @s container.* *[custom_data~{virtue:"humility",type:"charm"}] run tag @s add kandy.humility.c
execute as @a if items entity @s container.* *[custom_data~{charm:"PredatorsFang"}] run tag @s add kandy.humility.c
execute as @a if items entity @s weapon.offhand *[custom_data~{virtue:"humility",type:"charm"}] run tag @s add kandy.humility.c
execute as @a if items entity @s weapon.offhand *[custom_data~{charm:"PredatorsFang"}] run tag @s add kandy.humility.c

# Charity: Oathbound Warhorn + Merchant's Sigil
execute as @a if items entity @s weapon.mainhand *[custom_data~{virtue:"charity",type:"weapon"}] run tag @s add kandy.charity.w
execute as @a if items entity @s weapon.mainhand *[custom_data~{ability:"Warhorn"}] run tag @s add kandy.charity.w
# The Warhorn is blown from either hand
execute as @a if items entity @s weapon.offhand *[custom_data~{virtue:"charity",type:"weapon"}] run tag @s add kandy.charity.w
execute as @a if items entity @s weapon.offhand *[custom_data~{ability:"Warhorn"}] run tag @s add kandy.charity.w
execute as @a if items entity @s container.* *[custom_data~{virtue:"charity",type:"weapon"}] run tag @s add kandy.charity.wi
execute as @a if items entity @s container.* *[custom_data~{ability:"Warhorn"}] run tag @s add kandy.charity.wi
execute as @a if items entity @s weapon.offhand *[custom_data~{virtue:"charity",type:"weapon"}] run tag @s add kandy.charity.wi
execute as @a if items entity @s weapon.offhand *[custom_data~{ability:"Warhorn"}] run tag @s add kandy.charity.wi
execute as @a if items entity @s container.* *[custom_data~{virtue:"charity",type:"charm"}] run tag @s add kandy.charity.c
execute as @a if items entity @s container.* *[custom_data~{charm:"MerchantSigil"}] run tag @s add kandy.charity.c
execute as @a if items entity @s weapon.offhand *[custom_data~{virtue:"charity",type:"charm"}] run tag @s add kandy.charity.c
execute as @a if items entity @s weapon.offhand *[custom_data~{charm:"MerchantSigil"}] run tag @s add kandy.charity.c

# Chastity: Eclipse Longbow + Alchemist Catalyst
execute as @a if items entity @s weapon.mainhand *[custom_data~{virtue:"chastity",type:"weapon"}] run tag @s add kandy.chastity.w
execute as @a if items entity @s weapon.mainhand *[custom_data~{ability:"Eclipse"}] run tag @s add kandy.chastity.w
execute as @a if items entity @s container.* *[custom_data~{virtue:"chastity",type:"weapon"}] run tag @s add kandy.chastity.wi
execute as @a if items entity @s container.* *[custom_data~{ability:"Eclipse"}] run tag @s add kandy.chastity.wi
execute as @a if items entity @s weapon.offhand *[custom_data~{virtue:"chastity",type:"weapon"}] run tag @s add kandy.chastity.wi
execute as @a if items entity @s weapon.offhand *[custom_data~{ability:"Eclipse"}] run tag @s add kandy.chastity.wi
execute as @a if items entity @s container.* *[custom_data~{virtue:"chastity",type:"charm"}] run tag @s add kandy.chastity.c
execute as @a if items entity @s container.* *[custom_data~{charm:"AlchemistCatalyst"}] run tag @s add kandy.chastity.c
execute as @a if items entity @s weapon.offhand *[custom_data~{virtue:"chastity",type:"charm"}] run tag @s add kandy.chastity.c
execute as @a if items entity @s weapon.offhand *[custom_data~{charm:"AlchemistCatalyst"}] run tag @s add kandy.chastity.c

# Kindness: Lifebloom Staff + Beastmaster's Whistle
execute as @a if items entity @s weapon.mainhand *[custom_data~{virtue:"kindness",type:"weapon"}] run tag @s add kandy.kindness.w
execute as @a if items entity @s weapon.mainhand *[custom_data~{ability:"Lifebloom"}] run tag @s add kandy.kindness.w
execute as @a if items entity @s container.* *[custom_data~{virtue:"kindness",type:"weapon"}] run tag @s add kandy.kindness.wi
execute as @a if items entity @s container.* *[custom_data~{ability:"Lifebloom"}] run tag @s add kandy.kindness.wi
execute as @a if items entity @s weapon.offhand *[custom_data~{virtue:"kindness",type:"weapon"}] run tag @s add kandy.kindness.wi
execute as @a if items entity @s weapon.offhand *[custom_data~{ability:"Lifebloom"}] run tag @s add kandy.kindness.wi
execute as @a if items entity @s container.* *[custom_data~{virtue:"kindness",type:"charm"}] run tag @s add kandy.kindness.c
execute as @a if items entity @s container.* *[custom_data~{charm:"BeastmastersWhistle"}] run tag @s add kandy.kindness.c
execute as @a if items entity @s weapon.offhand *[custom_data~{virtue:"kindness",type:"charm"}] run tag @s add kandy.kindness.c
execute as @a if items entity @s weapon.offhand *[custom_data~{charm:"BeastmastersWhistle"}] run tag @s add kandy.kindness.c

# Temperance: Ascetic's Rosary (charm-only monastic virtue)
execute as @a if items entity @s container.* *[custom_data~{virtue:"temperance",type:"charm"}] run tag @s add kandy.temperance.c
execute as @a if items entity @s container.* *[custom_data~{charm:"ReapersKnuckle"}] run tag @s add kandy.temperance.c
execute as @a if items entity @s weapon.offhand *[custom_data~{virtue:"temperance",type:"charm"}] run tag @s add kandy.temperance.c
execute as @a if items entity @s weapon.offhand *[custom_data~{charm:"ReapersKnuckle"}] run tag @s add kandy.temperance.c

# Patience: Stormcaller Coil (charm-only monastic virtue)
execute as @a if items entity @s container.* *[custom_data~{virtue:"patience",type:"charm"}] run tag @s add kandy.patience.c
execute as @a if items entity @s container.* *[custom_data~{charm:"StormcallerCoil"}] run tag @s add kandy.patience.c
execute as @a if items entity @s weapon.offhand *[custom_data~{virtue:"patience",type:"charm"}] run tag @s add kandy.patience.c
execute as @a if items entity @s weapon.offhand *[custom_data~{charm:"StormcallerCoil"}] run tag @s add kandy.patience.c

# Diligence: Tempest Pike + Tinker's Whetstone
execute as @a if items entity @s weapon.mainhand *[custom_data~{virtue:"diligence",type:"weapon"}] run tag @s add kandy.diligence.w
execute as @a if items entity @s weapon.mainhand *[custom_data~{ability:"Tempest"}] run tag @s add kandy.diligence.w
execute as @a if items entity @s container.* *[custom_data~{virtue:"diligence",type:"weapon"}] run tag @s add kandy.diligence.wi
execute as @a if items entity @s container.* *[custom_data~{ability:"Tempest"}] run tag @s add kandy.diligence.wi
execute as @a if items entity @s weapon.offhand *[custom_data~{virtue:"diligence",type:"weapon"}] run tag @s add kandy.diligence.wi
execute as @a if items entity @s weapon.offhand *[custom_data~{ability:"Tempest"}] run tag @s add kandy.diligence.wi
execute as @a if items entity @s container.* *[custom_data~{virtue:"diligence",type:"charm"}] run tag @s add kandy.diligence.c
execute as @a if items entity @s container.* *[custom_data~{charm:"TinkersWhetstone"}] run tag @s add kandy.diligence.c
execute as @a if items entity @s weapon.offhand *[custom_data~{virtue:"diligence",type:"charm"}] run tag @s add kandy.diligence.c
execute as @a if items entity @s weapon.offhand *[custom_data~{charm:"TinkersWhetstone"}] run tag @s add kandy.diligence.c

# Virtues live in harmony: any number of virtue charms work together
tag @a[tag=kandy.humility.w,tag=kandy.humility.c] add kandy.humility.set
tag @a[tag=kandy.charity.w,tag=kandy.charity.c] add kandy.charity.set
tag @a[tag=kandy.chastity.w,tag=kandy.chastity.c] add kandy.chastity.set
tag @a[tag=kandy.kindness.w,tag=kandy.kindness.c] add kandy.kindness.set
tag @a[tag=kandy.diligence.w,tag=kandy.diligence.c] add kandy.diligence.set
# Monastic virtues have no weapon: their set is the charm with an ordinary item (no custom data) or nothing in the main hand
execute as @a[tag=kandy.temperance.c] unless items entity @s weapon.mainhand *[custom_data] run tag @s add kandy.temperance.set
execute as @a[tag=kandy.patience.c] unless items entity @s weapon.mainhand *[custom_data] run tag @s add kandy.patience.set
