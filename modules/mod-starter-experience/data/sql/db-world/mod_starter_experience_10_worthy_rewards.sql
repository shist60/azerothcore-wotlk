-- Prove Your Worth rewards: one item per class (Death Knights excluded: they start at 55 elsewhere). Each makes
-- the class's main starting attack deal 15% more damage; the bonus itself is in src/item_worthy_rewards.cpp and the
-- item's description tells the player. Shields and off-hand items are used instead of weapons where a weapon would
-- need a weapon skill not every race of that class starts with. Each item is a copy of an existing low-level item
-- (for its model and type) with new stats. Required level 4, bind on pickup, usable only by its class.
-- AllowableClass masks: Warrior 1, Paladin 2, Hunter 4, Rogue 8, Priest 16, Shaman 64, Mage 128, Warlock 256,
-- Druid 1024. Stat types: 3 Agility, 4 Strength, 5 Intellect, 6 Spirit, 7 Stamina.

-- Warrior: Bulwark of the Worthy, Heroic Strike (copy of item 7108)
DELETE FROM `item_template` WHERE `entry` = 9100011;
DROP TEMPORARY TABLE IF EXISTS `tmp_worthy`;
CREATE TEMPORARY TABLE `tmp_worthy` SELECT * FROM `item_template` WHERE `entry` = 7108;
UPDATE `tmp_worthy` SET
`entry` = 9100011,
`name` = 'Bulwark of the Worthy',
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
`armor` = 207,
`block` = 4,
`description` = 'Increases the damage of your Heroic Strike by 15%.',
`stat_type1` = 4, `stat_value1` = 2,
`stat_type2` = 7, `stat_value2` = 1,
`stat_type3` = 0, `stat_value3` = 0,
`stat_type4` = 0, `stat_value4` = 0,
`stat_type5` = 0, `stat_value5` = 0,
`stat_type6` = 0, `stat_value6` = 0,
`stat_type7` = 0, `stat_value7` = 0,
`stat_type8` = 0, `stat_value8` = 0,
`stat_type9` = 0, `stat_value9` = 0,
`stat_type10` = 0, `stat_value10` = 0;
INSERT INTO `item_template` SELECT * FROM `tmp_worthy`;
DROP TEMPORARY TABLE `tmp_worthy`;

-- Paladin: Aegis of the Worthy, Seal of Righteousness (copy of item 9764)
DELETE FROM `item_template` WHERE `entry` = 9100012;
DROP TEMPORARY TABLE IF EXISTS `tmp_worthy`;
CREATE TEMPORARY TABLE `tmp_worthy` SELECT * FROM `item_template` WHERE `entry` = 9764;
UPDATE `tmp_worthy` SET
`entry` = 9100012,
`name` = 'Aegis of the Worthy',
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
`armor` = 207,
`block` = 4,
`description` = 'Increases the damage of your Seal of Righteousness by 15%.',
`stat_type1` = 4, `stat_value1` = 1,
`stat_type2` = 5, `stat_value2` = 1,
`stat_type3` = 7, `stat_value3` = 1,
`stat_type4` = 0, `stat_value4` = 0,
`stat_type5` = 0, `stat_value5` = 0,
`stat_type6` = 0, `stat_value6` = 0,
`stat_type7` = 0, `stat_value7` = 0,
`stat_type8` = 0, `stat_value8` = 0,
`stat_type9` = 0, `stat_value9` = 0,
`stat_type10` = 0, `stat_value10` = 0;
INSERT INTO `item_template` SELECT * FROM `tmp_worthy`;
DROP TEMPORARY TABLE `tmp_worthy`;

-- Hunter: Grips of the Worthy, Serpent Sting (copy of item 2976)
DELETE FROM `item_template` WHERE `entry` = 9100013;
DROP TEMPORARY TABLE IF EXISTS `tmp_worthy`;
CREATE TEMPORARY TABLE `tmp_worthy` SELECT * FROM `item_template` WHERE `entry` = 2976;
UPDATE `tmp_worthy` SET
`entry` = 9100013,
`name` = 'Grips of the Worthy',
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
`armor` = 35,
`block` = 0,
`description` = 'Increases the damage of your Serpent Sting by 15%.',
`stat_type1` = 3, `stat_value1` = 2,
`stat_type2` = 7, `stat_value2` = 1,
`stat_type3` = 0, `stat_value3` = 0,
`stat_type4` = 0, `stat_value4` = 0,
`stat_type5` = 0, `stat_value5` = 0,
`stat_type6` = 0, `stat_value6` = 0,
`stat_type7` = 0, `stat_value7` = 0,
`stat_type8` = 0, `stat_value8` = 0,
`stat_type9` = 0, `stat_value9` = 0,
`stat_type10` = 0, `stat_value10` = 0;
INSERT INTO `item_template` SELECT * FROM `tmp_worthy`;
DROP TEMPORARY TABLE `tmp_worthy`;

