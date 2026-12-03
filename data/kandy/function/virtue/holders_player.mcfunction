# Run as one player from virtue/holders
# Humility: World Breaker + Humble Stone
execute if items entity @s weapon.mainhand *[custom_data~{virtue:"humility",type:"weapon"}] run tag @s add kandy.humility.w
execute if items entity @s weapon.mainhand *[custom_data~{ability:"Gravity"}] run tag @s add kandy.humility.w
execute if items entity @s container.* *[custom_data~{virtue:"humility",type:"weapon"}] run tag @s add kandy.humility.wi
execute if items entity @s container.* *[custom_data~{ability:"Gravity"}] run tag @s add kandy.humility.wi
execute if items entity @s weapon.offhand *[custom_data~{virtue:"humility",type:"weapon"}] run tag @s add kandy.humility.wi
execute if items entity @s weapon.offhand *[custom_data~{ability:"Gravity"}] run tag @s add kandy.humility.wi
execute if items entity @s container.* *[custom_data~{virtue:"humility",type:"charm"}] run tag @s add kandy.humility.c
execute if items entity @s container.* *[custom_data~{charm:"PredatorsFang"}] run tag @s add kandy.humility.c
execute if items entity @s weapon.offhand *[custom_data~{virtue:"humility",type:"charm"}] run tag @s add kandy.humility.c
execute if items entity @s weapon.offhand *[custom_data~{charm:"PredatorsFang"}] run tag @s add kandy.humility.c

# Charity: Oathbound Warhorn + Merchant's Sigil
execute if items entity @s weapon.mainhand *[custom_data~{virtue:"charity",type:"weapon"}] run tag @s add kandy.charity.w
execute if items entity @s weapon.mainhand *[custom_data~{ability:"Warhorn"}] run tag @s add kandy.charity.w
# The Warhorn is blown from either hand
execute if items entity @s weapon.offhand *[custom_data~{virtue:"charity",type:"weapon"}] run tag @s add kandy.charity.w
execute if items entity @s weapon.offhand *[custom_data~{ability:"Warhorn"}] run tag @s add kandy.charity.w
execute if items entity @s container.* *[custom_data~{virtue:"charity",type:"weapon"}] run tag @s add kandy.charity.wi
execute if items entity @s container.* *[custom_data~{ability:"Warhorn"}] run tag @s add kandy.charity.wi
execute if items entity @s weapon.offhand *[custom_data~{virtue:"charity",type:"weapon"}] run tag @s add kandy.charity.wi
execute if items entity @s weapon.offhand *[custom_data~{ability:"Warhorn"}] run tag @s add kandy.charity.wi
execute if items entity @s container.* *[custom_data~{virtue:"charity",type:"charm"}] run tag @s add kandy.charity.c
execute if items entity @s container.* *[custom_data~{charm:"MerchantSigil"}] run tag @s add kandy.charity.c
execute if items entity @s weapon.offhand *[custom_data~{virtue:"charity",type:"charm"}] run tag @s add kandy.charity.c
execute if items entity @s weapon.offhand *[custom_data~{charm:"MerchantSigil"}] run tag @s add kandy.charity.c

# Chastity: Eclipse Longbow + Alchemist Catalyst
execute if items entity @s weapon.mainhand *[custom_data~{virtue:"chastity",type:"weapon"}] run tag @s add kandy.chastity.w
execute if items entity @s weapon.mainhand *[custom_data~{ability:"Eclipse"}] run tag @s add kandy.chastity.w
execute if items entity @s container.* *[custom_data~{virtue:"chastity",type:"weapon"}] run tag @s add kandy.chastity.wi
execute if items entity @s container.* *[custom_data~{ability:"Eclipse"}] run tag @s add kandy.chastity.wi
execute if items entity @s weapon.offhand *[custom_data~{virtue:"chastity",type:"weapon"}] run tag @s add kandy.chastity.wi
execute if items entity @s weapon.offhand *[custom_data~{ability:"Eclipse"}] run tag @s add kandy.chastity.wi
execute if items entity @s container.* *[custom_data~{virtue:"chastity",type:"charm"}] run tag @s add kandy.chastity.c
execute if items entity @s container.* *[custom_data~{charm:"AlchemistCatalyst"}] run tag @s add kandy.chastity.c
execute if items entity @s weapon.offhand *[custom_data~{virtue:"chastity",type:"charm"}] run tag @s add kandy.chastity.c
execute if items entity @s weapon.offhand *[custom_data~{charm:"AlchemistCatalyst"}] run tag @s add kandy.chastity.c

