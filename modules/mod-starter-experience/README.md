# mod-starter-experience

Custom starting-zone changes for this server.

## What new characters get

- All 11 primary professions at Apprentice (skill cap 75), taught on first login. Fishing, Cooking and First Aid
  are not included. Recipes still come from trainers.
- In their bags: the Adventurer's Multitool (item 9100002, works as Mining Pick, Skinning Knife, Blacksmith Hammer
  and Arclight Spanner), a Runed Copper Rod, a Jeweler's Kit and a Virtuoso Inking Set.

## Contents

| File | What it does |
|---|---|
| `src/player_starting_professions.cpp` | Teaches the Apprentice professions on a character's first login |
| `data/sql/db-world/mod_starter_experience_01_profession_level.sql` | Apprentice training at level 1 (was 5) |
| `data/sql/db-world/mod_starter_experience_05_starting_tools.sql` | Adventurer's Multitool and the starting tools; removes the old Trainer's Tome |

Existing characters can get the multitool with `.additem 9100002`. They don't get the professions automatically.

## Planned

1. Gathering nodes (copper, tin, herbs) in every starting zone
2. Buffed starter crafted gear (stats, green quality, level 1, equip effects)
3. A mini boss at each starting-zone exit

## Server-side setting (not in this module)

Set `MaxPrimaryTradeSkill = 11` in `worldserver.conf`. Otherwise the starting professions use up all of a
character's profession slots.

## Applying

SQL changes are applied automatically when the worldserver starts. C++ changes need CMake re-run and a rebuild.
`Updates.EnableDatabases` must include the world DB (default 7).
