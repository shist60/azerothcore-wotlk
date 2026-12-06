-- Tome of Attunement (item 9100004): opens the attunement menu anywhere, out of combat (src/attunements.cpp,
-- item_attunement_tome). A reward from every Prove Your Worth quest, alongside the weapon. Characters who already
-- finished Prove Your Worth can ask any Attunement Keeper for one ("I need a Tome of Attunement."), which also
-- replaces a lost tome. The client needs the item and its spell in patch-y.MPQ / patch-enUS-y.MPQ.

-- 1. The tome's "Use:" spell (91014). The C++ opens the menu instead of casting it; it's there so the item can be
-- used, and its description is the tooltip's "Use:" line.
DELETE FROM `spell_dbc` WHERE `ID` = 91014;
INSERT INTO `spell_dbc` VALUES
(91014, 0, 0, 0, 2147483648, 0, 0, 1048576, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 21, 0, 0, 0, 0, 0, 1, 0.0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 6, 0, 0, 0, 0, 0, 0.0, 0.0, 0.0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0.0, 0.0, 0.0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0.0, 0.0, 0.0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1784, 0, 0, 'Attunement', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16712190, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16712190, 'Open your attunements, to change them anywhere out of combat.', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16712190, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 16712190, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1.0, 1.0, 1.0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0.0, 0.0, 0.0, 0, 0);

-- 2. The item: a copy of the Book of Romantic Poems (22298, a book with an on-use spell), soulbound and unique.
DELETE FROM `item_template` WHERE `entry` = 9100004;
DROP TEMPORARY TABLE IF EXISTS `tmp_tome`;
CREATE TEMPORARY TABLE `tmp_tome` SELECT * FROM `item_template` WHERE `entry` = 22298;
UPDATE `tmp_tome` SET `entry` = 9100004, `name` = 'Tome of Attunement', `Quality` = 2, `bonding` = 1, `BuyPrice` = 0,
`SellPrice` = 0, `maxcount` = 1, `stackable` = 1, `RequiredLevel` = 0,
`description` = 'Your attunements, written in your own hand.', `spellid_1` = 91014, `spelltrigger_1` = 0,
`spellcharges_1` = 0, `spellcooldown_1` = -1, `spellcategory_1` = 0, `spellcategorycooldown_1` = -1,
`ScriptName` = 'item_attunement_tome';
INSERT INTO `item_template` SELECT * FROM `tmp_tome`;
DROP TEMPORARY TABLE `tmp_tome`;

-- 3. Prove Your Worth (9100401-9100409) also rewards the tome.
UPDATE `quest_template` SET `RewardItem4` = 9100004, `RewardAmount4` = 1 WHERE `ID` BETWEEN 9100401 AND 9100409;

-- 4. With the tome, the keepers beside the capital innkeepers (spawns 9100601-9100608) aren't needed. Still in place:
-- the keepers in the first towns (9100609-9100616, where "The Attunement Keeper" ends) and outside the auction
-- houses (9100617-9100624, which give Elemental Attunement).
DELETE FROM `creature` WHERE `guid` BETWEEN 9100601 AND 9100608 AND `id` = 9100320;
-- Their hand-in markers for Elemental Attunement (file 28, markers 23-30).
DELETE FROM `quest_poi` WHERE `QuestID` = 9100431 AND `id` BETWEEN 23 AND 30;
DELETE FROM `quest_poi_points` WHERE `QuestID` = 9100431 AND `Idx1` BETWEEN 23 AND 30;
