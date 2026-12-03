# kandy-custom-weapons

A custom weapons data pack for Minecraft Java Edition 26.1 – 26.3 (data pack format 101 – 121).

## Installing

Drop the pack folder (or zip) into your world's `datapacks` folder and run `/reload`.

## Crafting

Each weapon is made in two steps:

1. **Craft a Core** at a crafting table. The recipe shows up in your recipe book once you pick up its key material.
2. **Forge it** at a smithing table: put the Core in the template slot, the plain weapon in the base slot, and the extra item in the addition slot.

The weapon keeps its enchantments, but forged weapons can't be used in an anvil, so **enchant first, then forge**.

| Core               | Recipe (crafting table)                                                                         | Unlocks when you get                                 | Forge with (smithing table)      |
| ------------------ | ----------------------------------------------------------------------------------------------- | ---------------------------------------------------- | -------------------------------- |
| **Soul Core**      | Sculk Catalyst center, 4 Ghast Tears on the sides, 4 Echo Shards in the corners                 | Echo Shard                                           | Golden Sword + Block of Gold     |
| **Blood Core**     | Wither Skeleton Skull center, 4 Redstone Blocks on the sides, 4 Nether Wart in the corners      | Wither Skeleton Skull                                | Netherite Sword + Golden Apple   |
| **Humility Core**  | Nether Star center, 4 Crying Obsidian on the sides, 4 Obsidian in the corners                   | Nether Star                                          | Mace + Anvil                     |
| **Pyroclast Core** | Respawn Anchor center, 4 Magma Cream on the sides, 4 Blaze Rods in the corners                  | Lava Bucket in the Nether, or killing a Magma Cube   | Netherite Axe + Fire Charge      |
| **Tempest Core**   | Heart of the Sea center, 4 Lightning Rods on the sides, 4 Copper Blocks in the corners          | Lightning Rod or Heart of the Sea                    | Trident + Nautilus Shell         |
| **Glacial Core**   | Blue Ice center, 4 Packed Ice on the sides, 4 Snow Blocks in the corners                        | Hidden: the Melancholy ritual (see Sins)             | Diamond Hoe + Powder Snow Bucket |
| **Chastity Core**  | Ender Eye center, 4 Crying Obsidian on the sides, 4 Ender Pearls in the corners                 | Ender Eye or Dragon's Breath                         | Bow + Dragon's Breath            |
| **Chronos Core**   | Recovery Compass center, 4 Clocks on the sides, 4 Amethyst Shards in the corners                | Hidden: the Vanity streak (see Sins)                 | Golden Sword + Echo Shard        |
| **Abyssal Core**   | Sponge center, 4 Dark Prismarine on the sides, 4 Prismarine Crystals in the corners             | Killing an Elder Guardian or getting Dark Prismarine | Shield + Heart of the Sea        |
| **Chain Core**     | Lodestone center, 4 Iron Chains on the sides, 4 Tripwire Hooks in the corners                   | Killing a Pillager or getting a Lodestone            | Crossbow + Lead                  |
| **Falcon Core**    | Spyglass center, 4 Arrows on the sides, 4 Feathers in the corners                               | Killing a Phantom or getting a Spyglass              | Bow + Phantom Membrane           |
| **Bloom Core**     | Golden Apple center, 4 Glistering Melon Slices on the sides, 4 Flowering Azaleas in the corners | Brewing any potion or getting a Golden Apple         | Golden Hoe + Honeycomb           |
| **Charity Core**   | Bell center, 4 White Banners on the sides, 4 Gold Ingots in the corners                         | Getting a Goat Horn or winning a Raid                | Goat Horn + Totem of Undying     |
| **Wyrm Core**      | Dragon's Breath center, 4 Phantom Membranes on the sides, 4 End Rods in the corners             | Getting any Spear or entering the End                | Netherite Spear + Shulker Shell  |

Operators can also skip crafting: `/function kandy:menu` opens a clickable chat menu that hands out every weapon, charm and core, or use the give functions directly: sin items live under `kandy:sin/<sin>/weapon/` and `kandy:sin/<sin>/charm/`, virtue items under `kandy:virtue/<virtue>/weapon/` and `kandy:virtue/<virtue>/charm/`, trinkets under `kandy:<trinket>/` (each has `give` and `give_core`). `/function kandy:give_all` gives every weapon and charm at once (37 items), and `/function kandy:give_all_cores` gives every core.

Weapon abilities only trigger on fully charged hits that aren't blocked by a shield, so spam-clicking won't apply them.

## Sins

The pack is built around the Seven Deadly Sins (design: `docs/Ideas/Sets/Seven Sins (design).md`). Each sin pairs a weapon (held) with a charm (carried); having both gives a set bonus. All nine are in (the seven, plus the hidden Melancholy and Vanity):

