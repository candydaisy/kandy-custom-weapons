---
type: design
set: Virtues
status: In progress
system: "[[Virtue Core]]"
tags: [kandy, design, virtues]
---

# Seven Heavenly Virtues (Design Draft)

Status: **approved** (all §6 decisions as recommended: Option A, both charm reworks, atonement after the quarrel, hidden sins folded into Humility and Diligence). Built as a mirror sister system to the Seven Deadly Sins ([[Seven Sins (design)]]).

Implemented: **Phase 1, the virtue core** (`virtue/holders, tick, setup, tier, deed, active, uninstall`; atonement tags in `sin/holders`; `sin/tier` skips virtue weapons). The relic and charm folders still run their old code beside it; the atonement tags exist but no sin drawback reads them yet. Next: one virtue at a time (move its folders into `virtue/<virtue>/`, new mechanics, atonement gate and tax, recipes, HUD, menu).

---

## 1. Mapping Table: Leftover Items -> Virtues

The Seven Heavenly Virtues stand in direct opposition to the Seven Deadly Sins:
- **Humility** (*Humilitas*) vs **Pride** (*Superbia*)
- **Charity** (*Caritas*) vs **Greed** (*Avaritia*)
- **Chastity** (*Castitas*) vs **Lust** (*Luxuria*)
- **Kindness** (*Benevolentia*) vs **Envy** (*Invidia*)
- **Temperance** (*Temperantia*) vs **Gluttony** (*Gula*)
- **Patience** (*Patientia*) vs **Wrath** (*Ira*)
- **Diligence** (*Industria*) vs **Sloth** (*Acedia*)

