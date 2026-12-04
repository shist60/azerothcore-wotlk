-- Attunements reworked: instead of ability procs, an attunement is a lasting bonus that keeps the same strength at
-- every level (src/attunements.cpp). Replaces the attunement tables from files 13, 16 and 17.
-- Type: 1 haste (melee, ranged and spell; Value = %), 2 critical strike chance (melee, ranged and spell; Value = %),
-- 3 regeneration (Value = % of max health and mana restored every 5 seconds).
-- ClassMask 0 = every class. UnlockQuest 0 = available to anyone with an open slot; otherwise that quest must be
-- rewarded (or the attunement unlocked per character in mod_attunement_discovered). IDs must be 1-996.
DROP TABLE IF EXISTS `mod_attunement`;
CREATE TABLE `mod_attunement` (
  `ID` int unsigned NOT NULL,
  `Name` varchar(64) NOT NULL,
  `Description` varchar(255) NOT NULL,
  `Type` tinyint unsigned NOT NULL,
  `Value` float NOT NULL DEFAULT '0',
  `ClassMask` int unsigned NOT NULL DEFAULT '0',
  `UnlockQuest` int unsigned NOT NULL DEFAULT '0',
  `SortOrder` int unsigned NOT NULL DEFAULT '0',
  PRIMARY KEY (`ID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO `mod_attunement` (`ID`, `Name`, `Description`, `Type`, `Value`, `ClassMask`, `UnlockQuest`, `SortOrder`) VALUES
(1, 'Swiftness', '5% haste: faster attacks and spell casting.', 1, 5, 0, 0, 1),
(2, 'Precision', '5% critical strike chance with attacks and spells.', 2, 5, 0, 0, 2),
(3, 'Renewal', 'Restores 2% of your maximum health and mana every 5 seconds.', 3, 2, 0, 0, 3);

-- Slots: a slot opens once any quest listed for it is rewarded. Slot 1 opens with Prove Your Worth (any class).
-- Slots 2 and 3 (the level 20 quest and a later one) are added here when those quests exist.
DROP TABLE IF EXISTS `mod_attunement_slot_quest`;
CREATE TABLE `mod_attunement_slot_quest` (
  `Slot` tinyint unsigned NOT NULL,
  `QuestID` int unsigned NOT NULL,
  PRIMARY KEY (`Slot`, `QuestID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO `mod_attunement_slot_quest` (`Slot`, `QuestID`) VALUES
(1, 9100401), (1, 9100402), (1, 9100403), (1, 9100404), (1, 9100405), (1, 9100406), (1, 9100407), (1, 9100408),
(1, 9100409);
