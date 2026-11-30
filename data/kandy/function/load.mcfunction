tellraw @a [{"text":"Kandy Loaded!! "},{"text":"[Open menu]","color":"light_purple","click_event":{"action":"run_command","command":"/function kandy:menu"},"hover_event":{"action":"show_text","value":"Weapons and cores, one click away"}}]
function kandy:hud/setup
function kandy:team/setup
function kandy:sin/setup
function kandy:virtue/setup
function kandy:zephyr/setup
function kandy:abyssal_pearl/setup
function kandy:molten_core/setup
function kandy:void_talisman/setup
function kandy:deepdelver_lamp/setup
function kandy:wayfarers_compass/setup
function kandy:enderbrace/setup
function kandy:anglers_lure/setup
function kandy:harvesters_sheaf/setup
function kandy:slayers_tally/setup
function kandy:wardlight_lantern/setup

# A hit advancement stays granted if its reward function failed to run, which disables that weapon
advancement revoke @a only kandy:sin/lust/hit
advancement revoke @a only kandy:sin/lust/hurt
advancement revoke @a only kandy:sin/lust/using
advancement revoke @a only kandy:sin/lust/kill
advancement revoke @a only kandy:virtue/humility/hit
advancement revoke @a only kandy:virtue/humility/charm_hit
advancement revoke @a only kandy:virtue/charity/trade
advancement revoke @a only kandy:sin/wrath/hit
advancement revoke @a only kandy:sin/wrath/hurt
advancement revoke @a only kandy:sin/wrath/kill
advancement revoke @a only kandy:virtue/diligence/hit
advancement revoke @a only kandy:virtue/diligence/throw_hit
advancement revoke @a only kandy:virtue/chastity/hit
advancement revoke @a only kandy:virtue/chastity/hurt
advancement revoke @a only kandy:virtue/chastity/melee
advancement revoke @a only kandy:sin/greed/hit
advancement revoke @a only kandy:sin/greed/kill
advancement revoke @a only kandy:sin/greed/plunder
advancement revoke @a only kandy:virtue/kindness/hit
advancement revoke @a only kandy:virtue/kindness/using
advancement revoke @a only kandy:virtue/temperance/blow
advancement revoke @a only kandy:virtue/patience/hit
advancement revoke @a only kandy:virtue/patience/struck
advancement revoke @a only kandy:sin/pride/hit
advancement revoke @a only kandy:sin/pride/using
advancement revoke @a only kandy:sin/envy/hit
advancement revoke @a only kandy:sin/envy/kill
advancement revoke @a only kandy:sin/envy/expose
advancement revoke @a only kandy:sin/gluttony/hit
advancement revoke @a only kandy:sin/gluttony/using
advancement revoke @a only kandy:sin/gluttony/kill
advancement revoke @a only kandy:sin/gluttony/feast
advancement revoke @a only kandy:sin/gluttony/ate
advancement revoke @a only kandy:sin/sloth/block
advancement revoke @a only kandy:sin/sloth/parry
advancement revoke @a only kandy:sin/melancholy/hit
advancement revoke @a only kandy:sin/melancholy/kill
advancement revoke @a only kandy:sin/unlock/melancholy
advancement revoke @a only kandy:sin/vanity/hit
advancement revoke @a only kandy:sin/vanity/hurt
advancement revoke @a only kandy:sin/vanity/kill
advancement revoke @a only kandy:sin/unlock/vanity
advancement revoke @a only kandy:molten_core/retaliate
advancement revoke @a only kandy:slayers_tally/hit
advancement revoke @a only kandy:slayers_tally/kill
advancement revoke @a only kandy:void_talisman/attack
advancement revoke @a only kandy:void_talisman/hurt
advancement revoke @a only kandy:anglers_lure/catch
advancement revoke @a only kandy:harvesters_sheaf/bred

# Clear temporary command storage to prevent stale data blocking macro arguments
data remove storage kandy:void_talisman pos
data remove storage kandy:wayfarers_compass t
data remove storage kandy:wayfarers_compass r
data remove storage kandy:sheaf p
data remove storage kandy:sheaf d
data remove storage kandy:tally k
data remove storage kandy:tally b
data remove storage kandy:hud k

# Clean up modifiers left behind by older versions of the pack
execute as @a run attribute @s minecraft:attack_damage modifier remove minecraft:blood_dmg
# Predator's Fang's -2 max health, gone now that it is the Humble Stone
execute as @a run attribute @s minecraft:max_health modifier remove kandy:fang_gaunt
# Reaper's Knuckle souls, gone now that it is the Ascetic's Rosary
execute as @a run attribute @s minecraft:max_health modifier remove kandy:reapers_soul
execute as @a run attribute @s minecraft:attack_speed modifier remove minecraft:momentum
execute as @a run attribute @s minecraft:entity_interaction_range modifier remove minecraft:momentum
