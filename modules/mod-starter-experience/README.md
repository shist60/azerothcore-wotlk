# mod-starter-experience

Custom starting-zone changes for this server.

## Contents

| File | What it does |
|---|---|
| `data/sql/db-world/mod_starter_experience_01_profession_level.sql` | Apprentice training in all professions at level 1 (was 5) |
| `data/sql/db-world/mod_starter_experience_03_trainer_tome.sql` | Trainer's Tome item (9100001), its invisible trainers (creatures 9100101-9100131), and the tome in every new character's bags |
| `data/sql/db-world/mod_starter_experience_04_trainer_tome_model.sql` | Gives the tome's trainers a body shrunk to 1% (the client won't open a trainer with the invisible model) |
| `src/item_trainer_tome.cpp` | Trainer's Tome menu: summons the chosen invisible trainer and opens its training window |

## Trainer's Tome

Right-click the tome to pick your class trainer or any profession trainer. It works anywhere, at any level.
A tiny trainer that only you can see follows you for 5 minutes, or until you pick another one.
Existing characters can get the tome with `.additem 9100001`.

## Planned

1. Gathering nodes (copper, tin, herbs) in every starting zone
2. Buffed starter crafted gear (stats, green quality, level 1, equip effects)
3. A mini boss at each starting-zone exit

## Server-side setting (not in this module)

Set `MaxPrimaryTradeSkill = 11` in `worldserver.conf` so a character can learn every primary profession.

## Applying

SQL changes are applied automatically when the worldserver starts. C++ changes need CMake re-run and a rebuild.
`Updates.EnableDatabases` must include the world DB (default 7).