The pack has nine sins, not seven. The two hidden sins are already written as "forgotten twins" in [[Seven Sins (design)]], following Gregory the Great's folding of Evagrius's eight thoughts into seven. Their opposing virtues follow the same folding, so no new virtue is needed:
- **Humility** also opposes **Vanity** (*Vainglory*, Pride's forgotten twin)
- **Diligence** also opposes **Melancholy** (*Tristitia*, Sloth's forgotten twin)

### Proposed Mapping Matrix

| Virtue | Opposing Sin | Weapon | Weapon Fit & Rationale | Charm | Charm Fit & Rationale |
|---|---|---|---|---|---|
| **Humility** | Pride | **World Breaker** (Heavy Mace) | **Strong mechanic, Needs virtue re-theming.** Pride leaps high into the sky (`Above Them`). World Breaker does the opposite: `Event Horizon` pulls soaring foes down to earth and pins them to the dirt; the heavy ground slam breaks haughty foes. | *Cilice of Humility* (or reworked **Predator's Fang**) | ⚠️ **Predator's Fang is a WEAK FIT / MISFIT.** In vanilla/pack state, Predator's Fang executes targets below 30% HP (ruthless bullying). To fit Humility, it must be inverted into an "Arrogance Punisher" (bonus damage against enemies with higher max health than you; self-sacrifice). |
| **Charity** | Greed | **Oathbound Warhorn** (Goat Horn) | **Strong fit.** Greed hoards gold/XP for oneself via Tether/Reel. Warhorn is the ultimate communal offering: blowing the horn expends your own cooldown to broadcast Speed III, Strength III, or cleanse and Resistance III to all teammates within 16 blocks. | **Merchant's Sigil** (Emerald) | **Strong fit.** Greed's Plunderer Coin hoards double loot. Merchant's Sigil fosters honest commerce, Hero of the Village, bonus trade XP, and mutual economic prosperity. |
| **Chastity** | Lust | **Eclipse Longbow** (Bow) | **Moderate fit.** Lust is intoxicating close-quarters melee, bloodletting, and physical contact (`Embrace`). Chastity demands immaculate distance, ascetic detachment, and void purity. The Longbow pierces cleanly from afar and repels invaders with Singularity. | **Alchemist Catalyst** (Amethyst) | **Strong fit.** Lust revels in blood toxicity and low-health adrenaline. Alchemist Catalyst purifies the flesh: cleanses Poison, Wither, Slowness, Weakness, and Blindness into restorative buffs. Purity of body. |
| **Kindness** | Envy | **Lifebloom Staff** (Golden Hoe) | **Perfect fit.** Envy fixates on one rival to steal their buffs and health (`Covet`). Lifebloom Staff is the pure embodiment of selfless benevolence: Healer's Oath (halves self-healing to heal others), Mending Pulse, Sanctuary aura, and heals the most hurt ally on hit. | **Beastmaster's Whistle** (Lead) | **Strong fit.** Envy isolates the soul in bitter rivalry. The Whistle represents unconditional empathy, companionship, loyalty, and protective stewardship over animals and companions. |
| **Temperance** | Gluttony | *Ascetic's Quarterstaff* (**GAP: Weapon Missing**) | ⚠️ **GAP.** No leftover weapon matches fasting/moderation. Gluttony consumes endless souls and echoes. Needs either a new ascetic focus weapon or a **Charm-Only Monastic Virtue**. | *Fasting Bead* (or reworked **Reaper's Knuckle**) | ⚠️ **Reaper's Knuckle is a WEAK FIT / MISFIT.** In current code, Reaper's Knuckle harvests souls to stack max health (gluttonous hoarding, the same idea as Gluttony's `Feast`, though Feast has its own code in `sin/gluttony/charm/feast`). For Temperance, it must be inverted into ascetic fasting: caps maximum health at 10 hearts, but heavily dampens burst damage taken. |
| **Patience** | Wrath | *Aegis of Serenity* (**GAP: Weapon Missing**) | ⚠️ **GAP.** Wrath is explosive impulsive fury. Patience requires enduring, weathering the storm, and disciplined counter-attacks. (Tempest Pike is not an option here: it is Diligence's weapon.) | **Stormcaller Coil** (Copper / Redstone) | **Strong fit.** Wrath burns out in reckless heat. Stormcaller Coil patiently gathers static charge over time without attacking, releasing controlled electrical retribution only when struck or charged. |
| **Diligence** | Sloth | **Tempest Pike** (Trident) | **Strong fit.** Sloth refuses to move (`Inertia`, `-10%` speed, immobility). Tempest Pike is unceasing kinetic industry: `Gale Surge` midair dashes, thrown pikes chaining electricity, relentless velocity. | **Tinker's Whetstone** (Brick) | **Perfect fit.** Sloth lounges and lets rust settle. Tinker's Whetstone represents the tireless, disciplined daily toil of the craftsman: mends broken items every 5 seconds, requiring constant sharpening and care. |

---

### Gaps and Weak Fits Analysis

1. **The 5-Weapon Gap (5 weapons for 7 virtues):**
   - We have 5 leftover weapons: World Breaker, Tempest Pike, Eclipse Longbow, Lifebloom Staff, Oathbound Warhorn.
   - We need 7 virtues. That leaves **two gaps**: **Temperance** and **Patience**.
   - **Recommendation (Two Paths):**
     - **Option A (The Monastic Path - Recommended for instant compatibility):** Make **Temperance** and **Patience** *Charm-Only Monastic Virtues*. In historic monastic theology, Temperance (abstinence from earthly goods) and Patience (inner composure) are interior spiritual disciplines rather than arms of war. When held empty-handed or wielding ordinary tools, their charms grant enhanced passive focus.
     - **Option B (The Full Symmetrical Mirror):** Forge two new custom weapons using vanilla templates:
       1. *Ascetic's Quarterstaff* (Temperance): Base `minecraft:stick` or wooden shovel; normalizes combat by capping both high damage dealt and damage taken (preventing one-shots).
       2. *Aegis of Serenity* (Patience): Base `minecraft:shield` or mace; stores absorbed damage as inner peace, releasing it in a blinding pacifying flash.

2. **The Two Misfit Charms (Predator's Fang & Reaper's Knuckle):**
   - Both candidate charms are predatory/necrotic in flavor and mechanics:
     - `predators_fang`: "+3 damage on targets below 30% health, -2 max health" (predator culling the sick and weak).
     - `reapers_knuckle`: "Harvests souls on kill for +1 max heart up to 4" (death harvesting; overlaps Gluttony's Feast in theme).
   - **Resolution:**
     - Invert their mechanics into virtuous disciplines:
       - Rework `predators_fang` into the **Pillar of Humility** / *Humble Stone*: Deals bonus damage **only** against targets with **more current health** than you (humbling the mighty, rather than kicking the weak). Current HP only, so it's one score comparison; armor is left out.
       - Rework `reapers_knuckle` into the **Ascetic's Memento** / *Temperance Rosary*: Caps max health at 10 hearts (cannot receive extra absorption/overflow hearts), but reduces incoming burst damage by 20% and halves hunger depletion while fasting.

---

## 2. Virtue Specifications

### Shared System Rules

1. **Virtue Weapons & Charms:**
   - Weapons: Held in main hand (Warhorn: either hand).
   - Charms: Carried anywhere in inventory or offhand.
   - Set Bonus: Active while holding a Virtue's weapon AND carrying its corresponding charm. Scales with the lower of the two tiers.
2. **The Discipline Cost / Communal Benefit:**
   - Unlike Sins (which give selfish power with a crippling personal drawback), Virtues demand a **Cost of Discipline** (e.g. self-denial, damage caps, slower personal sprint, sharing resources) or **Bestow Benefits to Others** (team healing, damage distribution, cleanses).
3. **The Harmony Rule (Virtues never quarrel):**
   - Unlike Sins (where carrying 2+ sin charms causes a quarrel that disables all of them), **Virtue charms live in harmony**. You can carry multiple virtue charms simultaneously without penalty.
   - **A Discipline Cost never blocks an effect granted by a virtue ability** (yours or an ally's). Disciplines only refuse potions, food, and sin sources. So Humble Stone and Abstinence still accept Charity's Gift of Might, and Ascetic's Rosary still accepts Patience's team Absorption and Charity's Tier 2 Absorption.
4. **The Atonement / Reconciliation Rule (Virtue vs Sin Interaction):**
   - What happens if a player carries both a Sin and its opposing Virtue?
   - **Atonement:** The Virtue purifies the Sin, **cancelling that Sin's crippling drawback**!
   - Atonement needs a working sin charm: a player whose sins quarrel gets no atonement (see §3).
   - **The Tempering Tax:** In return for removing the drawback, the Sin's selfish burst is moderated (e.g., resources are shared with allies, or buildup rates are disciplined).

---

### Humility (*Humilitas*) vs Pride (*Superbia*)

> *"The highest tower falls the farthest. The mountain bows to the dust."*

- **Theme & Identity:** Grounding the proud, bringing high flyers low, self-effacement, enduring the blows of the mighty.
- **Weapon: World Breaker** (renamed in lore to *Earthshaker of Humility* / *The Grounding Anchor*)
  - **Base Item:** `minecraft:mace` (Unbreakable, 8 attack damage, 0.6 attack speed).
  - **Passive (Lowly Stance):** When fighting enemies at or above your own elevation, deal +15% damage. When crouching (bowing low), gain +2 Armor Toughness.
  - **On-Hit (Earthbound):** Charged hits inflict `Grounded` on the target for 3s (cannot jump, levitate, Elytra fly, or Dragoon leap).
  - **Active (Event Horizon / The Great Leveler):** Hold sneak for 1s to trigger a gravitational vortex pulling all entities within 8 blocks down to earth and toward you for 4s.
  - **Cooldown:** 20s (`kandy.cd.humility`).
  - *Change from current code (`worldbreaker/skill`): today it triggers on starting to sneak, pulls for 5s, and has an 18s cooldown.*
- **Charm: Humble Stone** (reworked from *Predator's Fang*; base item `minecraft:flint` / quartz)
  - **Buff (Humbler of Giants):** Deal +20% damage against targets that have more current health than you (punishing arrogance).
  - **Discipline Cost (Self-Effacement):** You cannot gain Strength or Speed from potions or sin sources (virtue abilities are exempt, see Harmony Rule); your own critical strikes deal normal non-crit knockback.
- **Set Bonus: Down to Earth.**
  - Enemies caught in `Event Horizon` lose all positive potion effects. If an enemy airborne creature or player is slammed into the earth, nearby allies within 8 blocks gain Resistance II for 4s.
- **Opposing Sin Interaction (Atonement with Pride):**
  - **Drawback Nullified:** Pride's *The Fall* (Slowness III and self-damage on missed Dragoon Dive) is completely negated.
  - **Tempering Tax:** Dragoon Leap height is capped at 4 blocks above ground, and *Above Them* bonus damage is deactivated (the sky warrior is humbled to the earth).
- **Opposing Sin Interaction (Atonement with Vanity):**
  - **Drawback Nullified:** Vanity's *Blemished* (Flawless off for 10s and Weakness I after taking damage from full HP) is removed. A humble heart isn't shamed by a scratch.
  - **Tempering Tax:** *Flawless* bonus damage drops from +2 to +1 (+3 to +2 at Tier 2), and the Prism Mirror's projectile heal is disabled.
- **Deed-Based Tiers:**
  - *Tier 2:* 15 airborne enemies pulled down with Event Horizon. `Event Horizon` pull radius 8 -> 10 blocks; Grounded duration 3s -> 4s.
  - *Tier 3:* 20 kills on targets with higher health than you. Down to Earth grants Resistance III to allies; ground slam creates an earth shockwave dealing 6 damage in 4 blocks.
- **Look & Sound:**
  - Particles: `dust{color:[0.8,0.7,0.5]}` (terracotta clay dust) + `ash`.
  - Sounds: `block.heavy_core.fall` on slam; `block.beacon.deactivate` (pitch 0.6) on Grounding.
  - Name Gradient: Dusty Clay to Ivory White (`#8D6E63` → `#D7CCC8` → `#FFFFFF`).

---

### Charity (*Caritas*) vs Greed (*Avaritia*)

> *"Wealth kept is copper; wealth given is celestial gold."*

- **Theme & Identity:** Generosity, collective prosperity, rallying the destitute, self-sacrifice for the group.
- **Weapon: Oathbound Warhorn** (Caritas Warhorn)
  - **Base Item:** `minecraft:goat_horn` (Works in either hand).
  - **Passive (Benefactor):** Mobs killed within 16 blocks of you drop 50% more XP orbs, but the XP orbs are magnetically drawn to your *allies*, not you.
  - **On-Hit / Skill (War Cry & Rally):**
    - *Blow:* **Gift of Might**: You and all allies within 16 blocks gain Strength II and Speed II for 12s.
    - *Sneak + Blow:* **Gift of Shelter**: Cleanses all allies of negative effects and gives Resistance II + Regeneration II for 10s.
  - **Cooldown:** 60s (`kandy.cd.charity`, reduced from the old 90s).
- **Charm: Merchant's Sigil**
  - **Buff (Guild Tithe):** Carrying the Sigil grants `Hero of the Village I` and `Luck II`. Trading gives bonus emeralds and drops gift baskets for nearby players.
  - **Discipline Cost (The Tithe):** 25% of any raw gold, emeralds, or XP you pick up is distributed evenly to teammates within 16 blocks. If solo, 20% of currency picked up dissolves as an offering to the gods.
- **Set Bonus: Open Hands.**
  - Blowing the Warhorn also drops 5 golden apples / saturation bursts on the ground around you for allies. The Warhorn's cooldown is reduced by 2s for every ally blessed (down to 40s minimum).
- **Opposing Sin Interaction (Atonement with Greed):**
  - **Drawback Nullified:** Greed's *Gilded Weight* (-5% speed per 64 valuables) is completely removed.
  - **Tempering Tax:** Greed's *Pilfer* (XP stealing) and Plunderer's double loot are no longer hoarded by you; all bonus loot and stolen XP are deposited into the inventories/experience pools of your lowest-XP teammates.
- **Deed-Based Tiers:**
  - *Tier 2:* Bless 30 teammates with Warhorn calls. War Cry duration 12s -> 16s; allies also gain Absorption I.
  - *Tier 3:* Distribute 100 XP levels or 64 emeralds to allies. Warhorn cooldown reduced to 45s base; Shelter cleanses fire and wither continuously for 5s.
- **Look & Sound:**
  - Particles: `glint` + `dust{color:[1.0,0.88,0.3]}` (radiant gold).
  - Sounds: `item.goat_horn.sound.1` on War Cry; `block.amethyst_block.resonate` on Rally.
  - Name Gradient: Warm Sunlit Gold to Dawn White (`#F59E0B` → `#FCD34D` → `#FFFBEB`).

---

### Chastity (*Castitas*) vs Lust (*Luxuria*)

> *"A heart guarded by sacred ice cannot be pierced by venom."*

- **Theme & Identity:** Purity of body, discipline of mind, ascetic distance, unyielding sanctuary against corruption.
- **Weapon: Eclipse Longbow** (renamed in lore to *Ascetic's Crescent* / *The Immaculate Bow*)
  - **Base Item:** `minecraft:bow` (Unbreakable, +15% base arrow damage, arrows pierce 3 targets).
  - **Passive (Untouchable Sanctum):** Enemies that attempt to sprint toward you within 5 blocks are pushed backward by 2 blocks and slowed by Slowness I for 2s.
  - **On-Hit (Pure Light):** Full-draw arrows cleanse 1 positive buff from enemy players and inflict Glowing + Weakness I for 4s.
  - **Active (Repelling Singularity):** Fires a radiant arrow that creates a repelling vortex at target location, pushing enemies outward and preventing dashes/lunges for 5s.
  - **Cooldown:** 14s (`kandy.cd.chastity`).
- **Charm: Alchemist Catalyst**
  - **Buff (Toxin Transmutation):** Cleanses Poison, Wither, Slowness, Weakness, Mining Fatigue, Darkness, and Blindness immediately into Regeneration I and Speed I (15s cooldown). Beneficial potions last 50% longer.
  - **Discipline Cost (Abstinence):** You cannot consume food with harmful side effects (Rotten Flesh, Spider Eyes, Pufferfish, Chorus Fruit) and cannot receive the Strength effect from potions (virtue abilities are exempt, see Harmony Rule).
- **Set Bonus: Sacred Veil.**
  - While at full health, incoming projectile damage is halved and you are immune to negative potion debuffs. If attacked, a flash of pure white light blinds the attacker for 2s.
- **Opposing Sin Interaction (Atonement with Lust):**
  - **Drawback Nullified:** Lust's *Obsession* bleed at low health (1 HP/s bleed at <=2 hearts) is completely extinguished.
  - **Tempering Tax:** Lust's *Desire* meter builds at half speed, and the Blood Pact Blade's *Embrace* dash range is locked to 3 blocks maximum (no unbridled lunging).
- **Deed-Based Tiers:**
  - *Tier 2:* Cleanse 25 debuffs using the Catalyst or bow. Singularity duration 5s -> 7s; arrow pierce 3 -> 4 targets.
  - *Tier 3:* Land 30 full-draw hits without taking melee damage. Repelling Singularity also silences enemy active skills for 2s; Transmutation cooldown reduced to 10s.
- **Look & Sound:**
  - Particles: `end_rod` + `snowflake` + `dust{color:[0.7,0.9,1.0]}` (diamond frost).
  - Sounds: `block.glass.break` (pitch 2.0) on cleanse; `entity.illusioner.cast_spell` on Singularity.
  - Name Gradient: Celestial Diamond to Pure Crystal Ice (`#E0F7FA` → `#80DEEA` → `#FFFFFF`).

---

### Kindness (*Benevolentia*) vs Envy (*Invidia*)

> *"No eye grows dim seeing another flourish. Love shares every breath."*

- **Theme & Identity:** Compassion, selfless healing, mutual aid, bond with living creatures.
- **Weapon: Lifebloom Staff**
  - **Base Item:** `minecraft:golden_hoe` (Unbreakable, 4 attack damage, 1.2 attack speed).
  - **Passive (Healer's Oath):** Striking an enemy heals your most injured teammate within 16 blocks for 1 heart. Your own personal incoming healing from potions/food is halved.
  - **Active (Mending Pulse & Sanctuary):**
    - *Right-Click (Pulse):* Instantly heals all teammates within 8 blocks for 2.5 hearts. (12s cooldown).
    - *Hold 2s (Sanctuary):* A 10s blooming aura that follows you: teammates inside regenerate 1 heart every 2s, and hostile mobs are slowed by Slowness II. (30s cooldown).
  - **Cooldown:** 12s / 30s (`kandy.cd.kindness`).
- **Charm: Beastmaster's Whistle**
  - **Buff (Pack Devotion):** All tamed pets and summons within 24 blocks gain Resistance II, Regeneration I, and deal +3 damage against mobs. Sneak for 1s to recall pets safely.
  - **Discipline Cost (Shared Wound):** When a teammate or tamed pet within 16 blocks takes fatal damage, you automatically absorb 50% of the killing blow to keep them alive at 1 HP.
- **Set Bonus: Living Garden.**
  - Activating Sanctuary also summons two spectral guardian wolves that taunt enemies and intercept attacks targeting teammates. Teammates inside Sanctuary gain +10% movement speed.
- **Opposing Sin Interaction (Atonement with Envy):**
  - **Drawback Nullified:** Envy's *Tunnel Vision* (Darkness and Slowness while locked on) is removed.
  - **Tempering Tax:** Envy's *Covet* no longer steals buffs for yourself—instead, it copies positive effects from enemies and broadcasts them to all teammates within 16 blocks!
- **Deed-Based Tiers:**
  - *Tier 2:* Heal 100 hearts on teammates using Pulse and basic attacks. Mending Pulse radius 8 -> 10 blocks, healing 2.5 -> 3.5 hearts.
  - *Tier 3:* Save 10 teammates or pets from lethal damage. Sanctuary duration 10s -> 14s; allies inside Sanctuary gain Resistance I.
- **Look & Sound:**
  - Particles: `cherry_leaves` + `happy_villager` + `heart`.
  - Sounds: `block.azalea_leaves.place` (pitch 1.4) on pulse; `block.flowering_azalea.break` on Sanctuary.
  - Name Gradient: Spring Blossom Pink to Emerald Moss (`#FFD6E8` → `#95D5B2` → `#2D6A4F`).

---

### Temperance (*Temperantia*) vs Gluttony (*Gula*)

> *"He who conquers his own hunger holds dominion over kings."*

- **Theme & Identity:** Moderation, ascetic fasting, self-control, rejection of excess, steady equilibrium.
- **Weapon: Ascetic's Quarterstaff** (New Weapon Proposal; or **Charm-Only Monastic Virtue**)
  - **Base Item:** `minecraft:breeze_rod` or `stick` (styled as a polished wooden monastic staff, 6 attack damage, 1.6 attack speed).
  - **Passive (Equilibrium):** You can never deal more than 7 damage in a single hit, and any damage above 6 from a single attack is halved (spikes are leveled out, but a big enough blow still kills).
  - **On-Hit (Tempered Palm):** Hits against targets with more than 3 active status effects clear all their buffs and deal +3 stagger damage.
  - **Active (The Fast):** Drink or strike nothing for 3s to enter deep tranquility: cleanses all hunger, freezes hunger bar for 30s, and grants Resistance I for 15s.
  - **Cooldown:** 25s (`kandy.cd.temperance`).
  - *(Charm-Only Alternative: If weapon is skipped, bare-handed strikes with the charm deal +4 damage and disarm opponents).*
- **Charm: Ascetic's Rosary** (reworked from *Reaper's Knuckle*; base item `minecraft:bone`)
  - **Buff (Sustained Measure):** While hunger is maintained strictly between 4 and 7 food shanks (the golden mean), gain permanent Resistance I and +5% speed.
  - **Discipline Cost (Vow of Fasting):** Food items restore only 50% of their normal hunger and saturation. Golden carrots and enchanted golden apples cannot be eaten. Max health is capped at 10 hearts (cannot receive yellow absorption hearts from potions, golden apples, or sins; virtue abilities are exempt, see Harmony Rule).
- **Set Bonus: St. Anthony's Shield.**
  - When attacked by damage that would exceed 4 hearts, 50% of the damage is absorbed and converted into saturation for nearby starving players.
- **Opposing Sin Interaction (Atonement with Gluttony):**
  - **Drawback Nullified:** Gluttony's *Insatiable* hunger drain (losing hunger per echo landed) is completely eliminated.
  - **Tempering Tax:** Gluttony's *Feast* heart stacking is hard-capped at 1 heart (instead of 4), and *Devour* restores hunger to nearby teammates instead of yourself.
- **Deed-Based Tiers:**
  - *Tier 2:* Spend 10 minutes in combat while maintaining hunger between 4 and 7 shanks. Fast cooldown 25s -> 20s; Equilibrium's incoming threshold drops from 6 -> 5.
  - *Tier 3:* Dispel 30 enemy buffs using Tempered Palm. The Fast grants Resistance II and cleanses all fire/wither; Sustained Measure adds +10% speed.
- **Look & Sound:**
  - Particles: `white_smoke` + `dust{color:[0.7,0.7,0.9]}`.
  - Sounds: `block.brewing_stand.brew` on tranquility; `entity.iron_golem.repair` on Equilibrium.
  - Name Gradient: Lavender Amethyst to Balanced Slate (`#C084FC` → `#818CF8` → `#64748B`).

---

### Patience (*Patientia*) vs Wrath (*Ira*)

> *"The rock does not argue with the wave. It simply remains."*

- **Theme & Identity:** Enduring composure, bearing blows without retaliation, timing the perfect release, unyielding stillness.
- **Weapon: Aegis of Serenity** (New Weapon Proposal; or **Charm-Only Monastic Virtue**)
  - **Base Item:** `minecraft:shield` (or iron spear; Unbreakable, +0.2 knockback resistance).
  - **Passive (Composure):** For every 3 seconds you spend without attacking in combat, your next strike gains +2 bonus damage (stacks up to +8 damage after 12s of composure).
  - **On-Hit / On-Block (Still River):** Perfect blocking or patient striking reflects 30% of incoming damage back to the attacker and roots them for 1s.
  - **Active (Stillness into Thunder):** Enter an immovable stance for 3s. All damage taken during this stance is absorbed. Upon ending, releases a wave that disarms and silences all attackers within 6 blocks for 3s.
  - **Cooldown:** 18s (`kandy.cd.patience`).
- **Charm: Stormcaller Coil** (Copper / Redstone)
  - **Buff (Stored Potential):** Slowly charges static electricity over time while moving calmly. When attacked, discharges stored charge as an arc of lightning that knocks back attackers.
  - **Discipline Cost (Inner Restraint):** Attacking while uncharged resets stored charge to zero. Dealing rapid spam hits inflicts Weakness I on yourself for 2s.
- **Set Bonus: Unshakable Foundation.**
  - You cannot be knocked back, pulled, or displaced by enemy abilities. Absorbing damage during Stillness grants your entire team Absorption II for 10s.
- **Opposing Sin Interaction (Atonement with Wrath):**
  - **Drawback Nullified:** Wrath's *Burnout / Overheat* crash (Slowness, Mining Fatigue, self-burn after Overdrive) is completely cancelled.
  - **Tempering Tax:** Wrath's Heat builds at half rate, and Overdrive cannot trigger until at least 15 seconds of steady combat have elapsed (Wrath must wait).
- **Deed-Based Tiers:**
  - *Tier 2:* Absorb 50 attacks without striking impulsively. Max composure damage +8 -> +12; Stillness duration 3s -> 4s.
  - *Tier 3:* Land 20 full-composure (+12) strikes. Stillness into Thunder stuns attackers for 1.5s; team Absorption grants Absorption III.
- **Look & Sound:**
  - Particles: `electric_spark` + `cloud` + `dust{color:[0.2,0.6,0.9]}`.
  - Sounds: `block.conduit.activate` on Stillness; `entity.lightning_bolt.thunder` (soft, pitch 1.8) on release.
  - Name Gradient: Cool Granite to Electric Azure (`#64748B` → `#38BDF8` → `#0284C7`).

---

### Diligence (*Industria*) vs Sloth (*Acedia*)

> *"The forge fire does not sleep. Every strike tempers the world."*

- **Theme & Identity:** Tireless toil, unceasing craftsmanship, kinetic motion, relentless perseverance.
- **Weapon: Tempest Pike** (Industrious Pike)
  - **Base Item:** `minecraft:trident` (Unbreakable, 9 attack damage, 1.2 attack speed, +0.5 reach).
  - **Passive (Unceasing Momentum):** You gain +1% movement speed and +1% attack speed for every second you remain in motion (sprinting or jumping), up to +15%. Stops if you stand still for more than 1s.
  - **On-Hit (Arcing Spark):** Charged and thrown hits arc electric energy to 2 nearby enemies for 3 armor-ignoring damage.
  - **Active (Gale Surge):** Press Jump midair to dash 7 blocks in the direction you are facing.
  - **Cooldown:** 4s (`kandy.cd.diligence`).
- **Charm: Tinker's Whetstone**
  - **Buff (Tireless Mending & Hone):** Every 5s, restores 1 durability to your main-hand tool or armor. Sneaking still for 2s sharpens your blade, giving +1.5 damage for 20s.
  - **Discipline Cost (Workman's Burden):** -10% base attack speed while idle. If you remain stationary for more than 4s, you suffer Mining Fatigue I until you move again.
- **Set Bonus: The Eternal Engine.**
  - Gale Surge automatically triggers Field Mending on your entire armor set and repairs 5 durability on all carried weapons. Dashing through an ally grants them Speed II for 4s.
- **Opposing Sin Interaction (Atonement with Sloth):**
  - **Drawback Nullified:** Sloth's *Inertia* (Slowness II after standing) and *Heavy* (-10% movement speed while holding the shield) are completely eliminated.
  - **Tempering Tax:** Sloth's Abyssal Bulwark can no longer passively build Pressure while idling in grass; Pressure can only be generated through active parrying and movement.
- **Opposing Sin Interaction (Atonement with Melancholy):**
  - **Drawback Nullified:** Melancholy's *Withdrawn* (team support skips you, −5% chill, powder-snow damage) is removed. Work draws the mourner back among others.
  - **Tempering Tax:** *Solitude* bonus damage is disabled (you're no longer alone in spirit), and the Moonlit Pendant's night Strength I is lost.
- **Deed-Based Tiers:**
  - *Tier 2:* Perform 40 Gale Surges during active combat. Gale Surge cooldown 4s -> 3s; Momentum max speed +15% -> +20%.
  - *Tier 3:* Repair 200 durability on equipment using the Whetstone. Arcing Spark chains to 4 enemies; Gale Surge dashes cleanse Slowness and Webbing.
- **Look & Sound:**
  - Particles: `electric_spark` + `copper_fire_flame` + `crit`.
  - Sounds: `block.anvil.use` (pitch 1.6) on mending; `item.trident.riptide_1` on Gale Surge.
  - Name Gradient: Forge Copper to Tempered Steel (`#B87333` → `#9CA3AF` → `#E5E7EB`).

---

## 3. Technical Architecture & Integration

The Seven Heavenly Virtues will mirror the architectural patterns established by the Seven Deadly Sins (`data/kandy/function/sin/`), plugging directly into the shared engine without duplicate dispatchers.

```
data/kandy/
  function/
    virtue/
      tick.mcfunction              # Runs virtue/holders, ticks active virtues, ticks cooldowns
      holders.mcfunction           # Tags .w, .wi, .c, .set, and detects atonement pairings
      active.mcfunction            # Macro router for virtue weapon actives
      tier.mcfunction              # Reads kandy.vt (virtue tier 1, 2, 3)
      deed.mcfunction              # Shared deed counter (calls virtue/retier)
      setup.mcfunction             # Scoreboard objectives init
      uninstall.mcfunction         # Clean teardown
      <virtue>/                    # x7 folders (humility, charity, chastity, kindness, temperance, patience, diligence)
        weapon/
          tick.mcfunction
          hit.mcfunction
          active.mcfunction
          give.mcfunction
          give_tier.mcfunction
          retier.mcfunction
        charm/
          tick.mcfunction
          give.mcfunction
        set.mcfunction
    sin/                           # Existing sin core (unmodified, receives atonement checks)
```

### Custom Data Specification

All virtue weapons and charms adhere strictly to the clean custom_data format:

```json
// Virtue Weapons
{virtue: "humility", realm: "virtue", type: "weapon", tier: 1, deeds: 0}
{virtue: "charity",  realm: "virtue", type: "weapon", tier: 1, deeds: 0}

// Virtue Charms
{virtue: "humility", realm: "virtue", type: "charm", tier: 1}
{virtue: "charity",  realm: "virtue", type: "charm", tier: 1}
```

`realm:"virtue"` lets `sin/tier` skip virtue weapons (it matches any `type:"weapon"`, so a virtue mace in the main hand would otherwise set the tier of a Sloth shield in the offhand), and lets `virtue/tier` read only virtue weapons.

**Backward Compatibility:**
Items forged prior to the virtue update will continue to register as Tier 1 via their legacy custom_data tags in `virtue/holders.mcfunction`:
- `{ability: "Gravity"}` -> Humility Weapon T1
- `{ability: "Warhorn"}` -> Charity Weapon T1
- `{ability: "Eclipse"}` -> Chastity Weapon T1
- `{ability: "Lifebloom"}` -> Kindness Weapon T1
- `{ability: "Tempest"}` -> Diligence Weapon T1
- `{charm: "MerchantSigil"}` -> Charity Charm T1
- `{charm: "AlchemistCatalyst"}` -> Chastity Charm T1
- `{charm: "BeastmastersWhistle"}` -> Kindness Charm T1
- `{charm: "StormcallerCoil"}` -> Patience Charm T1
- `{charm: "TinkersWhetstone"}` -> Diligence Charm T1
- `{charm: "PredatorsFang"}` -> Humility Charm T1
- `{charm: "ReapersKnuckle"}` -> Temperance Charm T1

Temperance and Patience are charm-only (Option A): their `.set` is the charm carried with an ordinary item (no custom data) or nothing in the main hand.

### Scoreboards and Tags

#### Objectives
| Objective | Type | Purpose |
|---|---|---|
| `kandy.cd.<virtue>` | `dummy` | Active ability cooldown for virtue weapons (e.g., `kandy.cd.charity`, `kandy.cd.humility`). |
| `kandy.cdmax.<virtue>` | `dummy` | Cooldown starting duration for HUD boss bar rendering. |
| `kandy.ccd.<virtue>` | `dummy` | Charm proc cooldown (e.g. Alchemist Transmutation). |
| `kandy.vt` | `dummy` | Held virtue weapon tier (1, 2, or 3). |
| `kandy.vdeed` | `dummy` | Current deed progression counter on weapon. |

#### Tags
| Tag | Meaning |
|---|---|
| `kandy.<virtue>.w` | Player is holding the virtue weapon in main hand (Warhorn: either hand). |
| `kandy.<virtue>.wi` | Player has the virtue weapon anywhere in inventory. |
| `kandy.<virtue>.c` | Player is carrying the virtue charm. |
| `kandy.<virtue>.set` | Player has both weapon and charm of that virtue active. |
| `kandy.atonement.<sin>` | Player carries a working sin charm and its opposing virtue charm (e.g. `kandy.atonement.pride`). Named by the sin because a virtue can atone two sins. |

### How Atonement Plugs into the Sin Core Without Duplication

Order matters. The quarrel block in `sin/holders.mcfunction` removes every `kandy.<sin>.c` tag from a quarrelling player, so atonement must be checked **after** it (a quarrelling player gets no atonement). The virtue `.c` tags must already exist by then, so `kandy:tick` runs `virtue/holders` **before** `sin/tick`.

At the top of `sin/holders.mcfunction`, alongside the other tag resets:
```mcfunction
tag @a remove kandy.atonement.pride
tag @a remove kandy.atonement.vanity
tag @a remove kandy.atonement.greed
tag @a remove kandy.atonement.lust
tag @a remove kandy.atonement.envy
tag @a remove kandy.atonement.gluttony
tag @a remove kandy.atonement.wrath
tag @a remove kandy.atonement.sloth
tag @a remove kandy.atonement.melancholy
```

Right after the quarrel block (after the `tag @a[tag=kandy.quarrel] remove kandy.<sin>.c` lines):
```mcfunction
# Atonement checks: Sin + Opposing Virtue pairs
tag @a[tag=kandy.pride.c,tag=kandy.humility.c] add kandy.atonement.pride
tag @a[tag=kandy.vanity.c,tag=kandy.humility.c] add kandy.atonement.vanity
tag @a[tag=kandy.greed.c,tag=kandy.charity.c] add kandy.atonement.greed
tag @a[tag=kandy.lust.c,tag=kandy.chastity.c] add kandy.atonement.lust
tag @a[tag=kandy.envy.c,tag=kandy.kindness.c] add kandy.atonement.envy
tag @a[tag=kandy.gluttony.c,tag=kandy.temperance.c] add kandy.atonement.gluttony
tag @a[tag=kandy.wrath.c,tag=kandy.patience.c] add kandy.atonement.wrath
tag @a[tag=kandy.sloth.c,tag=kandy.diligence.c] add kandy.atonement.sloth
tag @a[tag=kandy.melancholy.c,tag=kandy.diligence.c] add kandy.atonement.melancholy
```
Inside each sin's drawback file (e.g. `sin/pride/weapon/fall.mcfunction`), a single gate line bypasses the penalty:
```mcfunction
# If purified by Humility, skip The Fall penalty
execute if entity @s[tag=kandy.atonement.pride] run return 0
```
This requires zero code duplication and provides clean, modular interaction.

---

## 4. Migration Plan per Existing Function

| Existing Path | Action | Destination / New Role | Changes Required |
|---|---|---|---|
| `function/worldbreaker/` | **rename** | `virtue/humility/weapon/` | Update custom_data to `{virtue:"humility",type:"weapon"}`; integrate cooldown to `kandy.cd.humility`; add Lowly Stance and Grounded on-hit; link deeds to `virtue/deed`. |
| `function/predators_fang/` | **rename** | `virtue/humility/charm/` | Invert logic from executing weak to bonus damage vs high-HP targets; add Self-Effacement discipline cost. |
| `function/warhorn/` | **rename** | `virtue/charity/weapon/` | Add custom_data `{virtue:"charity",type:"weapon"}`; route cooldown to `kandy.cd.charity`; add Benefactor XP sharing; link deeds. |
| `function/merchant_sigil/` | **rename** | `virtue/charity/charm/` | Add custom_data `{virtue:"charity",type:"charm"}`; add The Tithe 25% XP/gold distribution to team. |
| `function/eclipse/` | **rename** | `virtue/chastity/weapon/` | Add custom_data `{virtue:"chastity",type:"weapon"}`; route active to `kandy.cd.chastity`; add Untouchable Sanctum repelling aura. |
| `function/alchemist/` | **rename** | `virtue/chastity/charm/` | Add custom_data `{virtue:"chastity",type:"charm"}`; add Abstinence discipline cost; cooldown to `kandy.ccd.chastity`. |
| `function/lifebloom/` | **rename** | `virtue/kindness/weapon/` | Add custom_data `{virtue:"kindness",type:"weapon"}`; route active to `kandy.cd.kindness`; preserve Healer's Oath; link deeds. |
| `function/beastmasters_whistle/` | **rename** | `virtue/kindness/charm/` | Add custom_data `{virtue:"kindness",type:"charm"}`; add Shared Wound lethal intercept mechanic. |
| `function/tempest/` | **rename** | `virtue/diligence/weapon/` | Add custom_data `{virtue:"diligence",type:"weapon"}`; route active to `kandy.cd.diligence`; add Unceasing Momentum speed stacking; link deeds. |
| `function/tinkers_whetstone/` | **rename** | `virtue/diligence/charm/` | Add custom_data `{virtue:"diligence",type:"charm"}`; add Workman's Burden stationary penalty. |
| `function/stormcaller_coil/` | **rename** | `virtue/patience/charm/` | Add custom_data `{virtue:"patience",type:"charm"}`; add Inner Restraint discipline cost. |
| `function/reapers_knuckle/` | **rename** | `virtue/temperance/charm/` | Invert logic to Ascetic's Rosary: cap max health to 10 hearts, buff defense between 4-7 hunger shanks. |
| `function/team/` | **modify** | `function/team/` | Ensure team-targeting functions (e.g. `tag_allies.mcfunction`) support Charity, Kindness, and Warhorn buffs without conflict. |
| `holders.mcfunction` | **modify** | `holders.mcfunction` | Remove old weapon/charm detection lines; replace with call to `virtue/holders`. |
| `tick.mcfunction` | **modify** | `tick.mcfunction` | Add `function kandy:virtue/holders` right **before** `sin/tick` (atonement reads virtue tags), and `function kandy:virtue/tick` right after it. `virtue/tick` then skips calling `holders` itself. |
| `sin/holders.mcfunction` | **modify** | `sin/holders.mcfunction` | Add the atonement reset and checks (see §3). |
| sin drawback files | **modify** | e.g. `sin/pride/weapon/fall`, `sin/vanity/weapon/hurt`, `sin/melancholy/...` | One `execute if entity @s[tag=kandy.atonement.<sin>] run return 0` gate per drawback, plus the Tempering Tax checks. |
| `load.mcfunction` | **modify** | `load.mcfunction` | Add `function kandy:virtue/setup`. |
| `uninstall.mcfunction`| **modify** | `uninstall.mcfunction` | Add `function kandy:virtue/uninstall`. |
| `menu.mcfunction` | **modify** | `menu.mcfunction` | Group items into **Seven Deadly Sins**, **Seven Heavenly Virtues**, and **Trinkets**. |
| `hud/` | **modify** | `hud/` | Add boss bar cooldown tracking for `kandy.cd.<virtue>` and `kandy.ccd.<virtue>`. |

---

## 5. Balance Matrix: Virtues vs Sins

Virtues and Sins are balanced on a 1–5 scale.
- **Damage:** Raw combat output and burst.
- **Utility:** Crowd control, team buffs, movement, and survivability.
- **Discipline Cost:** The personal sacrifice, restriction, or team commitment required (replaces Sin's "Risk").
- **Target Net Power:** `Damage + Utility - Discipline Cost = 3` for every Virtue, matching the 3-point benchmark of the Sins.

| Virtue | Damage | Utility | Discipline Cost | Net Power | Best Suited For | Countered By | Mirror Sin Matchup |
|---|---|---|---|---|---|---|---|
| **Humility** | 3 | 4 | 4 | **3** | Grounding aerial threats, peeling for team, heavy crowd control | Fast ranged kiting, open flat terrain | Counters Pride's leap; brings Wyrmspear down to earth. Removes Vanity's shame. |
| **Charity** | 1 | 5 | 3 | **3** | Full-team rallying, massive group buffs, distributing XP/wealth | Solo survival (useless alone), high sustained single-target burst | Cancels Greed's weight; redistributes hoarded wealth. |
| **Chastity** | 4 | 3 | 4 | **3** | Long-range zone control, status cleansing, repelling melee rushers | Ambush close-quarters melee, shield blockers | Neutralizes Lust's bleed; keeps reckless rushers at bay. |
| **Kindness** | 1 | 5 | 3 | **3** | Sustained team healing, pet swarms, preventing ally deaths | Burst one-shots (cannot out-heal fatal strikes), self-defense | Inverts Envy's Covet; copies buffs for the team. |
| **Temperance** | 3 | 4 | 4 | **3** | Dampening extreme burst damage, anti-buff dueling, steady survival | High sustained chip damage, armor-piercing damage | Curbs Gluttony's hunger; caps excessive Feast hearts. |
| **Patience** | 4 | 3 | 4 | **3** | Absorbing alpha-strikes, parry stuns, explosive counter-bursts | Passive ranged kiting, players who refuse to attack | Extinguishes Wrath's Overheat; slows rage into rhythm. |
| **Diligence** | 4 | 3 | 4 | **3** | Rapid battlefield mobility, gear mending, relentless pressure | Ground roots, tight indoor spaces, stationary defense | Strips Sloth's Inertia; forces active kinetic mastery. Draws Melancholy out of withdrawal. |

---

## 6. Open Design Decisions for User Approval

Before proceeding to implementation code, please review and confirm:

1. **Gaps Resolution (Patience & Temperance):**
   - Recommended: **Option A** for now. Two new weapons is the largest cost in this plan; they can be added later without changing anything else.
   - Do you prefer **Option A** (Keep Temperance and Patience as **Charm-Only Monastic Virtues**, fitting the ascetic lore of pure spiritual discipline) or **Option B** (Forge two new weapons: *Ascetic's Quarterstaff* for Temperance and *Aegis of Serenity* for Patience)?
2. **Repurposing the Two Misfit Charms:**
   - Confirm approval of inverting **Predator's Fang** into the *Humble Stone* (punishes higher-HP targets) and **Reaper's Knuckle** into the *Ascetic's Rosary* (health cap + fasting resistance).
3. **The Atonement Mechanic:**
   - Confirm approval of the dual-carrying rule: holding an opposing Sin + Virtue cancels the Sin's drawback in exchange for a disciplinary tax/communal redistribution.
   - Proposed: a quarrelling player gets no atonement (checked after the quarrel). The alternative is checking before the quarrel so atonement survives it, but then a quarrelling player loses the charm's buffs and keeps its atonement, which is odd.
4. **Hidden Sins:**
   - Confirm Humility atones Vanity and Diligence atones Melancholy (Gregory's folding), rather than adding an eighth and ninth virtue.

---
[[Virtue Core]] · Back to [[Ideas Index]] · [[Home]]
