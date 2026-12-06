# mod-starter-experience

Custom starting-zone changes for this server.

## What new characters get

- In their bags: the Adventurer's Multitool (item 9100002), which works as Mining Pick, Skinning Knife and
  Blacksmith Hammer.

## Contents

| File | What it does |
|---|---|
| `src/solo_dungeons.cpp` | Lone Wolf and Momentum bonuses for soloing dungeons |
| `src/attunements.cpp` | Attunements: the Attunement Keeper menu, saving each character's choices, and the bonuses |
| `data/sql/db-world/mod_starter_experience_01_profession_level.sql` | Apprentice training at level 1 (was 5) |
| `data/sql/db-world/mod_starter_experience_05_starting_tools.sql` | Adventurer's Multitool and the starting tools; removes the old Trainer's Tome |
| `data/sql/db-world/mod_starter_experience_06_trim_starting_tools.sql` | Drops the Enchanting, Jewelcrafting and Inscription tools; removes the multitool's use effect |
| `data/sql/db-world/mod_starter_experience_07_skinnable_starting_beasts.sql` | Makes the level 1-4 starting-zone beasts skinnable |
| `data/sql/db-world/mod_starter_experience_08_starting_copper_veins.sql` | 6 Copper Veins in each starting zone (removed by 19) |
| `data/sql/db-world/mod_starter_experience_09_starting_linen.sql` | Linen Cloth (30%) from the enemy mobs of every starting zone |
| `data/sql/db-world/mod_starter_experience_10_worthy_rewards.sql` | Prove Your Worth reward items (first version) |
| `data/sql/db-world/mod_starter_experience_11_worthy_weapons.sql` | Prove Your Worth rewards as weapons every race of the class can use |
| `data/sql/db-world/mod_starter_experience_12_prove_your_worth.sql` | Prove Your Worth: Trial Wardens, tough mobs, the head quest item and the class quests |
| `data/sql/db-world/mod_starter_experience_13_attunements.sql` | Attunement tables and starter attunements, Attunement Keepers in the capitals |
| `data/sql/db-world/mod_starter_experience_14_tough_mob_tuning.sql` | Tough mobs: not elite, half the health |
| `data/sql/db-world/mod_starter_experience_15_attunement_keeper_quest.sql` | The Attunement Keeper follow-up quest and keepers in the first towns |
| `data/sql/db-world/mod_starter_experience_16_attunement_changes.sql` | Removes Marked Prey and Shadowed Light; Frost Ward procs from Frostbolt |
| `data/sql/db-world/mod_starter_experience_17_more_attunements.sql` | 25 more starter attunements on other rotation abilities (replaced by 18) |
| `data/sql/db-world/mod_starter_experience_18_attunement_bonuses.sql` | Attunements reworked: haste, crit or regeneration, the same strength at every level |
| `data/sql/db-characters/mod_starter_experience_02_reset_attunements.sql` | Clears characters' old attunement choices |
| `data/sql/db-world/mod_starter_experience_19_trim_starting_zones.sql` | Removes the starting-zone Copper Veins; Swiftness and Precision 10%, Renewal 5% |
| `data/sql/db-world/mod_starter_experience_20_all_races_all_classes.sql` | Every class for every race: start locations, action bars, skills, outfits, extra class trainers |
| `data/sql/db-world/mod_starter_experience_21_class_quests_all_races.sql` | Opens class quests to the new race/class pairs; local Call of Earth replicas |
| `data/sql/db-world/mod_starter_experience_22_block_outland_northrend.sql` | Closes the Dark Portal, Northrend, the Northrend boats/zeppelins and mage teleports to Shattrath/Dalaran |
| `data/sql/db-world/mod_starter_experience_23_remove_school_immunities.sql` | Removes single-school immunities (e.g. fire elementals vs Fireball) from non-boss creatures |
| `data/sql/db-world/mod_starter_experience_24_remove_immunity_auras.sql` | Removes permanent immunity auras from four creatures file 23 missed (e.g. Molten Elemental) |
| `data/sql/db-world/mod_starter_experience_25_buff_icons.sql` | Buff-bar spells 91001-91005 for attunements, Lone Wolf and Momentum |
| `data/sql/db-world/mod_starter_experience_26_elemental_spells.sql` | Spells 91006-91013: elemental attunement buff icons and effects |
| `data/sql/db-world/mod_starter_experience_27_elemental_attunements.sql` | Elemental Attunement quest, auction house keepers, three elementals, Lightning/Fire/Frost attunements |
| `data/sql/db-world/mod_starter_experience_28_elemental_slot_and_quest_markers.sql` | Elemental slot 2, Lightning/Fire values, elemental spawns, map markers for all module quests |
| `data/sql/db-world/mod_starter_experience_29_fix_elemental_spells.sql` | Fixes Frozen (needed an already-frozen target) and facing checks on the elemental spells |
| `data/sql/db-world/mod_starter_experience_30_stronger_attunements_lone_wolf.sql` | Swiftness and Precision 20%, Renewal 15%, matching buff tooltips |
| `data/sql/db-world/mod_starter_experience_31_renewal_per_second.sql` | Renewal 3% every second |
| `data/sql/db-world/mod_starter_experience_32_attunement_tome.sql` | Tome of Attunement (item 9100004, spell 91014), Prove Your Worth reward; removes the capital inn keepers |
| `data/sql/db-world/mod_starter_experience_33_move_auction_house_keepers.sql` | Auction house keepers at the positions chosen in game, with their map markers |
| `data/sql/db-world/mod_starter_experience_34_tome_no_expiry.sql` | Tome of Attunement no longer expires after 7 days |
| `data/sql/db-world/mod_starter_experience_35_attunements_quest_header.sql` | "Attunements" quest log header (quest sort 500) for Elemental Attunement |
| `data/sql/db-characters/mod_starter_experience_01_attunements.sql` | Per-character attunement tables |
| `data/sql/db-characters/mod_starter_experience_03_tome_no_expiry.sql` | Clears the 7-day timer on tomes already handed out |

