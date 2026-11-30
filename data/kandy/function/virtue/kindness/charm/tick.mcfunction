# Every second: find each carrier's pets, buff the pack, mend the calm ones
scoreboard players add #t bst_t 1
execute if score #t bst_t matches 20.. run function kandy:virtue/kindness/charm/scan
execute if score #t bst_t matches 20.. run scoreboard players set #t bst_t 0

# Pack Leader: +3 damage, dropped while the wolf is going after a player
execute as @e[type=minecraft:wolf,tag=kandy.bst_pack] run function kandy:virtue/kindness/charm/fangs

# Shared Wound: carriers off cooldown take the wound of a teammate or pet within 16 blocks who falls to 2 hearts
execute as @a[tag=kandy.kindness.c,scores={kandy.ccd.kindness=0}] at @s run function kandy:virtue/kindness/charm/wound

# Recall: sneak still for 1s, 60s cooldown
execute as @a[tag=kandy.kindness.c,scores={bst_cd=1}] at @s run playsound minecraft:block.note_block.flute player @s ~ ~ ~ 0.6 1.4
scoreboard players remove @a[scores={bst_cd=1..}] bst_cd 1
execute as @a[tag=kandy.kindness.c] at @s run function kandy:virtue/kindness/charm/still
