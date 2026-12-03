# Run as one player from sin/holders
# Wrath: Pyroclast Cleaver + Berserker Token
execute if items entity @s weapon.mainhand *[custom_data~{sin:"wrath",type:"weapon"}] run tag @s add kandy.wrath.w
execute if items entity @s weapon.mainhand *[custom_data~{ability:"Pyroclast"}] run tag @s add kandy.wrath.w
execute if items entity @s container.* *[custom_data~{sin:"wrath",type:"weapon"}] run tag @s add kandy.wrath.wi
execute if items entity @s container.* *[custom_data~{ability:"Pyroclast"}] run tag @s add kandy.wrath.wi
execute if items entity @s weapon.offhand *[custom_data~{sin:"wrath",type:"weapon"}] run tag @s add kandy.wrath.wi
execute if items entity @s weapon.offhand *[custom_data~{ability:"Pyroclast"}] run tag @s add kandy.wrath.wi
execute if items entity @s container.* *[custom_data~{sin:"wrath",type:"charm"}] run tag @s add kandy.wrath.c
execute if items entity @s container.* *[custom_data~{charm:"Berserker"}] run tag @s add kandy.wrath.c
execute if items entity @s weapon.offhand *[custom_data~{sin:"wrath",type:"charm"}] run tag @s add kandy.wrath.c
execute if items entity @s weapon.offhand *[custom_data~{charm:"Berserker"}] run tag @s add kandy.wrath.c

# Pride: Dragoon's Wyrmspear + Phoenix Plume
execute if items entity @s weapon.mainhand *[custom_data~{sin:"pride",type:"weapon"}] run tag @s add kandy.pride.w
execute if items entity @s weapon.mainhand *[custom_data~{ability:"Dragoon"}] run tag @s add kandy.pride.w
execute if items entity @s container.* *[custom_data~{sin:"pride",type:"weapon"}] run tag @s add kandy.pride.wi
execute if items entity @s container.* *[custom_data~{ability:"Dragoon"}] run tag @s add kandy.pride.wi
execute if items entity @s weapon.offhand *[custom_data~{sin:"pride",type:"weapon"}] run tag @s add kandy.pride.wi
execute if items entity @s weapon.offhand *[custom_data~{ability:"Dragoon"}] run tag @s add kandy.pride.wi
execute if items entity @s container.* *[custom_data~{sin:"pride",type:"charm"}] run tag @s add kandy.pride.c
execute if items entity @s container.* *[custom_data~{charm:"PhoenixPlume"}] run tag @s add kandy.pride.c
execute if items entity @s weapon.offhand *[custom_data~{sin:"pride",type:"charm"}] run tag @s add kandy.pride.c
execute if items entity @s weapon.offhand *[custom_data~{charm:"PhoenixPlume"}] run tag @s add kandy.pride.c

# Greed: Chainwarden Arbalest + Plunderer's Coin (.t3: carrying a tier 3 arbalest, which deepens Gilded Weight)
execute if items entity @s weapon.mainhand *[custom_data~{sin:"greed",type:"weapon"}] run tag @s add kandy.greed.w
execute if items entity @s weapon.mainhand *[custom_data~{ability:"Chainwarden"}] run tag @s add kandy.greed.w
execute if items entity @s container.* *[custom_data~{sin:"greed",type:"weapon"}] run tag @s add kandy.greed.wi
execute if items entity @s container.* *[custom_data~{ability:"Chainwarden"}] run tag @s add kandy.greed.wi
execute if items entity @s weapon.offhand *[custom_data~{sin:"greed",type:"weapon"}] run tag @s add kandy.greed.wi
execute if items entity @s weapon.offhand *[custom_data~{ability:"Chainwarden"}] run tag @s add kandy.greed.wi
execute if items entity @s container.* *[custom_data~{sin:"greed",type:"weapon",tier:3}] run tag @s add kandy.greed.t3
execute if items entity @s weapon.offhand *[custom_data~{sin:"greed",type:"weapon",tier:3}] run tag @s add kandy.greed.t3
execute if items entity @s container.* *[custom_data~{sin:"greed",type:"charm"}] run tag @s add kandy.greed.c
execute if items entity @s container.* *[custom_data~{charm:"PlunderersCoin"}] run tag @s add kandy.greed.c
execute if items entity @s weapon.offhand *[custom_data~{sin:"greed",type:"charm"}] run tag @s add kandy.greed.c
execute if items entity @s weapon.offhand *[custom_data~{charm:"PlunderersCoin"}] run tag @s add kandy.greed.c

