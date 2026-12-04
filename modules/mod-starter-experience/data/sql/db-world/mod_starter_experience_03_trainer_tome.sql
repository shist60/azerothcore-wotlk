-- Trainer's Tome: a book in every new character's bags that opens any profession trainer, or the
-- player's class trainer, wherever they are. Training needs a real trainer NPC within talking range,
-- so the book (item_trainer_tome in src/) summons one of the invisible trainers below next to the
-- player, visible only to them, and opens its training window.
-- Each invisible trainer uses the most complete existing trainer list for its profession or class.
-- npcflag: 16 trainer + 64 profession trainer, or 16 trainer + 32 class trainer.
-- unit_flags: 256 IMMUNE_TO_PC + 512 IMMUNE_TO_NPC + 33554432 NOT_SELECTABLE. Faction 35: friendly to all.
DELETE FROM `creature_template` WHERE `entry` IN (9100101, 9100102, 9100103, 9100104, 9100105, 9100106, 9100107, 9100108, 9100109, 9100110, 9100111, 9100112, 9100113, 9100114, 9100121, 9100122, 9100123, 9100124, 9100125, 9100126, 9100127, 9100128, 9100129, 9100131);
INSERT INTO `creature_template` (`entry`, `name`, `subname`, `minlevel`, `maxlevel`, `exp`, `faction`, `npcflag`, `unit_class`, `unit_flags`, `type`, `BaseAttackTime`, `RangeAttackTime`) VALUES
(9100101, 'Trainer\'s Tome', 'Alchemy Trainer', 80, 80, 2, 35, 80, 1, 33555200, 7, 2000, 2000),
(9100102, 'Trainer\'s Tome', 'Blacksmithing Trainer', 80, 80, 2, 35, 80, 1, 33555200, 7, 2000, 2000),
(9100103, 'Trainer\'s Tome', 'Cooking Trainer', 80, 80, 2, 35, 80, 1, 33555200, 7, 2000, 2000),
(9100104, 'Trainer\'s Tome', 'Enchanting Trainer', 80, 80, 2, 35, 80, 1, 33555200, 7, 2000, 2000),
(9100105, 'Trainer\'s Tome', 'Engineering Trainer', 80, 80, 2, 35, 80, 1, 33555200, 7, 2000, 2000),
(9100106, 'Trainer\'s Tome', 'First Aid Trainer', 80, 80, 2, 35, 80, 1, 33555200, 7, 2000, 2000),
(9100107, 'Trainer\'s Tome', 'Fishing Trainer', 80, 80, 2, 35, 80, 1, 33555200, 7, 2000, 2000),
(9100108, 'Trainer\'s Tome', 'Herbalism Trainer', 80, 80, 2, 35, 80, 1, 33555200, 7, 2000, 2000),
(9100109, 'Trainer\'s Tome', 'Inscription Trainer', 80, 80, 2, 35, 80, 1, 33555200, 7, 2000, 2000),
(9100110, 'Trainer\'s Tome', 'Jewelcrafting Trainer', 80, 80, 2, 35, 80, 1, 33555200, 7, 2000, 2000),
(9100111, 'Trainer\'s Tome', 'Leatherworking Trainer', 80, 80, 2, 35, 80, 1, 33555200, 7, 2000, 2000),
(9100112, 'Trainer\'s Tome', 'Mining Trainer', 80, 80, 2, 35, 80, 1, 33555200, 7, 2000, 2000),
(9100113, 'Trainer\'s Tome', 'Skinning Trainer', 80, 80, 2, 35, 80, 1, 33555200, 7, 2000, 2000),
(9100114, 'Trainer\'s Tome', 'Tailoring Trainer', 80, 80, 2, 35, 80, 1, 33555200, 7, 2000, 2000),
(9100121, 'Trainer\'s Tome', 'Warrior Trainer', 80, 80, 2, 35, 48, 1, 33555200, 7, 2000, 2000),
(9100122, 'Trainer\'s Tome', 'Paladin Trainer', 80, 80, 2, 35, 48, 1, 33555200, 7, 2000, 2000),
(9100123, 'Trainer\'s Tome', 'Hunter Trainer', 80, 80, 2, 35, 48, 1, 33555200, 7, 2000, 2000),
(9100124, 'Trainer\'s Tome', 'Rogue Trainer', 80, 80, 2, 35, 48, 1, 33555200, 7, 2000, 2000),
(9100125, 'Trainer\'s Tome', 'Priest Trainer', 80, 80, 2, 35, 48, 1, 33555200, 7, 2000, 2000),
(9100126, 'Trainer\'s Tome', 'Death Knight Trainer', 80, 80, 2, 35, 48, 1, 33555200, 7, 2000, 2000),
(9100127, 'Trainer\'s Tome', 'Shaman Trainer', 80, 80, 2, 35, 48, 1, 33555200, 7, 2000, 2000),
(9100128, 'Trainer\'s Tome', 'Mage Trainer', 80, 80, 2, 35, 48, 1, 33555200, 7, 2000, 2000),
(9100129, 'Trainer\'s Tome', 'Warlock Trainer', 80, 80, 2, 35, 48, 1, 33555200, 7, 2000, 2000),
(9100131, 'Trainer\'s Tome', 'Druid Trainer', 80, 80, 2, 35, 48, 1, 33555200, 7, 2000, 2000);

