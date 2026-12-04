# mod-starter-experience

Custom starting-zone changes for this server.

## What new characters get

- Blacksmithing, Leatherworking, Tailoring, Mining and Skinning at Apprentice (skill cap 75), taught on first login.
  Recipes still come from trainers. Other professions can be learned from trainers as usual.
- In their bags: the Adventurer's Multitool (item 9100002), which works as Mining Pick, Skinning Knife and
  Blacksmith Hammer.

## Contents

| File | What it does |
|---|---|
| `src/player_starting_professions.cpp` | Teaches the Apprentice professions on a character's first login |
| `data/sql/db-world/mod_starter_experience_01_profession_level.sql` | Apprentice training at level 1 (was 5) |
| `data/sql/db-world/mod_starter_experience_05_starting_tools.sql` | Adventurer's Multitool and the starting tools; removes the old Trainer's Tome |
| `data/sql/db-world/mod_starter_experience_06_trim_starting_tools.sql` | Drops the Enchanting, Jewelcrafting and Inscription tools; removes the multitool's use effect |
| `data/sql/db-world/mod_starter_experience_07_skinnable_starting_beasts.sql` | Makes the level 1-4 starting-zone beasts skinnable |
| `data/sql/db-world/mod_starter_experience_08_starting_copper_veins.sql` | 6 Copper Veins in each starting zone (gameobject guids 9100201-9100248) |

Existing characters can get the multitool with `.additem 9100002`. They don't get the professions automatically.

## Planned

1. Buffed starter crafted gear (stats, green quality, level 1, equip effects)
2. A mini boss at each starting-zone exit

## Server-side setting (not in this module)

Set `MaxPrimaryTradeSkill` in `worldserver.conf` above 5 (for example 11) so characters can learn more professions on
top of the 5 they start with.

## Applying

SQL changes are applied automatically when the worldserver starts. C++ changes need CMake re-run and a rebuild.
`Updates.EnableDatabases` must include the world DB (default 7).
