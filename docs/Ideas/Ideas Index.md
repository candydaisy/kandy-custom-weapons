---
type: moc
tags: [kandy, ideas]
---

# Custom Weapons & Charms (Ideas)

This directory contains design documents for custom weapons and passive charms for the **Kandy Custom Weapons** data pack.

Each item is crafted through the signature two-step system:
1. **Core Crafting:** 3×3 crafting table grid with rare materials.
2. **Smithing Forge:** Smithing table pairing Core + Base Item + Catalyst.

## How this folder is organized

| Folder | What's in it |
|---|---|
| `Sets/` | [[Seven Sins (design)]] (built) and [[Seven Virtues (design)]] (in progress) |
| `Relics/` | weapon designs built as relics |
| `Trinkets/` | charm designs built as trinkets |
| `Superseded/` | original designs of items later reworked into a sin; the sin design replaces them |

Each design note links to the item note it became, and back. All of them: [[Ideas.base]].

## Progress

Design docs for items already reworked into the Seven Sins are in `Superseded/` (listed below); the current design is [[Seven Sins (design)|Seven Sins]].

**Seven Sins: all nine are in the pack** (the seven, plus the two hidden ones). Each pairs a weapon and a charm with a set bonus, deed-based tiers 1-3, and its own active cooldown (`kandy.cd.<sin>`):

| Sin | Weapon | Charm |
| --- | --- | --- |
| Pride | Dragoon's Wyrmspear | Phoenix Plume |
| Greed | Chainwarden Arbalest | Plunderer's Coin |
| Lust | Blood Pact Blade | Hare's Foot |
| Envy | Falconer's Recurve | Watcher's Lens |
| Gluttony | Dagger of Lingering Souls | Hearthstone |
| Wrath | Pyroclast Cleaver | Berserker Token |
| Sloth | Abyssal Bulwark | Verdant Sprig |
| *Melancholy* (hidden) | Frostveil Scythe | Moonlit Pendant |
| *Vanity* (hidden) | Chronos Stiletto | Prism Mirror |

The hidden sins' recipes unlock only through their rituals (Melancholy: disc "11" in a jukebox at night, in the snow, alone, carrying a Sloth charm; Vanity: 10 hostile kills in a row untouched, carrying a Pride charm) and they're left out of `give_all`. Swiftwind is retired into Lust's Desire. Where the build differs from the spec is listed at the top of [[Seven Sins (design)|Seven Sins]]. Envy, Gluttony, Sloth, Melancholy and Vanity have only been tested on a server without players so far; their player-facing parts (deeds, set bonuses, the unlocks) still need an in-game pass.

**In the pack:** all eleven weapons from this folder (plus the original Swiftwind, now retired, Dagger of Lingering Souls, Blood Pact Blade and World Breaker) and all 27 charms.