# Lust: Blood Pact Blade + Hare's Foot
execute if items entity @s weapon.mainhand *[custom_data~{sin:"lust",type:"weapon"}] run tag @s add kandy.lust.w
execute if items entity @s weapon.mainhand *[custom_data~{ability:"BloodPact"}] run tag @s add kandy.lust.w
execute if items entity @s container.* *[custom_data~{sin:"lust",type:"weapon"}] run tag @s add kandy.lust.wi
execute if items entity @s container.* *[custom_data~{ability:"BloodPact"}] run tag @s add kandy.lust.wi
execute if items entity @s weapon.offhand *[custom_data~{sin:"lust",type:"weapon"}] run tag @s add kandy.lust.wi
execute if items entity @s weapon.offhand *[custom_data~{ability:"BloodPact"}] run tag @s add kandy.lust.wi
execute if items entity @s container.* *[custom_data~{sin:"lust",type:"charm"}] run tag @s add kandy.lust.c
execute if items entity @s container.* *[custom_data~{charm:"HaresFoot"}] run tag @s add kandy.lust.c
execute if items entity @s weapon.offhand *[custom_data~{sin:"lust",type:"charm"}] run tag @s add kandy.lust.c
execute if items entity @s weapon.offhand *[custom_data~{charm:"HaresFoot"}] run tag @s add kandy.lust.c

# Envy: Falconer's Recurve + Watcher's Lens
execute if items entity @s weapon.mainhand *[custom_data~{sin:"envy",type:"weapon"}] run tag @s add kandy.envy.w
execute if items entity @s weapon.mainhand *[custom_data~{ability:"Falconer"}] run tag @s add kandy.envy.w
execute if items entity @s container.* *[custom_data~{sin:"envy",type:"weapon"}] run tag @s add kandy.envy.wi
execute if items entity @s container.* *[custom_data~{ability:"Falconer"}] run tag @s add kandy.envy.wi
execute if items entity @s weapon.offhand *[custom_data~{sin:"envy",type:"weapon"}] run tag @s add kandy.envy.wi
execute if items entity @s weapon.offhand *[custom_data~{ability:"Falconer"}] run tag @s add kandy.envy.wi
execute if items entity @s container.* *[custom_data~{sin:"envy",type:"charm"}] run tag @s add kandy.envy.c
execute if items entity @s container.* *[custom_data~{charm:"WatchersLens"}] run tag @s add kandy.envy.c
execute if items entity @s weapon.offhand *[custom_data~{sin:"envy",type:"charm"}] run tag @s add kandy.envy.c
execute if items entity @s weapon.offhand *[custom_data~{charm:"WatchersLens"}] run tag @s add kandy.envy.c

# Gluttony: Dagger of Lingering Souls + Hearthstone
execute if items entity @s weapon.mainhand *[custom_data~{sin:"gluttony",type:"weapon"}] run tag @s add kandy.gluttony.w
execute if items entity @s weapon.mainhand *[custom_data~{ability:"Echo"}] run tag @s add kandy.gluttony.w
execute if items entity @s container.* *[custom_data~{sin:"gluttony",type:"weapon"}] run tag @s add kandy.gluttony.wi
execute if items entity @s container.* *[custom_data~{ability:"Echo"}] run tag @s add kandy.gluttony.wi
execute if items entity @s weapon.offhand *[custom_data~{sin:"gluttony",type:"weapon"}] run tag @s add kandy.gluttony.wi
execute if items entity @s weapon.offhand *[custom_data~{ability:"Echo"}] run tag @s add kandy.gluttony.wi
execute if items entity @s container.* *[custom_data~{sin:"gluttony",type:"charm"}] run tag @s add kandy.gluttony.c
execute if items entity @s container.* *[custom_data~{charm:"Hearthstone"}] run tag @s add kandy.gluttony.c
execute if items entity @s weapon.offhand *[custom_data~{sin:"gluttony",type:"charm"}] run tag @s add kandy.gluttony.c
execute if items entity @s weapon.offhand *[custom_data~{charm:"Hearthstone"}] run tag @s add kandy.gluttony.c

