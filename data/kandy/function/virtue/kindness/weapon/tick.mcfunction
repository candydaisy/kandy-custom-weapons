# Pre-virtue staves pick up the Kindness item data the first time they're held
execute as @a[tag=kandy.kindness.w] if items entity @s weapon.mainhand *[custom_data~{ability:"Lifebloom"}] unless items entity @s weapon.mainhand *[custom_data~{virtue:"kindness"}] run function kandy:virtue/kindness/weapon/stamp {tier:1,slot:"weapon.mainhand"}

scoreboard players add @a[tag=kandy.kindness.wi] lb_scd 0
# Mending Pulse ready again (kandy.cd.kindness counts down in virtue/tick, right after this)
execute as @a[scores={kandy.cd.kindness=1},tag=kandy.kindness.wi] at @s run playsound minecraft:block.azalea_leaves.place player @s ~ ~ ~ 1 1.4
scoreboard players remove @a[scores={lb_scd=1..}] lb_scd 1

# Right-click: the press itself is a Mending Pulse; keep holding 2s for a Sanctuary
scoreboard players add @a[scores={lb_use=1}] lb_hold 1
execute as @a[scores={lb_use=1,lb_hold=1}] at @s run function kandy:virtue/kindness/weapon/press
execute as @a[scores={lb_use=1,lb_hold=40}] at @s run function kandy:virtue/kindness/weapon/sanctuary
execute as @a[scores={lb_use=1,lb_hold=1..39}] at @s run particle minecraft:cherry_leaves ~ ~1 ~ 0.4 0.5 0.4 0 1
scoreboard players set @a[scores={lb_use=0}] lb_hold 0
scoreboard players set @a lb_use 0

# Sanctuary is an aura that follows its caster; its spirit wolves fade with it
execute as @a[scores={lb_sa=1..}] at @s run function kandy:virtue/kindness/weapon/sanct_tick
scoreboard players add @e[type=minecraft:wolf,tag=kandy.lb_spirit] lb_sa 0
scoreboard players remove @e[type=minecraft:wolf,tag=kandy.lb_spirit,scores={lb_sa=1..}] lb_sa 1
execute as @e[type=minecraft:wolf,tag=kandy.lb_spirit,scores={lb_sa=0}] at @s run function kandy:virtue/kindness/weapon/spirit_fade