Existing characters can get the multitool with `.additem 9100002`. They don't get the professions automatically.

## Prove Your Worth

A Trial Warden beside each starting zone's first quest giver offers Prove Your Worth (level 3+): kill the zone's tough
mob, a level 5 named enemy (1.25x health, 1.5x damage), and bring back the Head of a Worthy Foe. The reward depends on class (table below).

| Zone | Trial Warden | Tough mob | Where |
|---|---|---|---|
| Northshire Valley | Warden Aldric Hale | Mulvane the Bruiser, Defias Enforcer | Among the Defias Thugs |
| Coldridge Valley | Warden Brenna Coalbeard | Gruk Stonejaw, Rockjaw Bruiser | Among the Burly Rockjaw Troggs |
| Shadowglen | Warden Ilyara Moonshade | Thornhide, Grell Elder | Among the Grell |
| Ammen Vale | Warden Tavaar | Blightfeather, Mutated Elder | Among the Mutated Owlkin |
| Valley of Trials | Warden Grokka | Felgrin the Vile, Burning Familiar | Among the Vile Familiars |
| Deathknell | Warden Ezra Vane | Boneguard Varek, Risen Champion | Among the Rattlecage Skeletons |
| Camp Narache | Warden Hakota Stormhoof | Gnashpaw, Palemane Packleader | Among the Palemane gnolls |
| Sunstrider Isle | Warden Saelis Dawnblade | Lumivar, Unbound Wraith | Among the Arcane Wraiths |

Completing it also unlocks that class's starter Attunements.

## Attunements

A lasting bonus each character chooses, for free, at an Attunement Keeper beside the innkeeper in each capital
(Stormwind, Ironforge, Darnassus, The Exodar, Orgrimmar, Undercity, Thunder Bluff, Silvermoon) and in each starting
zone's first town (Goldshire, Kharanos, Dolanaar, Azure Watch, Razor Hill, Brill, Bloodhoof Village, Falconwing
Square). After Prove Your Worth, the Trial Warden gives The Attunement Keeper: go to the keeper in the next town and
choose your first attunement.

| Attunement | Bonus |
|---|---|
| Swiftness | 20% haste (melee, ranged and spell) |
| Precision | 20% critical strike chance (melee, ranged and spell) |
| Renewal | 3% of max health and mana every second |

Bonuses are percentages, so they stay the same strength at every level: haste and crit are added as combat rating and
recalculated on each level-up. Slot 1 opens with Prove Your Worth; slots 2 and 3 open with quests listed in
`mod_attunement_slot_quest`. Attunements are rows in `mod_attunement` (see file 18 for the columns).

