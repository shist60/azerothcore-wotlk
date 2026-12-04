-- Attunements (src/attunements.cpp): effects a character unlocks and picks at an Attunement Keeper in the capital
-- cities. Each one watches an ability (TriggerSpell, its first rank) and, when that ability deals damage, has Chance %
-- to cast CastSpell. Target: 0 the enemy hit, 1 yourself, 2 another enemy within 20 yards. Cooldown: minimum time in
-- milliseconds between procs. UnlockQuest: rewarding this quest unlocks it (0 = found another way, through
-- mod_attunement_discovered in the characters database). IDs must stay below 997.
-- Adding an attunement is a new row here; restart the worldserver to load it.
CREATE TABLE IF NOT EXISTS `mod_attunement` (
  `ID` int unsigned NOT NULL,
  `Name` varchar(64) NOT NULL,
  `Description` varchar(255) NOT NULL,
  `ClassMask` int unsigned NOT NULL DEFAULT '0',
  `TriggerSpell` int unsigned NOT NULL,
  `Chance` float NOT NULL DEFAULT '0',
  `CastSpell` int unsigned NOT NULL,
  `Target` tinyint unsigned NOT NULL DEFAULT '0',
  `Cooldown` int unsigned NOT NULL DEFAULT '0',
  `UnlockQuest` int unsigned NOT NULL DEFAULT '0',
  `SortOrder` int unsigned NOT NULL DEFAULT '0',
  PRIMARY KEY (`ID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Each quest here, once rewarded, opens another attunement slot (a character starts with 1, up to 3). Empty for now:
-- the level 20 quest and a later one go here.
CREATE TABLE IF NOT EXISTS `mod_attunement_slot_quest` (
  `QuestID` int unsigned NOT NULL,
  PRIMARY KEY (`QuestID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Starter attunements: 3-4 per class, unlocked by that class's Prove Your Worth quest. Proc spells are low-rank
-- versions suited to level 4-10. Spells that don't exist are skipped at startup with an error in the log.
DELETE FROM `mod_attunement` WHERE `ID` IN (1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30);
INSERT INTO `mod_attunement` (`ID`, `Name`, `Description`, `ClassMask`, `TriggerSpell`, `Chance`, `CastSpell`, `Target`, `Cooldown`, `UnlockQuest`, `SortOrder`) VALUES
(1, 'Rending Strike', '20% chance on Heroic Strike to make your target bleed (Rend).', 1, 78, 20, 772, 0, 0, 9100401, 1),
(2, 'Searing Strike', '15% chance on Heroic Strike to hurl a Fireball at your target.', 1, 78, 15, 133, 0, 3000, 9100401, 2),
(3, 'Thunderous Blow', '10% chance on Heroic Strike to Thunder Clap nearby enemies.', 1, 78, 10, 6343, 1, 6000, 9100401, 3),
(4, 'Light\'s Mending', '15% chance on Seal of Righteousness to heal you with Holy Light.', 2, 25742, 15, 635, 1, 5000, 9100402, 4),
(5, 'Might of the Worthy', '10% chance on Seal of Righteousness to grant you Blessing of Might.', 2, 25742, 10, 19740, 1, 10000, 9100402, 5),
(6, 'Righteous Stun', '5% chance on Seal of Righteousness to stun your target (Hammer of Justice).', 2, 25742, 5, 853, 0, 20000, 9100402, 6),
(7, 'Crippling Venom', '20% chance on each Serpent Sting tick to slow your target.', 4, 1978, 20, 3409, 0, 10000, 9100403, 7),
(8, 'Venom Burst', '15% chance on each Serpent Sting tick to fire an Arcane Shot.', 4, 1978, 15, 3044, 0, 4000, 9100403, 8),
(9, 'Marked Prey', '10% chance on each Serpent Sting tick to place Hunter\'s Mark on your target.', 4, 1978, 10, 1130, 0, 15000, 9100403, 9),
(10, 'Ruthless Strike', '20% chance on Sinister Strike to award an extra combo point.', 8, 1752, 20, 14157, 0, 0, 9100404, 10),
(11, 'Crippling Edge', '15% chance on Sinister Strike to slow your target (Crippling Poison).', 8, 1752, 15, 3409, 0, 10000, 9100404, 11),
(12, 'Fleet Feet', '5% chance on Sinister Strike to Sprint.', 8, 1752, 5, 2983, 1, 30000, 9100404, 12),
(13, 'Holy Ward', '15% chance on Smite to shield you (Power Word: Shield).', 16, 585, 15, 17, 1, 15000, 9100405, 13),
(14, 'Shadowed Light', '20% chance on Smite to afflict your target with Shadow Word: Pain.', 16, 585, 20, 589, 0, 0, 9100405, 14),
(15, 'Renewing Light', '20% chance on Smite to Renew you.', 16, 585, 20, 139, 1, 6000, 9100405, 15),
(16, 'Forked Lightning', '15% chance on Lightning Bolt to strike a second nearby enemy.', 64, 403, 15, 403, 2, 5000, 9100406, 16),
(17, 'Earthen Jolt', '15% chance on Lightning Bolt to Earth Shock your target.', 64, 403, 15, 8042, 0, 5000, 9100406, 17),
(18, 'Static Shield', '20% chance on Lightning Bolt to surround you with Lightning Shield.', 64, 403, 20, 324, 1, 10000, 9100406, 18),
(19, 'Tidal Mending', '15% chance on Lightning Bolt to heal you with Healing Wave.', 64, 403, 15, 331, 1, 6000, 9100406, 19),
(20, 'Searing Burst', '20% chance on Fireball to Fire Blast your target.', 128, 133, 20, 2136, 0, 4000, 9100407, 20),
(21, 'Quickened Mind', '10% chance on Fireball to make your next spell instant (Presence of Mind).', 128, 133, 10, 12043, 1, 20000, 9100407, 21),
(22, 'Frost Ward', '10% chance on Fireball to freeze nearby enemies in place (Frost Nova).', 128, 133, 10, 122, 1, 15000, 9100407, 22),
(23, 'Spreading Corruption', '20% chance on Shadow Bolt to Corrupt your target.', 256, 686, 20, 172, 0, 0, 9100408, 23),
(24, 'Lingering Agony', '20% chance on Shadow Bolt to place Curse of Agony on your target.', 256, 686, 20, 980, 0, 0, 9100408, 24),
(25, 'Searing Shadows', '15% chance on Shadow Bolt to Immolate your target.', 256, 686, 15, 348, 0, 0, 9100408, 25),
(26, 'Shadow Trance', '10% chance on Shadow Bolt to make your next Shadow Bolt instant.', 256, 686, 10, 17941, 1, 10000, 9100408, 26),
(27, 'Grasping Vines', '15% chance on Wrath to root your target (Entangling Roots).', 1024, 5176, 15, 339, 0, 10000, 9100409, 27),
(28, 'Moonlash', '25% chance on Wrath to scorch your target with Moonfire.', 1024, 5176, 25, 8921, 0, 0, 9100409, 28),
(29, 'Nature\'s Gift', '20% chance on Wrath to make your next Nature spell instant.', 1024, 5176, 20, 69369, 1, 6000, 9100409, 29),
(30, 'Treant Ally', '5% chance on Wrath to summon treants to fight beside you (Force of Nature).', 1024, 5176, 5, 33831, 1, 60000, 9100409, 30);

-- Attunement Keeper: one creature (a copy of Kirin Tor Mage 20422 for its look), friendly to everyone, beside the
-- innkeeper in each capital. Spawn guids 9100601-9100608.
DELETE FROM `creature_template` WHERE `entry` = 9100320;
DROP TEMPORARY TABLE IF EXISTS `tmp_keeper`;
CREATE TEMPORARY TABLE `tmp_keeper` SELECT * FROM `creature_template` WHERE `entry` = 20422;
UPDATE `tmp_keeper` SET `entry` = 9100320, `difficulty_entry_1` = 0, `difficulty_entry_2` = 0, `difficulty_entry_3` = 0,
`KillCredit1` = 0, `KillCredit2` = 0, `name` = 'Attunement Keeper', `subname` = 'Attunements', `gossip_menu_id` = 0,
`npcflag` = 1, `faction` = 35, `minlevel` = 80, `maxlevel` = 80, `lootid` = 0, `pickpocketloot` = 0, `skinloot` = 0,
`AIName` = '', `ScriptName` = 'npc_attunement_keeper';
INSERT INTO `creature_template` SELECT * FROM `tmp_keeper`;
DROP TEMPORARY TABLE `tmp_keeper`;
DELETE FROM `creature_template_model` WHERE `CreatureID` = 9100320;
INSERT INTO `creature_template_model` (`CreatureID`, `Idx`, `CreatureDisplayID`, `DisplayScale`, `Probability`)
SELECT 9100320, `Idx`, `CreatureDisplayID`, `DisplayScale`, `Probability` FROM `creature_template_model` WHERE `CreatureID` = 20422;
DELETE FROM `creature_equip_template` WHERE `CreatureID` = 9100320;
INSERT INTO `creature_equip_template` (`CreatureID`, `ID`, `ItemID1`, `ItemID2`, `ItemID3`)
SELECT 9100320, `ID`, `ItemID1`, `ItemID2`, `ItemID3` FROM `creature_equip_template` WHERE `CreatureID` = 20422;
DELETE FROM `creature` WHERE `guid` BETWEEN 9100601 AND 9100608 AND `id` = 9100320;
INSERT INTO `creature` (`guid`, `id`, `map`, `spawnMask`, `phaseMask`, `equipment_id`, `position_x`, `position_y`, `position_z`, `orientation`, `spawntimesecs`, `wander_distance`, `MovementType`) VALUES
(9100601, 9100320, 0, 1, 1, 0, -8868.354, 669.409, 97.986, 5.201, 300, 0, 0), -- Stormwind, beside Innkeeper Allison
(9100602, 9100320, 0, 1, 1, 0, -4842.592, -860.942, 501.997, 4.869, 300, 0, 0), -- Ironforge, beside Innkeeper Firebrew
(9100603, 9100320, 1, 1, 1, 0, 10127.79, 2229.09, 1328.81, 2.217, 300, 0, 0), -- Darnassus, beside Innkeeper Saelienne
(9100604, 9100320, 530, 1, 1, 0, -3749.88, -11693.615, -105.769, 3.146, 300, 0, 0), -- The Exodar, beside Caregiver Breel
(9100605, 9100320, 1, 1, 1, 0, 1631.681, -4435.741, 15.76, 2.758, 300, 0, 0), -- Orgrimmar, beside Innkeeper Gryshka
(9100606, 9100320, 0, 1, 1, 0, 1632.784, 226.745, -43.02, 2.845, 300, 0, 0), -- Undercity, beside Innkeeper Norman
(9100607, 9100320, 1, 1, 1, 0, -1295.987, 38.22, 129.292, 0.559, 300, 0, 0), -- Thunder Bluff, beside Innkeeper Pala
(9100608, 9100320, 530, 1, 1, 0, 9680.877, -7366.448, 12.014, 4.486, 300, 0, 0); -- Silvermoon City, beside Innkeeper Velandra

-- The Prove Your Worth items no longer carry a damage bonus (attunements replace it), so their description changes, and
-- the quest's reward text points players to the Attunement Keepers.
UPDATE `item_template` SET `description` = 'Proof that you were found worthy.'
WHERE `entry` IN (9100011, 9100012, 9100013, 9100014, 9100015, 9100016, 9100017, 9100018, 9100019, 9100020, 9100021, 9100022);
UPDATE `quest_offer_reward` SET `RewardText` = 'So it\'s done. You\'ve proven yourself, $n. Take this, and wield it well.$B$BYou\'ve also earned the right to be attuned. Speak to an Attunement Keeper in any capital city, beside the innkeeper, and choose the power that suits you.'
WHERE `ID` BETWEEN 9100401 AND 9100409;