-- Rogue: Fang of the Worthy, Sinister Strike (copy of item 1917)
DELETE FROM `item_template` WHERE `entry` = 9100014;
DROP TEMPORARY TABLE IF EXISTS `tmp_worthy`;
CREATE TEMPORARY TABLE `tmp_worthy` SELECT * FROM `item_template` WHERE `entry` = 1917;
UPDATE `tmp_worthy` SET
`entry` = 9100014,
`name` = 'Fang of the Worthy',
`Quality` = 2,
`ItemLevel` = 10,
`RequiredLevel` = 4,
`AllowableClass` = 8,
`AllowableRace` = -1,
`bonding` = 1,
`BuyPrice` = 0,
`SellPrice` = 50,
`RandomProperty` = 0,
`RandomSuffix` = 0,
`ScalingStatDistribution` = 0,
`ScalingStatValue` = 0,
`armor` = 0,
`block` = 0,
`description` = 'Increases the damage of your Sinister Strike by 15%.',
`stat_type1` = 3, `stat_value1` = 1,
`stat_type2` = 7, `stat_value2` = 1,
`stat_type3` = 0, `stat_value3` = 0,
`stat_type4` = 0, `stat_value4` = 0,
`stat_type5` = 0, `stat_value5` = 0,
`stat_type6` = 0, `stat_value6` = 0,
`stat_type7` = 0, `stat_value7` = 0,
`stat_type8` = 0, `stat_value8` = 0,
`stat_type9` = 0, `stat_value9` = 0,
`stat_type10` = 0, `stat_value10` = 0,
`dmg_min1` = 5,
`dmg_max1` = 10,
`delay` = 1600;
INSERT INTO `item_template` SELECT * FROM `tmp_worthy`;
DROP TEMPORARY TABLE `tmp_worthy`;

-- Priest: Chalice of the Worthy, Smite (copy of item 15932)
DELETE FROM `item_template` WHERE `entry` = 9100015;
DROP TEMPORARY TABLE IF EXISTS `tmp_worthy`;
CREATE TEMPORARY TABLE `tmp_worthy` SELECT * FROM `item_template` WHERE `entry` = 15932;
UPDATE `tmp_worthy` SET
`entry` = 9100015,
`name` = 'Chalice of the Worthy',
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
`armor` = 0,
`block` = 0,
`description` = 'Increases the damage of your Smite by 15%.',
`stat_type1` = 5, `stat_value1` = 2,
`stat_type2` = 6, `stat_value2` = 1,
`stat_type3` = 0, `stat_value3` = 0,
`stat_type4` = 0, `stat_value4` = 0,
`stat_type5` = 0, `stat_value5` = 0,
`stat_type6` = 0, `stat_value6` = 0,
`stat_type7` = 0, `stat_value7` = 0,
`stat_type8` = 0, `stat_value8` = 0,
`stat_type9` = 0, `stat_value9` = 0,
`stat_type10` = 0, `stat_value10` = 0;
INSERT INTO `item_template` SELECT * FROM `tmp_worthy`;
DROP TEMPORARY TABLE `tmp_worthy`;

-- Shaman: Ward of the Worthy, Lightning Bolt (copy of item 9753)
DELETE FROM `item_template` WHERE `entry` = 9100016;
DROP TEMPORARY TABLE IF EXISTS `tmp_worthy`;
CREATE TEMPORARY TABLE `tmp_worthy` SELECT * FROM `item_template` WHERE `entry` = 9753;
UPDATE `tmp_worthy` SET
`entry` = 9100016,
`name` = 'Ward of the Worthy',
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
`armor` = 207,
`block` = 4,
`description` = 'Increases the damage of your Lightning Bolt by 15%.',
`stat_type1` = 5, `stat_value1` = 2,
`stat_type2` = 7, `stat_value2` = 1,
`stat_type3` = 0, `stat_value3` = 0,
`stat_type4` = 0, `stat_value4` = 0,
`stat_type5` = 0, `stat_value5` = 0,
`stat_type6` = 0, `stat_value6` = 0,
`stat_type7` = 0, `stat_value7` = 0,
`stat_type8` = 0, `stat_value8` = 0,
`stat_type9` = 0, `stat_value9` = 0,
`stat_type10` = 0, `stat_value10` = 0;
INSERT INTO `item_template` SELECT * FROM `tmp_worthy`;
DROP TEMPORARY TABLE `tmp_worthy`;