### Rewards

| Class | Item | Starting ability |
|---|---|---|
| Warrior | Greatsword of the Worthy (9100011), two-handed sword | Heroic Strike |
| Paladin | Claymore of the Worthy (9100012), two-handed sword | Seal of Righteousness |
| Hunter | Choice: Longbow (9100013), Rifle (9100020) or Crossbow (9100021) of the Worthy | Serpent Sting |
| Rogue | Fang of the Worthy (9100014), dagger | Sinister Strike |
| Priest | Crook of the Worthy (9100015), staff | Smite |
| Shaman | Choice: Totemstaff of the Worthy (9100022) or Ward of the Worthy (9100016), shield | Lightning Bolt |
| Mage | Staff of the Worthy (9100017) | Fireball |
| Warlock | Dreadstaff of the Worthy (9100018) | Shadow Bolt |
| Druid | Oakstaff of the Worthy (9100019) | Wrath |

## All races, all classes

Every race can be every class. The character screen needs `patch-z.mpq` in the client's `Data` folder (it unlocks the
new race/class pairs there); file 20 does the server side:

- Start locations: each new pair starts in its race's usual starting area.
- Action bars: the class's usual starting buttons plus the race's racial ability.
- Starting outfits and skill rules: copied from `patch-z.mpq` into `charstartoutfit_dbc` and `skillraceclassinfo_dbc`,
  so the server gives the same gear the character screen shows. Only the new pairs' outfits are added; existing
  characters' outfits are unchanged.
- Weapon skills for starting weapons a race didn't use before (for example Guns for Human hunters).
- Class trainers: each starting area gets a trainer for every class it doesn't already train (26 in all), in a line
  just behind its Trial Warden. They teach the full class list.

### Class quests (file 21)

Some abilities only come from class quests, and each quest version is limited to certain races. File 21 adds the new
races to one version per ability, on their own faction and as close to their start as possible:

| Ability | New races and where they go |
|---|---|
| Earth Totem (shaman, 4) | Human, Dwarf, Gnome, Night Elf, Undead, Blood Elf: Spirit of Earth behind the Shaman Trainer in their starting area (replica quest: slay 6 local enemies) |
| Fire Totem (shaman, 10) | Already open to every race of each faction |
| Water and Air Totems (shaman, 20 and 30) | Alliance races: Farseer Nobundo's chain in The Exodar. Undead and Blood Elf were already open |
| Taming the Beast (hunter, 10) | Human and Gnome: Grif Wildheart, Kharanos. Undead: Lieutenant Dawnrunner, Eversong Woods |
| Voidwalker (warlock, 10) | Tauren and Troll: Gan'rul Bloodeye, Orgrimmar. Others were already open |
| Dreadsteed (warlock, 60) | Opened to every warlock race |
| Bear Form (druid, 10) | Alliance races: Mathrengyl Bearwalker, Darnassus. Horde races: Turak Runetotem, Thunder Bluff |
| Redemption (paladin, 12) | Horde races: Knight-Lord Bloodvalor, Silvermoon. Night Elf: Jol, Azuremyst Isle. Gnome: Tiza Battleforge, Ironforge |
| Charger (paladin, 60) | Horde races: Lord Solanar Bloodwrath, Silvermoon. Night Elf and Gnome: Lord Grayson Shadowbreaker, Stormwind |

Already open to everyone, so nothing to change: Succubus, Felhunter, Felsteed, Infernal and Doomguard (warlock),
Power over Poison (druid), Defensive and Berserker Stance (warrior), Poisons (rogue). Paladin warhorses and Aquatic
Form are taught by trainers.

## Solo dungeons

`src/solo_dungeons.cpp`. Two bonuses inside 5-player dungeons only (not raids or battlegrounds), for the player and
their pets and totems. Values are constants at the top of the file.

**Lone Wolf**, per empty party slot (party members elsewhere count as empty; solo is 4 empty slots):
+10% damage done, +10% healing done, 15% less damage taken from enemies. Solo: +40%, +40%, -60%.