**Tiers:** every sin weapon starts at tier 1 and rises to tier 2 and 3 through its sin's deeds (listed under each sin below). Progress is stored on the weapon itself and shows on your action bar; it counts with the weapon in your main hand. Charms have no tiers. Operators can give any tier with `/function kandy:sin/<sin>/weapon/give_tier {tier:3}`.

- **Wrath** — Pyroclast Cleaver + Berserker Token.
  - **Blind Fury** (set bonus): taking damage gives +5% Heat (reaching 100% starts Overdrive), and Battle Frenzy instantly starts Overdrive.
  - **Tiers** are earned by indulging the sin, and progress is stored on the cleaver itself (your action bar shows it). Tier 2 comes after 10 Overdrives, tier 3 after 30 kills made during Overdrive at tier 2. Operators can skip ahead with `/function kandy:sin/wrath/weapon/give_tier {tier:2}`. Tier 2 makes Overdrive last 8s and eruptions deal 5. Tier 3 also chains each eruption to the nearest other creature within 4 blocks, but Overheat lasts 6s and sets you on fire.

- **Pride** — Dragoon's Wyrmspear + Phoenix Plume.
  - **Above Them:** spear hits on creatures at least 2 blocks below you deal +15% damage.
  - **The Fall:** a Dive that hits nothing deals you the fall damage you skipped.
  - **Never Retreat** (Phoenix Plume): Slowness I while below half health.
  - **Ascendant** (set bonus): Rebirth readies the Leap at once, and each Dive kill takes 30s off Rebirth's cooldown.
  - **Tiers:** tier 2 after 15 Dives that hit, tier 3 after 10 Dive kills. Tier 2 Leaps higher and Dives for 8. Tier 3 makes Above Them +25% and Dives slow what they hit for 3s, but a missed Dive's fall hurts double.

