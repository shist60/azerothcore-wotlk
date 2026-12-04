-- Linen Cloth (2589) from the enemy mobs of every starting zone at 30%, so Tailoring can be levelled before
-- leaving. Normally Linen only drops from humanoids from about level 5, just outside the starting zones.
-- Loot ids match the creature entries; 1501 is shared by Mindless Zombie and Wretched Zombie (1503).
-- Camp Narache's Palemane Tanner and Skinner, and Northshire's Defias Cutpurse, already drop Linen.
-- Northshire Valley: Kobold Vermin, Kobold Worker, Defias Thug. Coldridge Valley: Rockjaw Trogg, Burly Rockjaw
-- Trogg, Frostmane Troll Whelp, Rockjaw Raider, Frostmane Novice. Shadowglen: Grell, Grellkin. Ammen Vale: Volatile
-- Mutation, Mutated Root Lasher, Nestlewood Owlkin, Mutated Owlkin. Valley of Trials: Vile Familiar. Deathknell:
-- Mindless Zombie, Wretched Ghoul, Rattlecage Skeleton, Scarlet Convert, Scarlet Initiate. Sunstrider Isle: Tender,
-- Feral Tender, Arcane Wraith.
DELETE FROM `creature_loot_template` WHERE `Item` = 2589 AND `Entry` IN (6, 257, 38, 707, 724, 706, 1718, 946, 1988, 1989, 16516, 16517, 16518, 16537, 3101, 1501, 1502, 1890, 1506, 1507, 15271, 15294, 15273);
INSERT INTO `creature_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`) VALUES
(6, 2589, 0, 30, 0, 1, 0, 1, 1, 'Kobold Vermin - Linen Cloth'),
(257, 2589, 0, 30, 0, 1, 0, 1, 1, 'Kobold Worker - Linen Cloth'),
(38, 2589, 0, 30, 0, 1, 0, 1, 1, 'Defias Thug - Linen Cloth'),
(707, 2589, 0, 30, 0, 1, 0, 1, 1, 'Rockjaw Trogg - Linen Cloth'),
(724, 2589, 0, 30, 0, 1, 0, 1, 1, 'Burly Rockjaw Trogg - Linen Cloth'),
(706, 2589, 0, 30, 0, 1, 0, 1, 1, 'Frostmane Troll Whelp - Linen Cloth'),
(1718, 2589, 0, 30, 0, 1, 0, 1, 1, 'Rockjaw Raider - Linen Cloth'),
(946, 2589, 0, 30, 0, 1, 0, 1, 1, 'Frostmane Novice - Linen Cloth'),
(1988, 2589, 0, 30, 0, 1, 0, 1, 1, 'Grell - Linen Cloth'),
(1989, 2589, 0, 30, 0, 1, 0, 1, 1, 'Grellkin - Linen Cloth'),
(16516, 2589, 0, 30, 0, 1, 0, 1, 1, 'Volatile Mutation - Linen Cloth'),
(16517, 2589, 0, 30, 0, 1, 0, 1, 1, 'Mutated Root Lasher - Linen Cloth'),
(16518, 2589, 0, 30, 0, 1, 0, 1, 1, 'Nestlewood Owlkin - Linen Cloth'),
(16537, 2589, 0, 30, 0, 1, 0, 1, 1, 'Mutated Owlkin - Linen Cloth'),
(3101, 2589, 0, 30, 0, 1, 0, 1, 1, 'Vile Familiar - Linen Cloth'),
(1501, 2589, 0, 30, 0, 1, 0, 1, 1, 'Mindless Zombie - Linen Cloth'),
(1502, 2589, 0, 30, 0, 1, 0, 1, 1, 'Wretched Ghoul - Linen Cloth'),
(1890, 2589, 0, 30, 0, 1, 0, 1, 1, 'Rattlecage Skeleton - Linen Cloth'),
(1506, 2589, 0, 30, 0, 1, 0, 1, 1, 'Scarlet Convert - Linen Cloth'),
(1507, 2589, 0, 30, 0, 1, 0, 1, 1, 'Scarlet Initiate - Linen Cloth'),
(15271, 2589, 0, 30, 0, 1, 0, 1, 1, 'Tender - Linen Cloth'),
(15294, 2589, 0, 30, 0, 1, 0, 1, 1, 'Feral Tender - Linen Cloth'),
(15273, 2589, 0, 30, 0, 1, 0, 1, 1, 'Arcane Wraith - Linen Cloth');
