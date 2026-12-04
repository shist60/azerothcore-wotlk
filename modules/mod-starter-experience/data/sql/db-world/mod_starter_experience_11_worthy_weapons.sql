-- Prove Your Worth rewards, revised: weapons every race of the class can use at level 1 (checked against
-- playercreateinfo_skills). Replaces the shields, gloves and off-hands from file 10 except the Rogue's dagger
-- (9100014) and the Shaman's shield (9100016), which stay.
-- Warrior and Paladin: two-handed sword (Blood Elf paladins can't use two-handed maces at level 1).
-- Priest, Mage, Warlock, Druid: staff. Shaman: staff (9100022) or the shield, their choice.
-- Hunter: bow (9100013), gun (9100020) or crossbow (9100021), their choice, since each race starts with one type.
-- Each item is a copy of an existing low-level weapon (for its model, type and ammo) with new damage and stats.

-- Warrior: Greatsword of the Worthy (two-handed sword), Heroic Strike. Copy of item 8178.
DELETE FROM `item_template` WHERE `entry` = 9100011;
DROP TEMPORARY TABLE IF EXISTS `tmp_worthy`;
CREATE TEMPORARY TABLE `tmp_worthy` SELECT * FROM `item_template` WHERE `entry` = 8178;
UPDATE `tmp_worthy` SET
`entry` = 9100011,
`name` = 'Greatsword of the Worthy',
`Quality` = 2,
`ItemLevel` = 10,
`RequiredLevel` = 4,
`AllowableClass` = 1,
`AllowableRace` = -1,
`bonding` = 1,
`BuyPrice` = 0,
`SellPrice` = 50,
`RandomProperty` = 0,
`RandomSuffix` = 0,
`ScalingStatDistribution` = 0,
`ScalingStatValue` = 0,
`dmg_min1` = 18,
`dmg_max1` = 28,
`delay` = 3300,
`description` = 'Increases the damage of your Heroic Strike by 15%.',
`stat_type1` = 4,
`stat_value1` = 3,
`stat_type2` = 7,
`stat_value2` = 2,
`stat_type3` = 0,
`stat_value3` = 0,
`stat_type4` = 0,
`stat_value4` = 0,
`stat_type5` = 0,
`stat_value5` = 0,
`stat_type6` = 0,
`stat_value6` = 0,
`stat_type7` = 0,
`stat_value7` = 0,
`stat_type8` = 0,
`stat_value8` = 0,
`stat_type9` = 0,
`stat_value9` = 0,
`stat_type10` = 0,
`stat_value10` = 0;
INSERT INTO `item_template` SELECT * FROM `tmp_worthy`;
DROP TEMPORARY TABLE `tmp_worthy`;

-- Paladin: Claymore of the Worthy (two-handed sword), Seal of Righteousness. Copy of item 3192.
DELETE FROM `item_template` WHERE `entry` = 9100012;
DROP TEMPORARY TABLE IF EXISTS `tmp_worthy`;
CREATE TEMPORARY TABLE `tmp_worthy` SELECT * FROM `item_template` WHERE `entry` = 3192;
UPDATE `tmp_worthy` SET
`entry` = 9100012,
`name` = 'Claymore of the Worthy',
`Quality` = 2,
`ItemLevel` = 10,
`RequiredLevel` = 4,
`AllowableClass` = 2,
`AllowableRace` = -1,
`bonding` = 1,
`BuyPrice` = 0,
`SellPrice` = 50,
`RandomProperty` = 0,
`RandomSuffix` = 0,
`ScalingStatDistribution` = 0,
`ScalingStatValue` = 0,
`dmg_min1` = 18,
`dmg_max1` = 28,
`delay` = 3300,
`description` = 'Increases the damage of your Seal of Righteousness by 15%.',
`stat_type1` = 4,
`stat_value1` = 2,
`stat_type2` = 5,
`stat_value2` = 1,
`stat_type3` = 7,
`stat_value3` = 2,
`stat_type4` = 0,
`stat_value4` = 0,
`stat_type5` = 0,
`stat_value5` = 0,
`stat_type6` = 0,
`stat_value6` = 0,
`stat_type7` = 0,
`stat_value7` = 0,
`stat_type8` = 0,
`stat_value8` = 0,
`stat_type9` = 0,
`stat_value9` = 0,
`stat_type10` = 0,
`stat_value10` = 0;
INSERT INTO `item_template` SELECT * FROM `tmp_worthy`;
DROP TEMPORARY TABLE `tmp_worthy`;

-- Hunter: Longbow of the Worthy (bow), Serpent Sting. Copy of item 8180.
DELETE FROM `item_template` WHERE `entry` = 9100013;
DROP TEMPORARY TABLE IF EXISTS `tmp_worthy`;
CREATE TEMPORARY TABLE `tmp_worthy` SELECT * FROM `item_template` WHERE `entry` = 8180;
UPDATE `tmp_worthy` SET
`entry` = 9100013,
`name` = 'Longbow of the Worthy',
`Quality` = 2,
`ItemLevel` = 10,
`RequiredLevel` = 4,
`AllowableClass` = 4,
`AllowableRace` = -1,
`bonding` = 1,
`BuyPrice` = 0,
`SellPrice` = 50,
`RandomProperty` = 0,
`RandomSuffix` = 0,
`ScalingStatDistribution` = 0,
`ScalingStatValue` = 0,
`dmg_min1` = 10,
`dmg_max1` = 19,
`delay` = 2600,
`description` = 'Increases the damage of your Serpent Sting by 15%.',
`stat_type1` = 3,
`stat_value1` = 2,
`stat_type2` = 7,
`stat_value2` = 1,
`stat_type3` = 0,
`stat_value3` = 0,
`stat_type4` = 0,
`stat_value4` = 0,
`stat_type5` = 0,
`stat_value5` = 0,
`stat_type6` = 0,
`stat_value6` = 0,
`stat_type7` = 0,
`stat_value7` = 0,
`stat_type8` = 0,
`stat_value8` = 0,
`stat_type9` = 0,
`stat_value9` = 0,
`stat_type10` = 0,
`stat_value10` = 0;
INSERT INTO `item_template` SELECT * FROM `tmp_worthy`;
DROP TEMPORARY TABLE `tmp_worthy`;

-- Hunter: Rifle of the Worthy (gun), Serpent Sting. Copy of item 4362.
DELETE FROM `item_template` WHERE `entry` = 9100020;
DROP TEMPORARY TABLE IF EXISTS `tmp_worthy`;
CREATE TEMPORARY TABLE `tmp_worthy` SELECT * FROM `item_template` WHERE `entry` = 4362;
UPDATE `tmp_worthy` SET
`entry` = 9100020,
`name` = 'Rifle of the Worthy',
`Quality` = 2,
`ItemLevel` = 10,
`RequiredLevel` = 4,
`AllowableClass` = 4,
`AllowableRace` = -1,
`bonding` = 1,
`BuyPrice` = 0,
`SellPrice` = 50,
`RandomProperty` = 0,
`RandomSuffix` = 0,
`ScalingStatDistribution` = 0,
`ScalingStatValue` = 0,
`dmg_min1` = 9,
`dmg_max1` = 17,
`delay` = 2300,
`description` = 'Increases the damage of your Serpent Sting by 15%.',
`stat_type1` = 3,
`stat_value1` = 2,
`stat_type2` = 7,
`stat_value2` = 1,
`stat_type3` = 0,
`stat_value3` = 0,
`stat_type4` = 0,
`stat_value4` = 0,
`stat_type5` = 0,
`stat_value5` = 0,
`stat_type6` = 0,
`stat_value6` = 0,
`stat_type7` = 0,
`stat_value7` = 0,
`stat_type8` = 0,
`stat_value8` = 0,
`stat_type9` = 0,
`stat_value9` = 0,
`stat_type10` = 0,
`stat_value10` = 0;
INSERT INTO `item_template` SELECT * FROM `tmp_worthy`;
DROP TEMPORARY TABLE `tmp_worthy`;

-- Hunter: Crossbow of the Worthy (crossbow), Serpent Sting. Copy of item 15807.
DELETE FROM `item_template` WHERE `entry` = 9100021;
DROP TEMPORARY TABLE IF EXISTS `tmp_worthy`;
CREATE TEMPORARY TABLE `tmp_worthy` SELECT * FROM `item_template` WHERE `entry` = 15807;
UPDATE `tmp_worthy` SET
`entry` = 9100021,
`name` = 'Crossbow of the Worthy',
`Quality` = 2,
`ItemLevel` = 10,
`RequiredLevel` = 4,
`AllowableClass` = 4,
`AllowableRace` = -1,
`bonding` = 1,
`BuyPrice` = 0,
`SellPrice` = 50,
`RandomProperty` = 0,
`RandomSuffix` = 0,
`ScalingStatDistribution` = 0,
`ScalingStatValue` = 0,
`dmg_min1` = 11,
`dmg_max1` = 20,
`delay` = 2700,
`description` = 'Increases the damage of your Serpent Sting by 15%.',
`stat_type1` = 3,
`stat_value1` = 2,
`stat_type2` = 7,
`stat_value2` = 1,
`stat_type3` = 0,
`stat_value3` = 0,
`stat_type4` = 0,
`stat_value4` = 0,
`stat_type5` = 0,
`stat_value5` = 0,
`stat_type6` = 0,
`stat_value6` = 0,
`stat_type7` = 0,
`stat_value7` = 0,
`stat_type8` = 0,
`stat_value8` = 0,
`stat_type9` = 0,
`stat_value9` = 0,
`stat_type10` = 0,
`stat_value10` = 0;
INSERT INTO `item_template` SELECT * FROM `tmp_worthy`;
DROP TEMPORARY TABLE `tmp_worthy`;

-- Priest: Crook of the Worthy (staff), Smite. Copy of item 4566.
DELETE FROM `item_template` WHERE `entry` = 9100015;
DROP TEMPORARY TABLE IF EXISTS `tmp_worthy`;
CREATE TEMPORARY TABLE `tmp_worthy` SELECT * FROM `item_template` WHERE `entry` = 4566;
UPDATE `tmp_worthy` SET
`entry` = 9100015,
`name` = 'Crook of the Worthy',
`Quality` = 2,
`ItemLevel` = 10,
`RequiredLevel` = 4,
`AllowableClass` = 16,
`AllowableRace` = -1,
`bonding` = 1,
`BuyPrice` = 0,
`SellPrice` = 50,
`RandomProperty` = 0,
`RandomSuffix` = 0,
`ScalingStatDistribution` = 0,
`ScalingStatValue` = 0,
`dmg_min1` = 14,
`dmg_max1` = 22,
`delay` = 2900,
`description` = 'Increases the damage of your Smite by 15%.',
`stat_type1` = 5,
`stat_value1` = 3,
`stat_type2` = 6,
`stat_value2` = 2,
`stat_type3` = 0,
`stat_value3` = 0,
`stat_type4` = 0,
`stat_value4` = 0,
`stat_type5` = 0,
`stat_value5` = 0,
`stat_type6` = 0,
`stat_value6` = 0,
`stat_type7` = 0,
`stat_value7` = 0,
`stat_type8` = 0,
`stat_value8` = 0,
`stat_type9` = 0,
`stat_value9` = 0,
`stat_type10` = 0,
`stat_value10` = 0;
INSERT INTO `item_template` SELECT * FROM `tmp_worthy`;
DROP TEMPORARY TABLE `tmp_worthy`;

-- Shaman: Totemstaff of the Worthy (staff), Lightning Bolt. Copy of item 4566.
DELETE FROM `item_template` WHERE `entry` = 9100022;
DROP TEMPORARY TABLE IF EXISTS `tmp_worthy`;
CREATE TEMPORARY TABLE `tmp_worthy` SELECT * FROM `item_template` WHERE `entry` = 4566;
UPDATE `tmp_worthy` SET
`entry` = 9100022,
`name` = 'Totemstaff of the Worthy',
`Quality` = 2,
`ItemLevel` = 10,
`RequiredLevel` = 4,
`AllowableClass` = 64,
`AllowableRace` = -1,
`bonding` = 1,
`BuyPrice` = 0,
`SellPrice` = 50,
`RandomProperty` = 0,
`RandomSuffix` = 0,
`ScalingStatDistribution` = 0,
`ScalingStatValue` = 0,
`dmg_min1` = 14,
`dmg_max1` = 22,
`delay` = 2900,
`description` = 'Increases the damage of your Lightning Bolt by 15%.',
`stat_type1` = 5,
`stat_value1` = 3,
`stat_type2` = 7,
`stat_value2` = 2,
`stat_type3` = 0,
`stat_value3` = 0,
`stat_type4` = 0,
`stat_value4` = 0,
`stat_type5` = 0,
`stat_value5` = 0,
`stat_type6` = 0,
`stat_value6` = 0,
`stat_type7` = 0,
`stat_value7` = 0,
`stat_type8` = 0,
`stat_value8` = 0,
`stat_type9` = 0,
`stat_value9` = 0,
`stat_type10` = 0,
`stat_value10` = 0;
INSERT INTO `item_template` SELECT * FROM `tmp_worthy`;
DROP TEMPORARY TABLE `tmp_worthy`;

-- Mage: Staff of the Worthy (staff), Fireball. Copy of item 4566.
DELETE FROM `item_template` WHERE `entry` = 9100017;
DROP TEMPORARY TABLE IF EXISTS `tmp_worthy`;
CREATE TEMPORARY TABLE `tmp_worthy` SELECT * FROM `item_template` WHERE `entry` = 4566;
UPDATE `tmp_worthy` SET
`entry` = 9100017,
`name` = 'Staff of the Worthy',
`Quality` = 2,
`ItemLevel` = 10,
`RequiredLevel` = 4,
`AllowableClass` = 128,
`AllowableRace` = -1,
`bonding` = 1,
`BuyPrice` = 0,
`SellPrice` = 50,
`RandomProperty` = 0,
`RandomSuffix` = 0,
`ScalingStatDistribution` = 0,
`ScalingStatValue` = 0,
`dmg_min1` = 14,
`dmg_max1` = 22,
`delay` = 2900,
`description` = 'Increases the damage of your Fireball by 15%.',
`stat_type1` = 5,
`stat_value1` = 3,
`stat_type2` = 7,
`stat_value2` = 2,
`stat_type3` = 0,
`stat_value3` = 0,
`stat_type4` = 0,
`stat_value4` = 0,
`stat_type5` = 0,
`stat_value5` = 0,
`stat_type6` = 0,
`stat_value6` = 0,
`stat_type7` = 0,
`stat_value7` = 0,
`stat_type8` = 0,
`stat_value8` = 0,
`stat_type9` = 0,
`stat_value9` = 0,
`stat_type10` = 0,
`stat_value10` = 0;
INSERT INTO `item_template` SELECT * FROM `tmp_worthy`;
DROP TEMPORARY TABLE `tmp_worthy`;

-- Warlock: Dreadstaff of the Worthy (staff), Shadow Bolt. Copy of item 4566.
DELETE FROM `item_template` WHERE `entry` = 9100018;
DROP TEMPORARY TABLE IF EXISTS `tmp_worthy`;
CREATE TEMPORARY TABLE `tmp_worthy` SELECT * FROM `item_template` WHERE `entry` = 4566;
UPDATE `tmp_worthy` SET
`entry` = 9100018,
`name` = 'Dreadstaff of the Worthy',
`Quality` = 2,
`ItemLevel` = 10,
`RequiredLevel` = 4,
`AllowableClass` = 256,
`AllowableRace` = -1,
`bonding` = 1,
`BuyPrice` = 0,
`SellPrice` = 50,
`RandomProperty` = 0,
`RandomSuffix` = 0,
`ScalingStatDistribution` = 0,
`ScalingStatValue` = 0,
`dmg_min1` = 14,
`dmg_max1` = 22,
`delay` = 2900,
`description` = 'Increases the damage of your Shadow Bolt by 15%.',
`stat_type1` = 5,
`stat_value1` = 2,
`stat_type2` = 7,
`stat_value2` = 3,
`stat_type3` = 0,
`stat_value3` = 0,
`stat_type4` = 0,
`stat_value4` = 0,
`stat_type5` = 0,
`stat_value5` = 0,
`stat_type6` = 0,
`stat_value6` = 0,
`stat_type7` = 0,
`stat_value7` = 0,
`stat_type8` = 0,
`stat_value8` = 0,
`stat_type9` = 0,
`stat_value9` = 0,
`stat_type10` = 0,
`stat_value10` = 0;
INSERT INTO `item_template` SELECT * FROM `tmp_worthy`;
DROP TEMPORARY TABLE `tmp_worthy`;

-- Druid: Oakstaff of the Worthy (staff), Wrath. Copy of item 4566.
DELETE FROM `item_template` WHERE `entry` = 9100019;
DROP TEMPORARY TABLE IF EXISTS `tmp_worthy`;
CREATE TEMPORARY TABLE `tmp_worthy` SELECT * FROM `item_template` WHERE `entry` = 4566;
UPDATE `tmp_worthy` SET
`entry` = 9100019,
`name` = 'Oakstaff of the Worthy',
`Quality` = 2,
`ItemLevel` = 10,
`RequiredLevel` = 4,
`AllowableClass` = 1024,
`AllowableRace` = -1,
`bonding` = 1,
`BuyPrice` = 0,
`SellPrice` = 50,
`RandomProperty` = 0,
`RandomSuffix` = 0,
`ScalingStatDistribution` = 0,
`ScalingStatValue` = 0,
`dmg_min1` = 14,
`dmg_max1` = 22,
`delay` = 2900,
`description` = 'Increases the damage of your Wrath by 15%.',
`stat_type1` = 5,
`stat_value1` = 3,
`stat_type2` = 6,
`stat_value2` = 2,
`stat_type3` = 0,
`stat_value3` = 0,
`stat_type4` = 0,
`stat_value4` = 0,
`stat_type5` = 0,
`stat_value5` = 0,
`stat_type6` = 0,
`stat_value6` = 0,
`stat_type7` = 0,
`stat_value7` = 0,
`stat_type8` = 0,
`stat_value8` = 0,
`stat_type9` = 0,
`stat_value9` = 0,
`stat_type10` = 0,
`stat_value10` = 0;
INSERT INTO `item_template` SELECT * FROM `tmp_worthy`;
DROP TEMPORARY TABLE `tmp_worthy`;
