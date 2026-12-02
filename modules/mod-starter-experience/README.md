# mod-starter-experience

Custom starting-zone changes for this server.

## Contents

| File | What it does |
|---|---|
| `data/sql/db-world/mod_starter_experience_01_profession_level.sql` | Apprentice training in all professions at level 1 (was 5) |

## Planned

1. Profession trainers and gathering nodes in every starting zone
2. Buffed starter crafted gear (stats, green quality, level 1, equip effects)
3. A mini boss at each starting-zone exit

## Server-side setting (not in this module)

Set `MaxPrimaryTradeSkill = 11` in `worldserver.conf` so a character can learn every primary profession.

## Applying

The SQL is applied automatically when the worldserver starts, as long as the module was present at build time
(re-run CMake and rebuild after adding the module) and `Updates.EnableDatabases` includes the world DB (default 7).