# Kindness: Lifebloom Staff + Beastmaster's Whistle
execute if items entity @s weapon.mainhand *[custom_data~{virtue:"kindness",type:"weapon"}] run tag @s add kandy.kindness.w
execute if items entity @s weapon.mainhand *[custom_data~{ability:"Lifebloom"}] run tag @s add kandy.kindness.w
execute if items entity @s container.* *[custom_data~{virtue:"kindness",type:"weapon"}] run tag @s add kandy.kindness.wi
execute if items entity @s container.* *[custom_data~{ability:"Lifebloom"}] run tag @s add kandy.kindness.wi
execute if items entity @s weapon.offhand *[custom_data~{virtue:"kindness",type:"weapon"}] run tag @s add kandy.kindness.wi
execute if items entity @s weapon.offhand *[custom_data~{ability:"Lifebloom"}] run tag @s add kandy.kindness.wi
execute if items entity @s container.* *[custom_data~{virtue:"kindness",type:"charm"}] run tag @s add kandy.kindness.c
execute if items entity @s container.* *[custom_data~{charm:"BeastmastersWhistle"}] run tag @s add kandy.kindness.c
execute if items entity @s weapon.offhand *[custom_data~{virtue:"kindness",type:"charm"}] run tag @s add kandy.kindness.c
execute if items entity @s weapon.offhand *[custom_data~{charm:"BeastmastersWhistle"}] run tag @s add kandy.kindness.c

# Temperance: Ascetic's Rosary (charm-only monastic virtue)
execute if items entity @s container.* *[custom_data~{virtue:"temperance",type:"charm"}] run tag @s add kandy.temperance.c
execute if items entity @s container.* *[custom_data~{charm:"ReapersKnuckle"}] run tag @s add kandy.temperance.c
execute if items entity @s weapon.offhand *[custom_data~{virtue:"temperance",type:"charm"}] run tag @s add kandy.temperance.c
execute if items entity @s weapon.offhand *[custom_data~{charm:"ReapersKnuckle"}] run tag @s add kandy.temperance.c

# Patience: Stormcaller Coil (charm-only monastic virtue)
execute if items entity @s container.* *[custom_data~{virtue:"patience",type:"charm"}] run tag @s add kandy.patience.c
execute if items entity @s container.* *[custom_data~{charm:"StormcallerCoil"}] run tag @s add kandy.patience.c
execute if items entity @s weapon.offhand *[custom_data~{virtue:"patience",type:"charm"}] run tag @s add kandy.patience.c
execute if items entity @s weapon.offhand *[custom_data~{charm:"StormcallerCoil"}] run tag @s add kandy.patience.c

# Diligence: Tempest Pike + Tinker's Whetstone
execute if items entity @s weapon.mainhand *[custom_data~{virtue:"diligence",type:"weapon"}] run tag @s add kandy.diligence.w
execute if items entity @s weapon.mainhand *[custom_data~{ability:"Tempest"}] run tag @s add kandy.diligence.w
execute if items entity @s container.* *[custom_data~{virtue:"diligence",type:"weapon"}] run tag @s add kandy.diligence.wi
execute if items entity @s container.* *[custom_data~{ability:"Tempest"}] run tag @s add kandy.diligence.wi
execute if items entity @s weapon.offhand *[custom_data~{virtue:"diligence",type:"weapon"}] run tag @s add kandy.diligence.wi
execute if items entity @s weapon.offhand *[custom_data~{ability:"Tempest"}] run tag @s add kandy.diligence.wi
execute if items entity @s container.* *[custom_data~{virtue:"diligence",type:"charm"}] run tag @s add kandy.diligence.c
execute if items entity @s container.* *[custom_data~{charm:"TinkersWhetstone"}] run tag @s add kandy.diligence.c
execute if items entity @s weapon.offhand *[custom_data~{virtue:"diligence",type:"charm"}] run tag @s add kandy.diligence.c
execute if items entity @s weapon.offhand *[custom_data~{charm:"TinkersWhetstone"}] run tag @s add kandy.diligence.c