-- Mage: Orb of the Worthy, Fireball (copy of item 15969)
DELETE FROM `item_template` WHERE `entry` = 9100017;
DROP TEMPORARY TABLE IF EXISTS `tmp_worthy`;
CREATE TEMPORARY TABLE `tmp_worthy` SELECT * FROM `item_template` WHERE `entry` = 15969;
UPDATE `tmp_worthy` SET
`entry` = 9100017,
`name` = 'Orb of the Worthy',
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
`armor` = 0,
`block` = 0,
`description` = 'Increases the damage of your Fireball by 15%.',
`stat_type1` = 5, `stat_value1` = 2,
`stat_type2` = 7, `stat_value2` = 1,
`stat_type3` = 0, `stat_value3` = 0,
`stat_type4` = 0, `stat_value4` = 0,
`stat_type5` = 0, `stat_value5` = 0,
`stat_type6` = 0, `stat_value6` = 0,
`stat_type7` = 0, `stat_value7` = 0,
`stat_type8` = 0, `stat_value8` = 0,
`stat_type9` = 0, `stat_value9` = 0,
`stat_type10` = 0, `stat_value10` = 0;
INSERT INTO `item_template` SELECT * FROM `tmp_worthy`;
DROP TEMPORARY TABLE `tmp_worthy`;

-- Warlock: Rod of the Worthy, Shadow Bolt (copy of item 15925)
DELETE FROM `item_template` WHERE `entry` = 9100018;
DROP TEMPORARY TABLE IF EXISTS `tmp_worthy`;
CREATE TEMPORARY TABLE `tmp_worthy` SELECT * FROM `item_template` WHERE `entry` = 15925;
UPDATE `tmp_worthy` SET
`entry` = 9100018,
`name` = 'Rod of the Worthy',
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
`armor` = 0,
`block` = 0,
`description` = 'Increases the damage of your Shadow Bolt by 15%.',
`stat_type1` = 5, `stat_value1` = 1,
`stat_type2` = 7, `stat_value2` = 2,
`stat_type3` = 0, `stat_value3` = 0,
`stat_type4` = 0, `stat_value4` = 0,
`stat_type5` = 0, `stat_value5` = 0,
`stat_type6` = 0, `stat_value6` = 0,
`stat_type7` = 0, `stat_value7` = 0,
`stat_type8` = 0, `stat_value8` = 0,
`stat_type9` = 0, `stat_value9` = 0,
`stat_type10` = 0, `stat_value10` = 0;
INSERT INTO `item_template` SELECT * FROM `tmp_worthy`;
DROP TEMPORARY TABLE `tmp_worthy`;

-- Druid: Branch of the Worthy, Wrath (copy of item 15933)
DELETE FROM `item_template` WHERE `entry` = 9100019;
DROP TEMPORARY TABLE IF EXISTS `tmp_worthy`;
CREATE TEMPORARY TABLE `tmp_worthy` SELECT * FROM `item_template` WHERE `entry` = 15933;
UPDATE `tmp_worthy` SET
`entry` = 9100019,
`name` = 'Branch of the Worthy',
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
`armor` = 0,
`block` = 0,
`description` = 'Increases the damage of your Wrath by 15%.',
`stat_type1` = 5, `stat_value1` = 2,
`stat_type2` = 6, `stat_value2` = 1,
`stat_type3` = 0, `stat_value3` = 0,
`stat_type4` = 0, `stat_value4` = 0,
`stat_type5` = 0, `stat_value5` = 0,
`stat_type6` = 0, `stat_value6` = 0,
`stat_type7` = 0, `stat_value7` = 0,
`stat_type8` = 0, `stat_value8` = 0,
`stat_type9` = 0, `stat_value9` = 0,
`stat_type10` = 0, `stat_value10` = 0;
INSERT INTO `item_template` SELECT * FROM `tmp_worthy`;
DROP TEMPORARY TABLE `tmp_worthy`;
