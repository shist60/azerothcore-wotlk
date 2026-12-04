-- Make the starting-zone beasts (level 1-4) skinnable so Skinning and Leatherworking can be levelled before leaving.
-- They use the same skinning loot as other beasts their level: 100001 (mostly Ruined Leather Scraps, some Light
-- Leather) and, for the level 3-4 Battleboar, 100002 (more Light Leather).
-- Left out on purpose: spiders, moths, Mana Wyrms and quest or holiday creatures.
-- 69 Diseased Timber Wolf, 299 Diseased Young Wolf, 704 Ragged Timber Wolf, 705 Ragged Young Wolf,
-- 708 Small Crag Boar, 1508 Young Scavenger, 1509 Ragged Scavenger, 1512 Duskbat, 1984 Young Thistle Boar,
-- 1985 Thistle Boar, 2031 Young Nightsaber, 2032 Mangy Nightsaber, 2955 Plainstrider, 2961 Mountain Cougar,
-- 3124 Scorpid Worker, 15366 Springpaw Cub, 15372 Springpaw Lynx
UPDATE `creature_template` SET `skinloot` = 100001
WHERE `entry` IN (69, 299, 704, 705, 708, 1508, 1509, 1512, 1984, 1985, 2031, 2032, 2955, 2961, 3124, 15366, 15372)
AND `skinloot` = 0;

-- 2966 Battleboar
UPDATE `creature_template` SET `skinloot` = 100002 WHERE `entry` = 2966 AND `skinloot` = 0;