# Sloth: Abyssal Bulwark (held in either hand) + Verdant Sprig
execute if items entity @s weapon.* *[custom_data~{sin:"sloth",type:"weapon"}] run tag @s add kandy.sloth.w
execute if items entity @s weapon.* *[custom_data~{ability:"Abyssal"}] run tag @s add kandy.sloth.w
execute if items entity @s container.* *[custom_data~{sin:"sloth",type:"weapon"}] run tag @s add kandy.sloth.wi
execute if items entity @s container.* *[custom_data~{ability:"Abyssal"}] run tag @s add kandy.sloth.wi
tag @s[tag=kandy.sloth.w] add kandy.sloth.wi
execute if items entity @s container.* *[custom_data~{sin:"sloth",type:"charm"}] run tag @s add kandy.sloth.c
execute if items entity @s container.* *[custom_data~{charm:"VerdantSprig"}] run tag @s add kandy.sloth.c
execute if items entity @s weapon.offhand *[custom_data~{sin:"sloth",type:"charm"}] run tag @s add kandy.sloth.c
execute if items entity @s weapon.offhand *[custom_data~{charm:"VerdantSprig"}] run tag @s add kandy.sloth.c

# Melancholy (hidden): Frostveil Scythe + Moonlit Pendant (.t3: carrying a tier 3 scythe, which deepens the daylight curse)
execute if items entity @s weapon.mainhand *[custom_data~{sin:"melancholy",type:"weapon"}] run tag @s add kandy.melancholy.w
execute if items entity @s weapon.mainhand *[custom_data~{ability:"Frostveil"}] run tag @s add kandy.melancholy.w
execute if items entity @s container.* *[custom_data~{sin:"melancholy",type:"weapon"}] run tag @s add kandy.melancholy.wi
execute if items entity @s container.* *[custom_data~{ability:"Frostveil"}] run tag @s add kandy.melancholy.wi
execute if items entity @s weapon.offhand *[custom_data~{sin:"melancholy",type:"weapon"}] run tag @s add kandy.melancholy.wi
execute if items entity @s weapon.offhand *[custom_data~{ability:"Frostveil"}] run tag @s add kandy.melancholy.wi
execute if items entity @s container.* *[custom_data~{sin:"melancholy",type:"weapon",tier:3}] run tag @s add kandy.melancholy.t3
execute if items entity @s weapon.offhand *[custom_data~{sin:"melancholy",type:"weapon",tier:3}] run tag @s add kandy.melancholy.t3
execute if items entity @s container.* *[custom_data~{sin:"melancholy",type:"charm"}] run tag @s add kandy.melancholy.c
execute if items entity @s container.* *[custom_data~{charm:"MoonlitPendant"}] run tag @s add kandy.melancholy.c
execute if items entity @s weapon.offhand *[custom_data~{sin:"melancholy",type:"charm"}] run tag @s add kandy.melancholy.c
execute if items entity @s weapon.offhand *[custom_data~{charm:"MoonlitPendant"}] run tag @s add kandy.melancholy.c

# Vanity (hidden): Chronos Stiletto + Prism Mirror
execute if items entity @s weapon.mainhand *[custom_data~{sin:"vanity",type:"weapon"}] run tag @s add kandy.vanity.w
execute if items entity @s weapon.mainhand *[custom_data~{ability:"Chronos"}] run tag @s add kandy.vanity.w
execute if items entity @s container.* *[custom_data~{sin:"vanity",type:"weapon"}] run tag @s add kandy.vanity.wi
execute if items entity @s container.* *[custom_data~{ability:"Chronos"}] run tag @s add kandy.vanity.wi
execute if items entity @s weapon.offhand *[custom_data~{sin:"vanity",type:"weapon"}] run tag @s add kandy.vanity.wi
execute if items entity @s weapon.offhand *[custom_data~{ability:"Chronos"}] run tag @s add kandy.vanity.wi
execute if items entity @s container.* *[custom_data~{sin:"vanity",type:"charm"}] run tag @s add kandy.vanity.c
execute if items entity @s container.* *[custom_data~{charm:"PrismMirror"}] run tag @s add kandy.vanity.c
execute if items entity @s weapon.offhand *[custom_data~{sin:"vanity",type:"charm"}] run tag @s add kandy.vanity.c
execute if items entity @s weapon.offhand *[custom_data~{charm:"PrismMirror"}] run tag @s add kandy.vanity.c