**Momentum**: each kill adds a stack, up to 10. Each stack is +3% damage and healing done (+30% at 10 stacks).
Stacks hold for 60 seconds after the last kill, then one falls off every 20 seconds. Momentum holds while sitting
(eating or drinking), halves on death and resets on leaving the dungeon.

For 10 seconds after each kill: 3% of max health and 3% of max mana every second (in combat and while casting too),
plus 1 rage per second (warriors, Bear Form) or 20% faster energy regeneration (rogues, Cat Form). A new kill restarts
the 10 seconds.

Stack changes also show as yellow text in the middle of the screen.

## Tome of Attunement

Item 9100004, rewarded by Prove Your Worth along with the weapon. Using it opens the same attunement menu as a keeper,
anywhere out of combat. Any Attunement Keeper gives a new one ("I need a Tome of Attunement.") to characters who have
an attunement slot and no tome, which covers characters who finished Prove Your Worth before the tome existed. The
keepers beside the capital innkeepers were removed (file 32); the first-town keepers and the auction house keepers
remain.

## Elemental attunements

Level 10 quest **Elemental Attunement** (9100431) from the Attunement Keepers outside the eight capital auction houses
(entry 9100322, spawns 9100617-9100624; handed in at any keeper). Kill one Crackling Stormling (9100331), Smoldering
Emberling (9100332) and Rimebound Frostling (9100333). Two of each are spawned (file 28) in Westfall, Loch Modan,
Darkshore, The Barrens and Silverpine Forest. Completing it opens attunement **slot 2, the elemental slot**: it only
takes these three, and slot 1 only takes the others.

| Attunement | Effect (on each direct hit: attacks and damaging spells, not damage over time) |
|---|---|
| Lightning | 50% chance: Lightning Strike for 50% of the hit, then jumps to up to 3 nearby enemies (10 yd) for 75%, 50%, 25% of the strike |
| Fire | Searing Flames for 25% of the hit, plus Burning: 20% of the hit over 6 sec (a new hit only replaces Burning if it burns harder) |
| Frost | Chilled: 10% slower per stack (up to 5, 6 sec); at 5 stacks Frozen (5 sec stun) |

The chance and percentages are the `Value` column in `mod_attunement` (Lightning: chance; Fire: extra fire %; Frost:
slow % per stack); the rest are constants at the top of `src/attunements.cpp`. Effects are spells 91009-91013, cast by
the C++ with the amounts worked out from the hit.

## Quest map markers

File 28 adds `quest_poi` entries for all the module's quests, so they show on the world map and minimap like the
game's own: shaded areas for objectives and a "?" where to hand in.

## Buff icons

Display-only buffs (the bonuses still come from the C++), added to `spell_dbc` by file 25 and to the client's
`Spell.dbc`. They can't be clicked off and stay through death.

| Spell | Buff | Icon shows |
|---|---|---|
| 91001 | Attunement: Swiftness | while active |
| 91002 | Attunement: Precision | while active |
| 91003 | Attunement: Renewal | while active |
| 91004 | Lone Wolf | in a dungeon; stack count = empty party slots |
| 91005 | Momentum | in a dungeon; stack count = Momentum stacks |
| 91006-91008 | Attunement: Lightning / Fire / Frost | while active |

Client: `patch-y.MPQ` (in `Data`) and `patch-enUS-y.MPQ` (in `Data\enUS`) carry the same `Spell.dbc`, so it wins
whichever folder the client loads last. It is a merge of the HD pack's `Spell.dbc` (`patch-enus-s.mpq`), the Spell
Editor changes in `patch-4.MPQ` (field by field, so both survive), and the five new spells. If you export a new
`Spell.dbc` from Spell Editor, these patches will hide it: the merge has to be rebuilt.

## Planned

1. Buffed starter crafted gear (stats, green quality, level 1, equip effects)
2. A mini boss at each starting-zone exit
3. Attunement slot quests at level 20 and later; attunements for higher levels and ways to discover them
4. Client patch: tooltips for attunements (item icons and right-click equip are done in `patch-y.MPQ`)

## Server-side setting (not in this module)

`MaxPrimaryTradeSkill` in `worldserver.conf` sets how many primary professions a character can learn (11 = all).

## Applying

SQL changes are applied automatically when the worldserver starts. C++ changes need CMake re-run and a rebuild.
`Updates.EnableDatabases` must include the world DB (default 7).