-- Display 11686 is the invisible model used by triggers and stalkers.
DELETE FROM `creature_template_model` WHERE `CreatureID` IN (9100101, 9100102, 9100103, 9100104, 9100105, 9100106, 9100107, 9100108, 9100109, 9100110, 9100111, 9100112, 9100113, 9100114, 9100121, 9100122, 9100123, 9100124, 9100125, 9100126, 9100127, 9100128, 9100129, 9100131);
INSERT INTO `creature_template_model` (`CreatureID`, `Idx`, `CreatureDisplayID`, `DisplayScale`, `Probability`) VALUES
(9100101, 0, 11686, 1, 1),
(9100102, 0, 11686, 1, 1),
(9100103, 0, 11686, 1, 1),
(9100104, 0, 11686, 1, 1),
(9100105, 0, 11686, 1, 1),
(9100106, 0, 11686, 1, 1),
(9100107, 0, 11686, 1, 1),
(9100108, 0, 11686, 1, 1),
(9100109, 0, 11686, 1, 1),
(9100110, 0, 11686, 1, 1),
(9100111, 0, 11686, 1, 1),
(9100112, 0, 11686, 1, 1),
(9100113, 0, 11686, 1, 1),
(9100114, 0, 11686, 1, 1),
(9100121, 0, 11686, 1, 1),
(9100122, 0, 11686, 1, 1),
(9100123, 0, 11686, 1, 1),
(9100124, 0, 11686, 1, 1),
(9100125, 0, 11686, 1, 1),
(9100126, 0, 11686, 1, 1),
(9100127, 0, 11686, 1, 1),
(9100128, 0, 11686, 1, 1),
(9100129, 0, 11686, 1, 1),
(9100131, 0, 11686, 1, 1);

DELETE FROM `creature_default_trainer` WHERE `CreatureId` IN (9100101, 9100102, 9100103, 9100104, 9100105, 9100106, 9100107, 9100108, 9100109, 9100110, 9100111, 9100112, 9100113, 9100114, 9100121, 9100122, 9100123, 9100124, 9100125, 9100126, 9100127, 9100128, 9100129, 9100131);
INSERT INTO `creature_default_trainer` (`CreatureId`, `TrainerId`) VALUES
(9100101, 65),
(9100102, 59),
(9100103, 75),
(9100104, 94),
(9100105, 89),
(9100106, 81),
(9100107, 97),
(9100108, 71),
(9100109, 119),
(9100110, 111),
(9100111, 63),
(9100112, 78),
(9100113, 102),
(9100114, 72),
(9100121, 1),
(9100122, 3),
(9100123, 7),
(9100124, 9),
(9100125, 11),
(9100126, 13),
(9100127, 14),
(9100128, 16),
(9100129, 31),
(9100131, 33);

-- The tome. Spell 483 only makes the item usable in the client; the script handles the click and the
-- spell is never cast. Bind on pickup, one per character, no vendor value.
DELETE FROM `item_template` WHERE `entry` = 9100001;
INSERT INTO `item_template` (`entry`, `class`, `subclass`, `name`, `displayid`, `Quality`, `ItemLevel`, `maxcount`, `stackable`, `spellid_1`, `spelltrigger_1`, `spellcooldown_1`, `bonding`, `description`, `ScriptName`) VALUES
(9100001, 15, 0, 'Trainer\'s Tome', 1103, 1, 1, 1, 1, 483, 0, -1, 1, 'Every trainer you need, bound in one book.', 'item_trainer_tome');

-- Race 0 and class 0 give the tome to every new character.
DELETE FROM `playercreateinfo_item` WHERE `race` = 0 AND `class` = 0 AND `itemid` = 9100001;
INSERT INTO `playercreateinfo_item` (`race`, `class`, `itemid`, `amount`) VALUES
(0, 0, 9100001, 1);