**Everything in this folder is in the pack.** The six PvE-only charms (Angler's Lure, Harvester's Sheaf, Plunderer's Coin, Slayer's Tally, Beastmaster's Whistle, Wardlight Lantern) never affect players or PvP damage. They and the five newest weapons (Chainwarden Arbalest, Falconer's Recurve, Lifebloom Staff, Oathbound Warhorn, Dragoon's Wyrmspear) are untested in game so far.

The original weapons have no docs here; their latest changes:
- **World Breaker:** the sneak pull (Event Horizon) now lasts up to 5s with a 25s cooldown instead of running for as long as you sneak, and the midair sneak-attack slam deals +6 damage.
- **Sin weapons:** each one's active ability has its own cooldown instead of one shared by all sin weapons. Sin charms too: Phoenix Plume's Rebirth and Berserker Token's Frenzy no longer share a cooldown.
- **Blood Pact Blade:** while it bleeds you (2 hearts or less), each charged hit heals 2 hearts.

Pyroclast Cleaver shipped with a few changes from its design doc, mostly for PvP balance:
- 10 attack damage (not 11), 0.9 attack speed, 6s shield disable, Fire Resistance while held.
- +10% Heat per hit (not 20%); bonus fire damage +1 / +2 at 50%+ / +3 in Overdrive (not +2 / +4).
- Overdrive lasts 6s (not 8s) and gives Speed I only (no Strength); eruptions deal 4 damage (not 6).
- Magma Fissure: sneak + jump-attack only (sneaking cancels sprint), 8 damage / 16 with 50% Heat (not 12 / 24), 10s cooldown (not 6s).
- The Core is a structure block that looks like a magma block, so a plain magma block can't be used to forge it.
- Death message uses vanilla "burned to a crisp" text, and the molten blade is shown with particles; custom text or textures would need a resource pack.

The other five weapons also changed from their docs (Frostveil, Chronos and the Bulwark have since been reworked again as sins; these notes are their pre-sin versions):
- **Tempest Pike:** chain hits 2 targets within 6 blocks for 3 (not 3 / 8 / 4); Skyward Wrath is called with a sneaking charged melee hit or any thrown hit (detecting a sneak-throw wasn't reliable, so every throw counts while it's ready) and strikes the nearest other creature near your target instead of an aimed spot; Gale Surge is a fresh Jump press after 0.2s in the air (a trident's right-click is the throw), 6 blocks with a 4s cooldown (not 10 blocks / 3s); Skyward Wrath does 8 within 3 blocks on a 10s cooldown (not 14 / 4 / 6s) and the bolt is particles and thunder only, since a real bolt starts fires and converts mobs; +0.5 reach (not +1).
- **Frostveil Scythe:** diamond hoe only; 8 damage (not 8.5), +0.5 entity reach; -10% speed per stack instead of Slowness I-IV; Frozen Solid lasts 1.5s (not 2.5s) with a 5s re-freeze immunity, and frozen targets can still attack; Shatter is a flat 6 true damage + 3 splash (not +150% + 5); Frost Nova 5 blocks, 4 damage, +2 stacks, 8s cooldown (not 6 / 6 / +3 / 5s); ice spikes are particles only.
- **Eclipse Longbow:** arrows pierce up to 3 targets with vanilla damage +15% (not infinite pierce with 10 void damage); Darkness 1s on full-draw hits only; vortex 5 blocks, 2.5s, weak pull on players, 1 per pulse, 6 implosion, 12s cooldown (not 8 / 3.5s / full pull / 2 / 12 / 8s); Shadow Warp has a 10s cooldown (not 4s), only lands on safe spots, and doesn't keep momentum.
- **Chronos Stiletto:** 6 damage at 1.8 speed (not 7 at 2.0), +5% speed (not +10%); Paradox is 1.5 per stiletto hit, max 3 stacks (not 40% of all damage taken); rewind heals up to about 4 HP (player health can't be set directly), doesn't restore hunger, and has a 20s cooldown (not 15s); stasis on players is a 1s heavy slow, and frozen projectiles / buffered damage aren't implemented.
- **Abyssal Bulwark:** a datapack can't detect raising or releasing a shield, so Parry is "tap Sneak just before a blocked melee hit" and Tidal Surge is "Sneak + Jump"; Parry staggers with Slowness IV + Weakness II for 2s instead of a full stun, and doesn't re-enable a disabled shield (axes disable it for half as long instead); Resistance is capped at II (the doc's +1 per charge reached Resistance V, full immunity); surge 4/7/10 damage, ~90 degree cone, 7 blocks, 8s cooldown (not 6/12/20, 120 degrees, 8 blocks, no cooldown); knockback resistance +0.25, armor toughness +2 (not +0.4 / +3).

The 15 newer charms mostly follow their docs; the main differences:
- **Phoenix Plume:** the ring of fire uses vanilla `in_fire` damage, so fire-immune mobs ignore it.
- **Merchant's Sigil:** trade XP goes straight to you; the downside uses the vanilla `#minecraft:raiders` tag (includes ravagers and witches).
- **Watcher's Lens:** Hunter's Sense reveals any mob targeting you (angry wolves and golems too, never players); the creeper warning plays for targeting creepers within 5 blocks, since fuse state isn't readable.
- **Verdant Sprig / Moonlit Pendant / Enderbrace / Stormcaller Coil:** "under open sky" uses `can_see_sky`; weather is global, so rain checks also pass in deserts while it rains elsewhere.
- **Stormcaller Coil:** the discharge works on any charged hit (dealt 6+), and the storm strike is visual only.
- **Deepdelver Lamp:** ore outlines are visible to nearby players too.
- **Reaper's Knuckle:** souls are real max hearts (+1 per soul, up to 4) for 45s, each filled with a short Regeneration, instead of Absorption hearts for 30s.
- **Moonlit Pendant:** also gives +2 max hearts (4 health) through any Overworld night, roofed or not, so the doc's Nether Star catalyst pays off; the new hearts start empty.
- **Hare's Foot:** the Speed II burst is a +40% speed attribute for exactly 1.5s.
- **Hearthstone:** Regeneration near a hearth is topped up only when absent (~1 HP per 3-4s); food is detected with a tag of vanilla foods.
- **Prism Mirror / Predator's Fang:** damage taken is measured from health, and the extra damage is credited to you.
- **Tinker's Whetstone:** unlocks on getting an anvil or grindstone rather than using one.
- Cores use spawn eggs of low-value mobs (squid, bat, silverfish, endermite, cod, salmon, tropical fish, pufferfish, glow squid, frog, tadpole, chicken, rabbit, pig, sheep, axolotl) as templates.

The charms also changed from their docs, mostly toned down for PvP or limited by what a datapack can do:
- **Zephyr:** fall immunity via the fall_damage_multiplier attribute; glide via a gravity modifier while sneaking; shockwave 4 damage (not 6) with vanilla wind-charge knockback, 3s cooldown, hits players too.
- **Berserker:** Strength I + Speed I for 8s (not Strength II / Speed II / Haste II / Resistance I for 12s); lifesteal is Instant Health once per 3s on charged hits; 60s cooldown from trigger.
- **Abyssal Pearl:** mining speed via the submerged_mining_speed attribute (not Haste II); no Conduit Power; dash 8 blocks with a 5s cooldown (not 12 blocks / 3s).
- **Molten Core:** retaliation 2 damage + 4s fire with a 1s cooldown (not 4 damage + 6s); players can't be set on fire by commands; flaming arrows are extinguished, not deleted.
- **Void Talisman:** End Ward (enderman pacification) left out, it can't be done reliably; rescue cooldown 120s (not 60s); Overworld threshold Y -70 (not -60, which is inside bedrock); cloak needs a 2s sneak and breaks on attacking or taking damage.
- **Alchemist Catalyst:** weaker, shorter converted buffs with a 15s cooldown; Weakness is only cleansed (never becomes Strength); potion extension capped at 8 min; the Absorption heart became +1 max heart; Aura of Vitality dropped.
- Every core uses its own unobtainable item as the smithing template so a plain vanilla item can't forge it. Some cores (Molten Core, Alchemist, and the five newer weapons) use blocks that can be placed in survival, which loses the core but never drops a usable template.

---

## Custom Weapons

| Weapon | Status | Base Item | Theme / Element | Core Crafting | Playstyle & Signature Skill | Document |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Tempest Pike** | Implemented | Trident | Storms & Static Electricity | Heart of the Sea + Lightning Rods | Charged and thrown hits chain lightning to 2 nearby foes, Gale Surge midair dash (4s), sneak-hit or thrown Skyward Wrath bolt (10s). | [[Tempest Pike (design)\|design]] |
| **Frostveil Scythe** | Implemented | Diamond Hoe | Permafrost & Cryomancy | Blue Ice + Packed Ice + Snow | Hypothermia stacks (-10% speed each), Frozen Solid at 5 stacks, 6 true-damage Shatter, sneak-attack Frost Nova (8s). | [[Frostveil Scythe (design)\|design]] (old design, reworked into Sin of Melancholy, see [[Seven Sins (design)\|Seven Sins]]) |
| **Eclipse Longbow** | Implemented | Bow | Void Singularity & Shadow | Ender Eye + Crying Obsidian + Pearls | Arrows pierce 3 targets for +15%, full-draw Singularity Arrow vortex (12s), Shadow Warp to your arrow (10s, costs 2 HP). | [[Eclipse Longbow (design)\|design]] |
| **Pyroclast Cleaver** | Implemented | Netherite Axe | Volcanic Rupture & Magma | Respawn Anchor + Blaze Rods + Magma Cream | Heat gauge (+10% per hit), 6s Overdrive at 100% with eruptions, sneak + jump-attack Magma Fissure (10s), Overheat crash. | [[Pyroclast Cleaver (design)\|design]] (old design, reworked into Sin of Wrath, see [[Seven Sins (design)\|Seven Sins]]) |
| **Chronos Stiletto** | Implemented | Golden Sword | Time Dilation & Chronomancy | Recovery Compass + Clocks + Amethyst | Paradox delayed true damage (1.5 per stack, max 3), Temporal Anchor & Rewind (20s), crit Chrono Stasis. | [[Chronos Stiletto (design)\|design]] (old design, reworked into Sin of Vanity, see [[Seven Sins (design)\|Seven Sins]]) |
| **Abyssal Bulwark** | Implemented | Shield | Ocean Depths & Guard Counter | Sponge + Dark Prismarine + Prismarine Crystals | Blocking stores Pressure (max 5) and Resistance, Sneak-tap Parry stagger (4s), Sneak + Jump Tidal Surge cone (8s). | [[Abyssal Bulwark (design)\|design]] (old design, reworked into Sin of Sloth, see [[Seven Sins (design)\|Seven Sins]]) |
| **Chainwarden Arbalest** | Implemented | Crossbow | Chains & Grappling | Lodestone + Iron Chains + Tripwire Hooks | Bolts Shackle; a bolt hit Tethers (4s), Sneak to Reel it in or yourself to heavy targets; Grapple to a bolt in a block. | [[Chainwarden Arbalest (design)\|design]] (old design, reworked into Sin of Greed, see [[Seven Sins (design)\|Seven Sins]]) |
| **Falconer's Recurve** | Implemented | Bow | Falconry & Homing | Spyglass + Arrows + Feathers | Lock On while drawing, homing full-draw arrows (-15% damage), sneak-shot Falcon Volley; Blindness + Slowness II while locked. | [[Falconer's Recurve (design)\|design]] (old design, reworked into Sin of Envy, see [[Seven Sins (design)\|Seven Sins]]) |
| **Lifebloom Staff** | Implemented | Golden Hoe | Healer | Golden Apple + Glistering Melon + Flowering Azalea | Instant right-click Mending Pulse, hold for a 10s Sanctuary aura that follows you, charged hits on mobs heal your most hurt teammate. Team only. | [[Lifebloom Staff (design)\|design]] |
| **Oathbound Warhorn** | Implemented | Goat Horn | Support / Buffer | Bell + White Banners + Gold Ingots | War Cry (Strength III + Speed III, 10s), sneak Rally (cleanse + Resistance III, 10s), 90s shared. Team only. | [[Oathbound Warhorn (design)\|design]] |
| **Dragoon's Wyrmspear** | Implemented | Netherite Spear | Dragoon / Spear | Dragon's Breath + Phantom Membranes + End Rods | Puncture stacks on jabs, charge hits Skewer, Sneak + Jump Leap, hold Sneak to Dive. | [[Dragoon's Wyrmspear (design)\|design]] (old design, reworked into Sin of Pride, see [[Seven Sins (design)\|Seven Sins]]) |

---

## Custom Charms & Talismans

Charms are passive trinkets functioning when carried in the inventory (`container.*`) or in the offhand (`weapon.offhand`).

| Charm | Status | Base Item | Category / Focus | Key Powers & Effects Preset | Document |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Zephyr Charm** | Implemented | Feather | Fall Damage Immunity & Wind | **Zero Fall Damage:** fall damage is removed entirely.<br>**Kinetic Shockwave:** landing from 12+ blocks bursts for 4 damage and knockback (3s cooldown).<br>**Aerial Glide:** sneak while falling to slow your descent. | [[Zephyr Charm (design)\|design]] |
| **Berserker Token** | Implemented | Ghast Tear | Last-stand Frenzy & Lifesteal | **Battle Frenzy:** at 4 hearts or less, 8s of Strength I, Speed I and Night Vision.<br>**Vampirism:** charged hits during Frenzy heal 2 hearts (3s cooldown).<br>**Crash:** 3s of Slowness and Weakness afterwards; recharges in 60s. | [[Berserker Token (design)\|design]] (old design, reworked into Sin of Wrath, see [[Seven Sins (design)\|Seven Sins]]) |
| **Abyssal Pearl** | Implemented | Heart of the Sea | Oceanic Mastery | **Aquatic:** Water Breathing and Dolphin's Grace in water, Night Vision while submerged.<br>**Aqua Haste:** mine underwater as fast as on land.<br>**Bubble Burst:** double-tap Jump in water for an 8-block dash (5s cooldown). | [[Abyssal Pearl (design)\|design]] |
| **Molten Core** | Implemented | Magma Cream | Fire & Lava Mastery | **Thermal Immunity:** Fire Resistance while carried.<br>**Thermal Surge:** in lava, Speed II and slow Regeneration.<br>**Molten Retaliation:** melee attackers take 2 fire damage and catch fire (1s cooldown).<br>**Cinder Ward:** nearby fireballs fizzle, flaming arrows are snuffed. | [[Molten Core (design)\|design]] |
| **Void Talisman** | Implemented | Echo Shard | Void Protection & Stealth | **Void Rescue:** falling into the void (below Y -70 in the Overworld, Y -6 in the Nether, Y -10 in the End) returns you to safe ground (120s cooldown).<br>**Shadow Cloak:** sneak in low light for 2s to turn Invisible; standing up, attacking or getting hurt breaks it. | [[Void Talisman (design)\|design]] |
| **Alchemist Catalyst** | Implemented | Amethyst Shard | Debuff Cleansing & Potions | **Transmutation:** cleanses Poison, Wither, Slowness, Weakness, Mining Fatigue, Darkness and Blindness into brief buffs (15s cooldown).<br>**Potion Potency:** beneficial potions last 50% longer (max 8 min).<br>**Reserve:** carrying 3+ brewed potions gives +1 max heart. | [[Alchemist Catalyst (design)\|design]] |
| **Phoenix Plume** | Implemented | Blaze Powder | Last Stand & Rebirth | **Rebirth:** at 2 hearts, a healing surge (Regen III, Absorption II, Fire Resistance) and a 4-damage ring of fire (5 min cooldown).<br>**Downside:** -2 max hearts for 60s afterwards. | [[Phoenix Plume (design)\|design]] (old design, reworked into Sin of Pride, see [[Seven Sins (design)\|Seven Sins]]) |
| **Merchant's Sigil** | Implemented | Emerald | Trade & Fortune | **Guild Favor:** Hero of the Village I and Luck I while carried.<br>**Haggler's Bonus:** +3 XP per villager trade.<br>**Downside:** nearby illagers get Speed I. | [[Merchant's Sigil (design)\|design]] |
| **Watcher's Lens** | Implemented | Spyglass | Awareness & Target Marking | **Hunter's Sense:** mobs targeting you glow.<br>**Mark:** scope a creature for 1s to make it glow for 10s (20s cooldown).<br>**Downside:** marking makes you glow for 3s. | [[Watcher's Lens (design)\|design]] (old design, reworked into Sin of Envy, see [[Seven Sins (design)\|Seven Sins]]) |
| **Verdant Sprig** | Implemented | Stick | Nature's Mending & Rooted Stance | **Photosynthesis:** 1 HP every 5s on natural ground under open sky.<br>**Rooted Stance:** sneaking there gives +50% knockback resistance.<br>**Downside:** Hunger I after 60s without sky. | [[Verdant Sprig (design)\|design]] (old design, reworked into Sin of Sloth, see [[Seven Sins (design)\|Seven Sins]]) |
| **Stormcaller Coil** | Implemented | Copper Ingot | Static Charge & Storm Riding | **Static:** sprinting charges your next hit for +4 armor-piercing lightning damage and Slowness II.<br>**Storm Rider:** Speed I in rain.<br>**Downside:** 20% chance per 30s of being struck for 3 in thunderstorms. | [[Stormcaller Coil (design)\|design]] |
| **Deepdelver Lamp** | Implemented | Glowstone Dust | Underground Sight & Ore Pinging | **Cave Eyes:** Night Vision below Y 40 in the dark.<br>**Ore Ping:** sneak still 2s to outline ores within 6 blocks for 5s (30s cooldown).<br>**Downside:** you glow to other players while underground. | [[Deepdelver Lamp (design)\|design]] |
| **Reaper's Knuckle** | Implemented | Bone | Soul Harvest | **Soul Harvest:** each kill gives +1 max heart (max 4) for 45s, filled with a short Regeneration; player kills give all 4.<br>**Downside:** undead deal +1 damage to you. | [[Reaper's Knuckle (design)\|design]] |
| **Hare's Foot** | Implemented | Rabbit's Foot | Fleet-footed Agility | **Fleet Foot:** Jump Boost I and +10% speed.<br>**Hop Burst:** sprint-jumping gives Speed II for 1.5s (4s cooldown).<br>**Downside:** -2 armor. | [[Hare's Foot (design)\|design]] (old design, reworked into Sin of Lust, see [[Seven Sins (design)\|Seven Sins]]) |
| **Hearthstone** | Implemented | Charcoal | Well-fed Warmth | **Hearty Meals:** eating gives Saturation I for 2s.<br>**Hearthside:** Regeneration I near a lit campfire, furnace or smoker.<br>**Downside:** hunger drains ~20% faster. | [[Hearthstone (design)\|design]] (old design, reworked into Sin of Gluttony, see [[Seven Sins (design)\|Seven Sins]]) |
| **Wayfarer's Compass** | Implemented | Compass | Homeward Recall | **Homeward Recall:** sneak still 3s to teleport to your bed/anchor in the same dimension (10 min cooldown).<br>**Downside:** each recall costs 5 levels. | [[Wayfarer's Compass (design)\|design]] |
| **Prism Mirror** | Implemented | Nether Quartz | Projectile Reflection | **Reflection:** shooters take 30% of the projectile damage you take.<br>**Glancing Facet:** every 15s, one projectile hit is negated.<br>**Downside:** melee hits deal +1 damage to you. | [[Prism Mirror (design)\|design]] (old design, reworked into Sin of Vanity, see [[Seven Sins (design)\|Seven Sins]]) |
| **Predator's Fang** | Implemented | Flint | Execute the Wounded | **Execution:** +3 damage on charged hits vs targets below 30% health.<br>**Bloodscent:** execute kills give Speed I for 3s.<br>**Downside:** -2 max health. | [[Predator's Fang (design)\|design]] |
| **Moonlit Pendant** | Implemented | Firework Star | Night Hunter | **Moonlight:** Strength I and Night Vision at night under open sky; Speed I during a full moon.<br>**Night Vigor:** +2 max hearts through any Overworld night.<br>**Downside:** Slowness I and -10% attack speed in daylight. | [[Moonlit Pendant (design)\|design]] (old design, reworked into Sin of Melancholy, see [[Seven Sins (design)\|Seven Sins]]) |
| **Tinker's Whetstone** | Implemented | Brick | Field Repairs | **Field Mending:** +1 durability every 5s on your held item.<br>**Sharpen:** sneak still 2s for +1 attack damage for 20s (60s cooldown).<br>**Downside:** -10% attack speed. | [[Tinker's Whetstone (design)\|design]] |
| **Enderbrace** | Implemented | Popped Chorus Fruit | Short-range Blink | **Blink:** double-tap Sneak to teleport up to 10 blocks where you look (12s cooldown).<br>**Downside:** 2 damage every 2s in water or rain. | [[Enderbrace (design)\|design]] |
| **Angler's Lure** | Implemented | Lily Pad | Fishing (PvE-only) | **Lucky Waters:** Luck II with a rod in hand.<br>**Double Catch:** 20% chance of a second catch.<br>**Shore Lunch:** each catch restores 1 hunger.<br>**Downside:** Slowness I while holding a rod. | [[Angler's Lure (design)\|design]] |
| **Harvester's Sheaf** | Implemented | Wheat | Farming (PvE-only) | **Green Thumb:** crops within 5 blocks grow about twice as fast.<br>**Twin Births:** 25% chance of twins when breeding.<br>**Downside:** -1 attack damage. | [[Harvester's Sheaf (design)\|design]] |
| **Plunderer's Coin** | Implemented | Gold Nugget | Mob Loot (PvE-only) | **Double Plunder:** 25% chance a mob drops its loot twice (not bosses).<br>**Spoils:** +50% mob experience.<br>**Downside:** each mob kill costs 1 hunger. | [[Plunderer's Coin (design)\|design]] (old design, reworked into Sin of Greed, see [[Seven Sins (design)\|Seven Sins]]) |
| **Slayer's Tally** | Implemented | Paper | Monster Hunting (PvE-only) | **Notches:** +2% damage per kill against that kind of mob, up to +30%; shown on a boss bar.<br>**Downside:** dying wipes the tally. | [[Slayer's Tally (design)\|design]] |
| **Beastmaster's Whistle** | Implemented | Lead | Pets (PvE-only) | **Pack Leader:** wolves within 24 blocks get Resistance I and +3 damage vs mobs; calm pets regenerate.<br>**Recall:** sneak still 1s to bring all your pets (60s cooldown).<br>**Downside:** Weakness I for 30s when a pet dies. | [[Beastmaster's Whistle (design)\|design]] |
| **Wardlight Lantern** | Implemented | Soul Lantern | Monster Ward (PvE-only) | **Hallowed Ground:** no natural hostile spawns within 16 blocks.<br>**Searing Light:** undead within 6 blocks take 1 damage every 2s and glow.<br>**Downside:** Night Vision doesn't work on you. | [[Wardlight Lantern (design)\|design]] |

---

## Datapack Technical Integration
All items follow the same architecture:
- Checked each tick via `data/kandy/function/holders.mcfunction` using `custom_data~{ability:"..."}` or `{charm:"..."}`.
- Supports passive inventory carriers (`kandy.inv.*`) and active hand holders (`kandy.main.*`).
- Hit abilities fire from a `player_hurt_entity` advancement gated on `damage.dealt` (about 85% of full-charge damage) and `blocked: false`, so only fully charged, unblocked hits count.
- Extra damage that must land in the same tick as the hit uses a custom damage type in `#minecraft:bypasses_cooldown` (e.g. `kandy:magma`). Damage types only load when the world is opened, not on `/reload`.
- Every weapon needs `give` and `give_core` functions and a line in `kandy:menu` so it shows up in the chat menu.
- Charms are detected in `holders.mcfunction` as `kandy.charm.<key>` (inventory or offhand); each charm has `setup`, `tick`, `uninstall`, `give` and `give_core` functions wired into load/tick/uninstall.

---
Back to [[Home]] · [[Ideas.base]]
