-- Every new character starts with the tools their starting professions need (the professions themselves are
-- taught on first login by src/player_starting_professions.cpp), and the Trainer's Tome is removed.

-- Adventurer's Multitool: a copy of the Gnomish Army Knife (40772), which counts as a Mining Pick, Skinning
-- Knife, Blacksmith Hammer and Arclight Spanner. Copied whole so every tool property carries over.
DELETE FROM `item_template` WHERE `entry` = 9100002;
DROP TEMPORARY TABLE IF EXISTS `tmp_multitool`;
CREATE TEMPORARY TABLE `tmp_multitool` SELECT * FROM `item_template` WHERE `entry` = 40772;
UPDATE `tmp_multitool` SET `entry` = 9100002, `name` = 'Adventurer\'s Multitool', `bonding` = 1, `BuyPrice` = 0,
`SellPrice` = 0, `description` = 'Pick, knife, hammer and spanner in one.';
INSERT INTO `item_template` SELECT * FROM `tmp_multitool`;
DROP TEMPORARY TABLE `tmp_multitool`;

-- Starting bags for every race and class (race 0, class 0): the multitool, plus the tools the multitool
-- doesn't cover: Runed Copper Rod (Enchanting), Jeweler's Kit (Jewelcrafting), Virtuoso Inking Set (Inscription).
DELETE FROM `playercreateinfo_item` WHERE `race` = 0 AND `class` = 0
AND `itemid` IN (9100001, 9100002, 6218, 20815, 39505);
INSERT INTO `playercreateinfo_item` (`race`, `class`, `itemid`, `amount`) VALUES
(0, 0, 9100002, 1),
(0, 0, 6218, 1),
(0, 0, 20815, 1),
(0, 0, 39505, 1);

-- Remove the Trainer's Tome (item 9100001) and its trainers (9100101-9100131), added by files 03 and 04.
-- Tomes already in characters' bags are removed by the server the next time those characters log in.
DELETE FROM `item_template` WHERE `entry` = 9100001;
DELETE FROM `creature_default_trainer` WHERE `CreatureId` BETWEEN 9100101 AND 9100131;
DELETE FROM `creature_template_model` WHERE `CreatureID` BETWEEN 9100101 AND 9100131;
DELETE FROM `creature_template` WHERE `entry` BETWEEN 9100101 AND 9100131;