- **Greed** — Chainwarden Arbalest + Plunderer's Coin.
  - **Pilfer:** bolt hits steal a level from players (you get it); mobs drop an extra XP orb.
  - **Can't Let Go:** putting the arbalest away (out of both hands) while Tethered snaps the chain and doubles the cooldown.
  - **Gilded Weight** (Plunderer's Coin, replaces its hunger cost): -5% speed for every 64 gold, emeralds, diamonds or netherite you carry (blocks count 9, nuggets 1/9), up to -25%.
  - **Compound Interest** (set bonus, arbalest in either hand): creatures you Tethered always drop their loot twice when you kill them, and a reeled player pays one more level.
  - **Tiers:** tier 2 after 15 Reels, tier 3 after 25 kills on creatures you Tethered (counted while the arbalest is in your main hand). Tier 2 Tethers last 6s and Pilfer takes 2 levels. Tier 3 also chains each Tether to a second creature within 4 blocks, but Gilded Weight can reach -35%.

- **Lust** — Blood Pact Blade + Hare's Foot.
  - **Desire** (Swiftwind's old Momentum): sprinting builds it, 0–1000. With the blade in hand: +1 reach at 500, Speed I at 1000. Taking a hit cools it by 250.
  - **Embrace** (right-click the blade): lunge at the creature you're looking at, up to 6 blocks, for 500 Desire; landing it deals 4 damage. 12s cooldown.
  - **Obsession:** the bleed at 2 hearts or less, with charged hits healing 2 hearts only while you bleed.
  - **Bared** (Hare's Foot): its -2 armor.
  - **Fever** (set bonus): Hare's Foot's sprint-jump burst also gives 250 Desire, and an Embrace made at full Desire starts no cooldown.
  - **Tiers:** tier 2 after 10 Embraces that land, tier 3 after 15 kills while bleeding. Tier 2 Embraces reach 8 blocks and bleed-heals add a burst of Regeneration (about 1.5 hearts more). Tier 3 Embraces give Weakness I for 3s, but you start bleeding at 3 hearts.
  - Blood Pact Blades made before the rework get Embrace the first time you hold them.

- **Envy** — Falconer's Recurve + Watcher's Lens.
  - **Covet:** hitting the player you're locked onto steals every buff they have (at its level) for 7s.
  - **Falcon Volley** now uses the sin weapon cooldown (still 14s).
  - **Tunnel Vision:** Darkness (instead of the old Blindness, only re-applied once it wears off) and Slowness II while locked on.
  - **Mark** (Watcher's Lens) now also gives Weakness I for its 10s, and the Marked creature takes +2 damage from your hits.
  - **Green Eye** (Watcher's Lens): -1 armor for each player within 16 blocks with more health than you (max -4).
  - **Spite** (set bonus): creatures you Marked with the Lens lock on at once, and stolen buffs last twice as long.
  - **Tiers:** tier 2 after 20 hits on your locked target, tier 3 after 10 kills on it (counted with the bow in your main hand). Tier 2 locks on in 0.5s and stolen buffs last 10s. Tier 3 Covets mobs too, draining 1 HP from them to you, but locking on slows you with Slowness III.

- **Gluttony** — Dagger of Lingering Souls + Hearthstone.
  - **Devour** (right-click the dagger): every echo you left on creatures within 6 blocks goes off at once (3 damage each, armor-piercing), and each one eaten gives +1 hunger. 15s cooldown, and no cooldown if there was nothing to eat.
  - **Insatiable:** each echo that lands still costs half a hunger point.
  - **Hearty Meals** (Hearthstone, buffed): eating any food gives +4 hunger, +8 saturation and Regeneration I for 5s (it used to be about +2 hunger).
  - **Feast** (set bonus): each kill gives +1 max heart for 45s (max 4, lost on death), and Devour also gives a little Saturation.
  - **Tiers:** tier 2 after 15 Devours, tier 3 after 25 kills by echoes or Devour (with the dagger in your main hand). Tier 2 echoes deal 4 and stack to 5. Tier 3 Soul Spread reaches 8 blocks and Devour heals about 1 HP per echo, but each echo costs a whole hunger point.
  - Daggers made before the rework get Devour the first time you hold them.

- **Sloth** — Abyssal Bulwark (either hand) + Verdant Sprig.
  - **Tidal Surge** now uses the sin weapon cooldown (still 8s). Parry keeps its own 4s cooldown.
  - **Idle** (Verdant Sprig, replaces grass-only healing): after standing still for 2s, anywhere, you get Resistance I and heal 1 HP every 3s; on grass, moss or leaves under open sky, every 2s.
  - **Inertia** (Verdant Sprig, replaces the Hunger-without-sky curse): after standing still for 5s, your first 2s of moving are Slowness II.
  - **Dead Weight** (set bonus): sneaking still with the Bulwark builds 1 Pressure every 2s, and Idle heals twice as fast.
  - **Tiers:** tier 2 after 15 Parries, tier 3 after 10 Tidal Surges at full Pressure (5+) that hit something. Tier 2 holds 6 Pressure (a 6-charge Surge deals 12) and Surges reach 9 blocks. Tier 3 Parries root the attacker for 0.5s, but Heavy becomes -15% speed.
  - Bulwarks made before the rework pick up the Sloth item data the first time you hold them.

- **Melancholy** (hidden, Sloth's forgotten twin) — Frostveil Scythe + Moonlit Pendant.
  - **Unlock:** at night, in a snowy biome, with no other player within 32 blocks, carry a Sloth charm and put music disc "11" in a jukebox. That unlocks the Frostveil and Moonlit recipes in your recipe book. Melancholy items aren't in `give_all` (the menu still has them).
  - **Solitude:** the scythe deals +1 damage while no other player is within 16 blocks.
  - **Frost Nova** now uses the sin weapon cooldown (still 8s).
  - **Withdrawn** (Moonlit Pendant): your team's Lifebloom Staff and Oathbound Warhorn skip you.
  - **Long Night** (set bonus): at night, Shatter gives players Darkness for 3s and heals you one heart, and Frost Nova reaches 8 blocks.
  - **Tiers:** tier 2 after 20 Shatters, tier 3 after 15 kills made with no other player within 16 blocks. Tier 2 freezes for 2s. Tier 3 makes Solitude +2 and Frost Nova freezes for 1s, but carrying it makes the Pendant's daylight Slowness I into II.

- **Vanity** (hidden, Pride's forgotten twin) — Chronos Stiletto + Prism Mirror.
  - **Unlock:** carrying a Pride charm, kill 10 hostile mobs in a row without taking any damage (your action bar counts from 5). That unlocks the Chronos and Prism recipes in your recipe book. Vanity items aren't in `give_all` (the menu still has them).
  - **Flawless:** holding the stiletto at full health, +2 damage and +10% speed (it used to be a flat +5% speed).
  - **Blemished:** getting hurt from full health with the stiletto in hand turns Flawless off for 10s and gives Weakness I for 3s.
  - **Rewind** now uses the sin weapon cooldown (still 20s).
  - **Unblemished** (set bonus): rewinding to an anchor set at full health restores you to full, and the Mirror also throws back 15% of melee damage.
  - **Tiers:** tier 2 after 15 Rewinds, tier 3 after 25 kills made while Flawless. Tier 2 makes Flawless +3 and anchors last 8s. Tier 3 Rewinds give Resistance I for 2s, but Blemished lasts 15s.

- **Swiftwind is retired.** Its Momentum lives on as Lust's Desire; the item, its recipes and its effects moved to `unused/` (the game ignores that folder). Existing Swiftwinds become plain diamond swords with their old stats.

**One sin at a time:** carrying charms of two different sins turns every sin charm off until you drop one.

**Separate cooldowns:** each sin weapon's ability and each sin charm's proc has its own cooldown, so one sin item never puts another on cooldown.

Items made before the rework keep working as tier 1.

## Weapons

Each skill has its own boss bar at the top of your screen (only you see them). Holding a weapon shows all of its bars; a weapon that's only carried shows bars just for skills that are recharging, and each disappears when the skill is ready. The Abyssal Bulwark counts as held in either hand. Charms show a bar only while one of their abilities is recharging (and the Berserker's Frenzy while it lasts).

### Sin weapons

| Weapon | Command | Ability |
| --- | --- | --- |
| **Dragoon's Wyrmspear** (netherite spear) · *Sin of Pride* | `kandy:sin/pride/weapon/give` | 6 attack damage (+1 over netherite). Jabs on the same target within 2s stack Puncture: +1 damage per stack on your next jabs (max 3). Hits during a held charge Skewer: -15% armor and Slowness II for 3s. Sneak + Jump: Dragoon Leap (about 5 blocks, no fall damage); keep holding Sneak (or press it again) once you stop rising to Dive, landing for 6 damage within 3 blocks (23s cooldown from landing). **Downside:** Slowness III for 2s after a Dive. |
| **Chainwarden Arbalest** (crossbow) · *Sin of Greed* | `kandy:sin/greed/weapon/give` | Bolts Shackle what they hit (Slowness I 2s). A bolt that hits a creature Tethers it for 4s (10s cooldown, from when the Tether ends); Sneak while Tethered to Reel: a creature with less health than you is thrown at you; otherwise (and always against players) you are flung at it, with no fall damage until you land. With no Tether up and the arbalest in hand, Sneak within 3s of your bolt sticking in a block to Grapple: you are flung at it with real momentum (up to 30 blocks, 8s cooldown). **Downside:** -15% movement speed while a Tether is up. |
| **Blood Pact Blade** (netherite sword) · *Sin of Lust* | `kandy:sin/lust/weapon/give` | 10 attack damage (+2 over netherite). Charged hits grant brief Absorption (it comes back only after the last dose wears off). Carrying it at low health grants Strength I (≤4 hearts) but brings Slowness (≤5 hearts) and Darkness (≤3). At 2 hearts or less it bleeds you 1 HP per second while held, but the blade drinks too: each charged hit while bleeding heals 2 hearts. |
| **Falconer's Recurve** (bow) · *Sin of Envy* | `kandy:sin/envy/weapon/give` | Keep your crosshair on a creature for 0.75s while drawing to Lock On (it glows; the lock lasts 8s and each homing shot refreshes it). Full-draw arrows fired while locked curve toward the target for 15% less damage. Sneak + full draw: Falcon Volley, 3 extra homing spectral arrows (14s cooldown). **Downside:** while a lock is up you have Darkness and Slowness II, and locking onto a player makes you glow for 3s. |
| **Dagger of Lingering Souls** (golden sword) · *Sin of Gluttony* | `kandy:sin/gluttony/weapon/give` | Fast dagger: 6 attack damage, 2.0 attack speed. Every charged hit leaves an echo on the target that deals 3 armor-piercing damage a second later, credited to you. Echoes stack up to 4. **Soul Spread:** when an echoed creature dies, its remaining echoes jump to the nearest other creature within 5 blocks. **Downside:** Every echo that lands costs you half a hunger point. |
| **Pyroclast Cleaver** (netherite axe) · *Sin of Wrath* | `kandy:sin/wrath/weapon/give` | 10 attack damage, 0.9 attack speed, disables shields for 6s, Fire Resistance while held. Charged hits build Heat (+10% per hit; it doesn't cool down) and deal +1 fire damage (+2 at 50%+ Heat). At 100% Heat: 6s of Overdrive — Speed, +3 fire damage, swings cleave everything in front, and every hit erupts for 4 damage around the target and sets the floor alight. Sneak + jump-attack: Magma Fissure (10s cooldown) tears 10 blocks of ground ahead, dealing 8 damage, launching and melting armor (-20% for 5s); spends 50% Heat for double damage. **Downside:** When Overdrive ends you Overheat: Slowness I and Mining Fatigue for 4s, and the cleaver's Fire Resistance stops for that time. |
| **Abyssal Bulwark** (shield) · *Sin of Sloth* | `kandy:sin/sloth/weapon/give` | Works in either hand: +0.25 knockback resistance, +2 armor toughness, axes disable it for half as long. Blocking stores Abyssal Pressure (max 5, fades after 10s) and gives Resistance I (II at 4+). Tap Sneak just before a blocked melee hit to Parry: the attacker gets Slowness IV + Weakness II for 2s, +3 Pressure (4s cooldown). Sneak + Jump: Tidal Surge cone up to 7 blocks, 4/7/10 damage by charges, plus Slowness II and Mining Fatigue II for 4s (players are also lifted briefly) (8s cooldown). **Downside:** Heavy: -10% movement speed while held in either hand, and Tidal Surge's recoil gives you Slowness II for 2s. |
| **Frostveil Scythe** (diamond hoe) · *Sin of Melancholy* | `kandy:sin/melancholy/weapon/give` | 8 attack damage, 1.0 attack speed, +0.5 reach. Charged hits stack Hypothermia (-10% speed per stack, clears after 6s). At 5 stacks the target is Frozen Solid for 1.5s (then 5s immune). Hitting a frozen target Shatters it for 6 armor-ignoring damage plus 3 to others within 4 blocks. Sneak-attack: Frost Nova, 4 damage + 2 stacks within 5 blocks and briefly freezes still water (8s cooldown). **Downside:** Its chill slows you 5% while held, and in powder snow you take an extra 1 freeze damage per second. |
| **Chronos Stiletto** (golden sword) · *Sin of Vanity* | `kandy:sin/vanity/weapon/give` | 6 attack damage, 1.8 attack speed, +5% speed while held. Charged hits stack a Paradox (max 3) that strikes for 1.5 per stack 3s later, ignoring armor. Right-click: 6s Temporal Anchor; sneak + right-click to rewind there, recover some health and cleanse debuffs (20s cooldown). Critical hits freeze mobs in time for 2s, or heavily slow players for 1s (10s per target). **Downside:** A rewind leaves you with Weakness I for 3s. |

## Virtues

The Seven Heavenly Virtues mirror the sins: power held in check by a **discipline** instead of a drawback. A virtue weapon in hand plus its charm carried is its set bonus. Weapons rise through tiers by practising the virtue (progress is stored on the weapon; operators can skip ahead with `/function kandy:virtue/<virtue>/weapon/give_tier {tier:2}`).

- **Harmony:** virtues never quarrel. Carry as many virtue charms as you like, next to one sin charm.
- **Atonement:** a working sin charm carried with its opposing virtue charm cancels that sin's drawback, and the sin pays a **tempering tax** instead. Sins that quarrel get no atonement.
- **Virtue gifts:** a discipline never refuses what a virtue ability gave you (a teammate's Gift of Might still works under the Humble Stone).
- **Monastic virtues:** Temperance and Patience have no weapon. Their set is the charm carried with an ordinary item, or nothing, in your main hand. They have no tiers.
- Items forged before the virtues keep working and pick up their new data the first time you hold them.

| Virtue | Weapon · Charm | Set bonus | Atones | Tempering tax |
| --- | --- | --- | --- | --- |
| **Humility** | World Breaker (mace) · Humble Stone (flint, was Predator's Fang) | Down to Earth: Event Horizon strips buffs, and pulling a flyer down gives you and your team Resistance II | Pride (no Fall, no rooting) · Vanity (no Blemished) | Leap capped low, no Above Them · Flawless 1 less, no Glancing heal |
| **Charity** | Oathbound Warhorn (goat horn) · Merchant's Sigil (emerald) | Open Hands: a bite of saturation for all blessed, 2s off the cooldown per teammate (min 40s) | Greed (no Gilded Weight) | Pilfered levels and doubled loot go to your poorest teammate |
| **Chastity** | Eclipse Longbow (bow) · Alchemist Catalyst (amethyst) | Sacred Veil: at full health, Resistance II and no debuffs; whoever breaks it is blinded | Lust (no Obsession bleed) | Desire builds at half speed, Embrace reaches 3 blocks |
| **Kindness** | Lifebloom Staff (golden hoe) · Beastmaster's Whistle (lead) | Living Garden: Sanctuary brings two spirit wolves and Speed I | Envy (no Tunnel Vision) | Covet copies buffs to your team instead of stealing them for you |
| **Temperance** | none · Ascetic's Rosary (bone, was Reaper's Knuckle) | St. Anthony's Shield: blows of 4+ hearts heal back half and feed starving teammates; bare hands +4 | Gluttony (no Insatiable, no Hearthstone drain) | One Feast heart at most; Devour feeds your team |
| **Patience** | none · Stormcaller Coil (copper) | Unshakable Foundation: no knockback; each discharge gives your team Absorption II | Wrath (no Overheat or crash) | Heat at half rate; no Overdrive before 15s of steady fighting |
| **Diligence** | Tempest Pike (trident) · Tinker's Whetstone (brick) | The Eternal Engine: each Gale Surge mends your armor; teammates you dash through get Speed II | Sloth (no Inertia or Heavy) · Melancholy (no Withdrawn or Chill) | No idle Pressure · no Solitude damage or night Strength |

| Weapon | Give | Abilities | Tiers (deeds) |
| --- | --- | --- | --- |
| **World Breaker** | `kandy:virtue/humility/weapon/give` | Lowly Stance: +15% damage to foes level with or above you, +2 armor toughness while sneaking. Charged hits drag foes in for 3s and Ground them (no jumping or levitating, so no Dragoon Leap) for 3s. Sneak-attack midair to slam for +6. Hold Sneak 1s: Event Horizon drags everything within 8 blocks (not teammates) down and in for 4s (20s cooldown). | T2 after 15 foes pulled from the air: 10-block pull, 4s Grounded. T3 after 20 kills on foes with more max health than your health: Resistance III from the set, slams quake 6 damage within 4 blocks. |
| **Oathbound Warhorn** | `kandy:virtue/charity/weapon/give` | Either hand. Blow: Gift of Might, Strength II + Speed II for 12s to you and teammates within 16. Sneak + blow: Gift of Shelter, cleanse + Resistance II + Regeneration II for 10s. 60s shared cooldown. Benefactor: experience within 16 blocks is worth 50% more and flies to your teammates. | T2 after 30 teammates blessed: 16s Might with Absorption I. T3 after 100 tithes shared: 45s cooldown, Shelter adds Fire Resistance and 5s of Wither immunity. |
| **Eclipse Longbow** | `kandy:virtue/chastity/weapon/give` | Arrows +15%, pierce 3. Pure Light: full-draw hits give Glowing + Weakness I 4s and strip a buff from players. Untouchable Sanctum: foes sprinting within 5 blocks are thrown back and slowed. Full draw off cooldown: Repelling Singularity, a 5s ward that pushes foes out, hurts them, and seals their sin and virtue actives (14s). Sneak while an arrow flies: Shadow Warp (10s, 2 HP). | T2 after 25 cleanses (buffs stripped or Catalyst cleanses, bow in hand): 7s ward, pierce 4. T3 after 30 full-draw hits without being struck in melee: silence lingers 2s, Catalyst cooldown 10s. |
| **Lifebloom Staff** | `kandy:virtue/kindness/weapon/give` | Right-click: Mending Pulse heals teammates within 8 blocks ~2 hearts (12s). Hold 2s: Sanctuary, a 10s aura of Regeneration II that slows monsters (30s). Charged hits on mobs heal your most hurt teammate within 16 blocks. **Discipline:** your own share of a Pulse is only a gentle Regeneration. | T2 after 100 hearts healed: 10-block Pulse, more healing. T3 after 10 lives shielded by the Whistle: 14s Sanctuary with Resistance I. |
| **Tempest Pike** | `kandy:virtue/diligence/weapon/give` | Unceasing Momentum: each second on the move, +1% speed and attack speed (max 15%); a second still loses it. Charged and thrown hits arc to 2 foes for 3. Jump again midair: Gale Surge, a 7-block dash that hits foes for 3 (4s). Sneak-attack or a thrown hit: Skyward Wrath (10s). | T2 after 40 Gale Surges in a fight: 3s cooldown, Momentum up to 20%. T3 after 40 armor pieces mended by the Engine: arcs reach 4, Surges shake off Slowness. |

## Teams

Team effects (Lifebloom Staff, Oathbound Warhorn, the Merchant's Sigil's Tithe, Event Horizon and other virtue abilities) only help your team. Any player can join one, no operator needed:

- `/trigger kandy_team set <number>` joins team `<number>`; everyone who picks the same number is on the same team.
- `/trigger kandy_team set -1` leaves it.

With no team, they only affect you.

## Charms

Charms work from anywhere in your inventory (offhand included). They're crafted the same two-step way: Core at a crafting table, then Core + base item + extra item at a smithing table. Get them from `/function kandy:menu`.

### Sin charms

| Charm | Core recipe (center / sides / corners) | Unlocks when you | Forge with | Ability |
| --- | --- | --- | --- | --- |
| **Phoenix Plume** · *Sin of Pride* | Totem of Undying / Blaze Rods / Gold Blocks | Use a Totem of Undying | Blaze Powder + Golden Apple | At 2 hearts or less: Rebirth - Regeneration III 4s, Absorption II 8s, Fire Resistance 8s and a 4-damage ring of fire (5 min cooldown). **Downside:** -2 max hearts for 60s afterwards. |
| **Plunderer's Coin** · *Sin of Greed* | Gold Block / Emeralds / Gold Nuggets | Loot a Buried Treasure or Bastion chest | Gold Nugget + Rabbit's Foot | Mobs you kill have a 25% chance to drop their loot twice (Looting counts, bosses excluded) and drop 50% more experience. **Downside:** each mob kill costs 1 hunger point. |
| **Hare's Foot** · *Sin of Lust* | Rabbit Hide / Carrots / Feathers | Get a Rabbit's Foot | Rabbit's Foot + Sugar | Jump Boost I and +10% speed; a sprint-jump gives a 1.5s Speed II burst (4s cooldown). **Downside:** -2 armor. |
| **Watcher's Lens** · *Sin of Envy* | Ender Eye / Amethyst Shards / Glass Panes | Get a Spyglass or kill an Enderman | Spyglass + Phantom Membrane | Mobs targeting you within 16 blocks glow. Scope a creature for 1s to Mark it for 10s: Glowing, Weakness I, and +2 damage from your hits (20s cooldown). **Downside:** marking makes you glow for 3s. |
| **Hearthstone** · *Sin of Gluttony* | Campfire / Coal Blocks / Bread | Get cooked food | Charcoal + Baked Potato | Eating any food gives +4 hunger, +8 saturation and Regeneration I for 5s; near a lit campfire, furnace or smoker you get Regeneration I. **Downside:** hunger drains ~20% faster. |
| **Berserker Token** · *Sin of Wrath* | Wither Skeleton Skull / Ghast Tears / Redstone Blocks | Kill a Wither or drop to 2 hearts | Ghast Tear + Enchanted Golden Apple | At 4 hearts or less: 8s Battle Frenzy (Strength I, Speed I, Night Vision); charged hits heal 2 hearts (3s cooldown). Then a 3s Slowness/Weakness crash. Recharges in 60s. |
| **Verdant Sprig** · *Sin of Sloth* | Moss Block / Oak Saplings / Vines | Get Moss or a sapling | Stick + Glow Berries | Idle: after 2s standing still, Resistance I and 1 HP every 3s (every 2s on grass, moss or leaves under open sky). Sneaking on natural ground gives +50% knockback resistance. **Downside:** Inertia, after 5s still your first 2s of moving are Slowness II. |
| **Moonlit Pendant** · *Sin of Melancholy* | Phantom Membrane / Iron Ingots / Glowstone Dust | Hidden: the Melancholy ritual (see Sins) | Firework Star + Nether Star | At night under open sky: Strength I and Night Vision, plus Speed I on a full moon. Any Overworld night (roof or not): +2 max hearts, which start empty and vanish at dawn. **Downside:** Slowness I and -10% attack speed in daylight. |
| **Prism Mirror** · *Sin of Vanity* | Glass / Quartz Blocks / Amethyst Shards | Hidden: the Vanity streak (see Sins) | Nether Quartz + Glass Pane | Projectiles that hit you reflect 30% of their damage at the shooter; every 15s one projectile hit is healed straight back. **Downside:** melee hits deal +1 damage to you. |

### Virtue charms

| Charm | Core recipe (center / sides / corners) | Forge with | Ability |
| --- | --- | --- | --- |
| **Humble Stone** · *Humility* | Goat Horn / Bones / Flint | Flint + Clay Ball | +20% damage to foes with more health than you. **Discipline:** no Strength or Speed from potions or sins. |
| **Merchant's Sigil** · *Charity* | Emerald Block / Gold Ingots / Books | Emerald + Bell | Hero of the Village I and Luck II. Each trade (5s cooldown) gives you an emerald and teammates within 16 blocks 3 XP. **Discipline:** The Tithe, a quarter of the XP, emeralds and gold you pick up goes to a teammate within 16 blocks; alone, a fifth is lost. |
| **Alchemist Catalyst** · *Chastity* | Brewing Stand / Golden Carrots / Amethyst Clusters | Amethyst Shard + Honey Bottle | Cleanses Poison, Wither, Slowness, Weakness, Mining Fatigue, Darkness and Blindness into brief buffs (15s cooldown). Beneficial potions last 50% longer (max 8 min). 3+ brewed potions carried: +1 max heart. **Discipline:** no Strength from potions or sins; rotten flesh, spider eyes, pufferfish and chorus fruit sicken you. |
| **Beastmaster's Whistle** · *Kindness* | Goat Horn / Leads / Steak | Lead + Name Tag | Your pets within 24 blocks get Resistance II; wolves deal +3 to mobs; calm pets regenerate. Sneak still 1s: recall every pet in this dimension (60s). **Discipline:** Shared Wound, when a teammate or pet within 16 blocks falls to 2 hearts, they're healed 4 HP and you take 4 (30s). |
| **Ascetic's Rosary** · *Temperance* | Skeleton Skull / Bone Blocks / Soul Sand | Bone + String | With 4 to 7 shanks of hunger: Resistance I and +5% speed. **Discipline:** food fills you about half as much; golden carrots and enchanted golden apples sicken you; max health capped at 10 hearts; no Absorption or Health Boost. |
| **Stormcaller Coil** · *Patience* | Lightning Rod / Copper Blocks / Redstone | Copper Ingot + Glowstone Dust | Walking calmly (not sprinting) builds Static. Struck at 50%+, it arcs into the attacker for up to 6 and throws them back; at 100%, your next strike discharges for +4 and Slowness II. Speed I in the rain. **Discipline:** striking before you're full spends all your Static; two hits within half a second bring Weakness I. |
| **Tinker's Whetstone** · *Diligence* | Anvil / Iron Ingots / Flint | Brick + Grindstone | Mends your held item 1 durability every 5s. Sneak still 2s with a weapon: +1.5 attack damage for 20s (60s). **Discipline:** idle for 1s, -10% attack speed; still for 4s, Mining Fatigue until you move. |

### Trinkets

Charms outside the sins and virtues. They don't count toward the one-sin-charm rule, so they work alongside anything.

| Charm | Core recipe (center / sides / corners) | Unlocks when you | Forge with | Ability |
| --- | --- | --- | --- | --- |
| **Zephyr Charm** | Breeze Rod / Phantom Membranes / Feathers | Get a Phantom Membrane or Breeze Rod | Feather + Wind Charge | No fall damage. Sneak while falling to glide. Landing from 12+ blocks bursts for 4 damage and knockback (3s cooldown). |
| **Abyssal Pearl** | Conduit / Nautilus Shells / Sea Lanterns | Loot shipwreck treasure or get prismarine shards/crystals | Heart of the Sea + Bucket of Pufferfish | In water: Water Breathing, Dolphin's Grace, Night Vision while submerged, land-speed mining. Double-tap Jump in water for an 8-block dash (5s cooldown). |
| **Molten Core** | Blaze Rod / Magma Blocks / Nether Bricks | Enter the Nether or get a Blaze Rod | Magma Cream + Lava Bucket | Fire Resistance. In lava: Speed II and slow Regeneration. Melee attackers take 2 fire damage and catch fire (1s cooldown). Nearby fireballs fizzle; flaming arrows are snuffed. |
| **Void Talisman** | Sculk Catalyst / Echo Shards / Crying Obsidian | Enter the End or loot an Ancient City chest | Echo Shard + Chorus Fruit | Falling into the void returns you to safe ground (120s cooldown). Sneak in low light for 2s to turn Invisible; standing up, attacking or getting hurt breaks it. |
| **Deepdelver Lamp** | Lantern / Glow Ink Sacs / Raw Iron | Get deepslate or loot a mineshaft chest | Glowstone Dust + Amethyst Shard | Night Vision below Y 40 in the dark. Sneak still for 2s: ores within 6 blocks glow for 5s (30s cooldown). **Downside:** you glow to other players while underground. |
| **Wayfarer's Compass** | Recovery Compass / Maps / Gold Ingots | Sleep in a bed or use a respawn anchor | Compass + Ender Pearl | Sneak still for 3s to recall to your bed or respawn anchor (same dimension, 10 min cooldown). **Downside:** each recall costs 5 levels. |
| **Enderbrace** | Chorus Flower / Ender Pearls / Popped Chorus Fruit | Eat Chorus Fruit or enter the End | Popped Chorus Fruit + Shulker Shell | Double-tap Sneak: blink up to 10 blocks where you look, never into blocks (12s cooldown). **Downside:** 2 damage every 2s in water or rain. |
| **Angler's Lure** | Fishing Rod / String / Lily Pads | Catch anything with a fishing rod | Lily Pad + Tropical Fish | Holding a fishing rod: Luck II. Each catch restores 1 hunger and has a 20% chance of a second catch. **Downside:** Slowness I while holding a fishing rod. |
| **Harvester's Sheaf** | Composter / Hay Bales / Bone Meal | Breed animals or get a Hay Bale | Wheat + Golden Carrot | Crops within 5 blocks of you grow about twice as fast. Animals you breed have a 25% chance of twins. **Downside:** -1 attack damage. |
| **Slayer's Tally** | Book and Quill / Bones / Iron Ingots | Kill a hostile mob | Paper + Ink Sac | Each hostile kill notches its kind (zombies, skeletons, spiders, creepers, endermen, blazes, piglins, illagers, slimes, other): +2% damage against that kind, up to +30%. Never against players. **Downside:** dying wipes the tally. |
| **Wardlight Lantern** | Soul Lantern / Candles / Gold Ingots | Kill or cure a Zombie Villager | Soul Lantern + Golden Apple | Hostile mobs can't spawn naturally within 16 blocks of you (spawners, raids and named mobs still work). Undead within 6 blocks take 1 damage every 2s and glow. **Downside:** Night Vision has no effect on you. |

Newly forged charms are a recovery compass underneath (re-skinned to look like their base item), so a crafting grid or brewing stand can't use them up. Charms forged before this change are still their old base item: keep those out of crafting grids and brewing stands.

## Uninstalling

Run `/function kandy:uninstall`, then `/datapack disable` the pack.
