-- Prove Your Worth: in each starting zone a Trial Warden stands beside the first quest giver and sends players
-- (level 3+) to kill a tough named mob for its head. Turning the head in gives the class reward from files 10-11.
-- One quest per class (9100401-9100409, Death Knights excluded), each offered by all eight wardens, so every player
-- only sees their own class's version. All eight tough mobs drop the same Head of a Worthy Foe (item 9100003).
-- Tough mobs (9100301-9100308) are level 5 elite copies of a local enemy: 2.5x health, 1.5x damage, 30% bigger,
-- placed next to the base enemy's spawn closest to the zone's first quest giver. Wardens (9100311-9100318) are
-- copies of a local guard. Creatures are copied whole so model, faction and type carry over.
-- Creature spawn guids 9100501-9100516.

-- Northshire Valley: Mulvane the Bruiser <Defias Enforcer> (copy of creature 38) and Warden Aldric Hale (copy of creature 1642)
DELETE FROM `creature_template` WHERE `entry` IN (9100301, 9100311);
DROP TEMPORARY TABLE IF EXISTS `tmp_pyw`;
CREATE TEMPORARY TABLE `tmp_pyw` SELECT * FROM `creature_template` WHERE `entry` = 38;
UPDATE `tmp_pyw` SET `entry` = 9100301, `difficulty_entry_1` = 0, `difficulty_entry_2` = 0, `difficulty_entry_3` = 0,
`KillCredit1` = 0, `KillCredit2` = 0, `name` = 'Mulvane the Bruiser', `subname` = 'Defias Enforcer', `minlevel` = 5, `maxlevel` = 5,
`rank` = 1, `HealthModifier` = 2.5, `DamageModifier` = 1.5, `lootid` = 9100301, `pickpocketloot` = 0, `skinloot` = 0,
`mingold` = 50, `maxgold` = 150, `AIName` = '', `ScriptName` = '';
INSERT INTO `creature_template` SELECT * FROM `tmp_pyw`;
DROP TEMPORARY TABLE `tmp_pyw`;
CREATE TEMPORARY TABLE `tmp_pyw` SELECT * FROM `creature_template` WHERE `entry` = 1642;
UPDATE `tmp_pyw` SET `entry` = 9100311, `difficulty_entry_1` = 0, `difficulty_entry_2` = 0, `difficulty_entry_3` = 0,
`KillCredit1` = 0, `KillCredit2` = 0, `name` = 'Warden Aldric Hale', `subname` = 'Trial Warden', `gossip_menu_id` = 0,
`npcflag` = 2, `minlevel` = 20, `maxlevel` = 20, `lootid` = 0, `pickpocketloot` = 0, `skinloot` = 0, `AIName` = '',
`ScriptName` = '';
INSERT INTO `creature_template` SELECT * FROM `tmp_pyw`;
DROP TEMPORARY TABLE `tmp_pyw`;
DELETE FROM `creature_template_model` WHERE `CreatureID` IN (9100301, 9100311);
INSERT INTO `creature_template_model` (`CreatureID`, `Idx`, `CreatureDisplayID`, `DisplayScale`, `Probability`)
SELECT 9100301, `Idx`, `CreatureDisplayID`, `DisplayScale` * 1.3, `Probability` FROM `creature_template_model` WHERE `CreatureID` = 38;
INSERT INTO `creature_template_model` (`CreatureID`, `Idx`, `CreatureDisplayID`, `DisplayScale`, `Probability`)
SELECT 9100311, `Idx`, `CreatureDisplayID`, `DisplayScale`, `Probability` FROM `creature_template_model` WHERE `CreatureID` = 1642;
DELETE FROM `creature_equip_template` WHERE `CreatureID` IN (9100301, 9100311);
INSERT INTO `creature_equip_template` (`CreatureID`, `ID`, `ItemID1`, `ItemID2`, `ItemID3`)
SELECT 9100301, `ID`, `ItemID1`, `ItemID2`, `ItemID3` FROM `creature_equip_template` WHERE `CreatureID` = 38;
INSERT INTO `creature_equip_template` (`CreatureID`, `ID`, `ItemID1`, `ItemID2`, `ItemID3`)
SELECT 9100311, `ID`, `ItemID1`, `ItemID2`, `ItemID3` FROM `creature_equip_template` WHERE `CreatureID` = 1642;

-- Coldridge Valley: Gruk Stonejaw <Rockjaw Bruiser> (copy of creature 724) and Warden Brenna Coalbeard (copy of creature 853)
DELETE FROM `creature_template` WHERE `entry` IN (9100302, 9100312);
DROP TEMPORARY TABLE IF EXISTS `tmp_pyw`;
CREATE TEMPORARY TABLE `tmp_pyw` SELECT * FROM `creature_template` WHERE `entry` = 724;
UPDATE `tmp_pyw` SET `entry` = 9100302, `difficulty_entry_1` = 0, `difficulty_entry_2` = 0, `difficulty_entry_3` = 0,
`KillCredit1` = 0, `KillCredit2` = 0, `name` = 'Gruk Stonejaw', `subname` = 'Rockjaw Bruiser', `minlevel` = 5, `maxlevel` = 5,
`rank` = 1, `HealthModifier` = 2.5, `DamageModifier` = 1.5, `lootid` = 9100302, `pickpocketloot` = 0, `skinloot` = 0,
`mingold` = 50, `maxgold` = 150, `AIName` = '', `ScriptName` = '';
INSERT INTO `creature_template` SELECT * FROM `tmp_pyw`;
DROP TEMPORARY TABLE `tmp_pyw`;
CREATE TEMPORARY TABLE `tmp_pyw` SELECT * FROM `creature_template` WHERE `entry` = 853;
UPDATE `tmp_pyw` SET `entry` = 9100312, `difficulty_entry_1` = 0, `difficulty_entry_2` = 0, `difficulty_entry_3` = 0,
`KillCredit1` = 0, `KillCredit2` = 0, `name` = 'Warden Brenna Coalbeard', `subname` = 'Trial Warden', `gossip_menu_id` = 0,
`npcflag` = 2, `minlevel` = 20, `maxlevel` = 20, `lootid` = 0, `pickpocketloot` = 0, `skinloot` = 0, `AIName` = '',
`ScriptName` = '';
INSERT INTO `creature_template` SELECT * FROM `tmp_pyw`;
DROP TEMPORARY TABLE `tmp_pyw`;
DELETE FROM `creature_template_model` WHERE `CreatureID` IN (9100302, 9100312);
INSERT INTO `creature_template_model` (`CreatureID`, `Idx`, `CreatureDisplayID`, `DisplayScale`, `Probability`)
SELECT 9100302, `Idx`, `CreatureDisplayID`, `DisplayScale` * 1.3, `Probability` FROM `creature_template_model` WHERE `CreatureID` = 724;
INSERT INTO `creature_template_model` (`CreatureID`, `Idx`, `CreatureDisplayID`, `DisplayScale`, `Probability`)
SELECT 9100312, `Idx`, `CreatureDisplayID`, `DisplayScale`, `Probability` FROM `creature_template_model` WHERE `CreatureID` = 853;
DELETE FROM `creature_equip_template` WHERE `CreatureID` IN (9100302, 9100312);
INSERT INTO `creature_equip_template` (`CreatureID`, `ID`, `ItemID1`, `ItemID2`, `ItemID3`)
SELECT 9100302, `ID`, `ItemID1`, `ItemID2`, `ItemID3` FROM `creature_equip_template` WHERE `CreatureID` = 724;
INSERT INTO `creature_equip_template` (`CreatureID`, `ID`, `ItemID1`, `ItemID2`, `ItemID3`)
SELECT 9100312, `ID`, `ItemID1`, `ItemID2`, `ItemID3` FROM `creature_equip_template` WHERE `CreatureID` = 853;

-- Shadowglen: Thornhide <Grell Elder> (copy of creature 1988) and Warden Ilyara Moonshade (copy of creature 4262)
DELETE FROM `creature_template` WHERE `entry` IN (9100303, 9100313);
DROP TEMPORARY TABLE IF EXISTS `tmp_pyw`;
CREATE TEMPORARY TABLE `tmp_pyw` SELECT * FROM `creature_template` WHERE `entry` = 1988;
UPDATE `tmp_pyw` SET `entry` = 9100303, `difficulty_entry_1` = 0, `difficulty_entry_2` = 0, `difficulty_entry_3` = 0,
`KillCredit1` = 0, `KillCredit2` = 0, `name` = 'Thornhide', `subname` = 'Grell Elder', `minlevel` = 5, `maxlevel` = 5,
`rank` = 1, `HealthModifier` = 2.5, `DamageModifier` = 1.5, `lootid` = 9100303, `pickpocketloot` = 0, `skinloot` = 0,
`mingold` = 50, `maxgold` = 150, `AIName` = '', `ScriptName` = '';
INSERT INTO `creature_template` SELECT * FROM `tmp_pyw`;
DROP TEMPORARY TABLE `tmp_pyw`;
CREATE TEMPORARY TABLE `tmp_pyw` SELECT * FROM `creature_template` WHERE `entry` = 4262;
UPDATE `tmp_pyw` SET `entry` = 9100313, `difficulty_entry_1` = 0, `difficulty_entry_2` = 0, `difficulty_entry_3` = 0,
`KillCredit1` = 0, `KillCredit2` = 0, `name` = 'Warden Ilyara Moonshade', `subname` = 'Trial Warden', `gossip_menu_id` = 0,
`npcflag` = 2, `minlevel` = 20, `maxlevel` = 20, `lootid` = 0, `pickpocketloot` = 0, `skinloot` = 0, `AIName` = '',
`ScriptName` = '';
INSERT INTO `creature_template` SELECT * FROM `tmp_pyw`;
DROP TEMPORARY TABLE `tmp_pyw`;
DELETE FROM `creature_template_model` WHERE `CreatureID` IN (9100303, 9100313);
INSERT INTO `creature_template_model` (`CreatureID`, `Idx`, `CreatureDisplayID`, `DisplayScale`, `Probability`)
SELECT 9100303, `Idx`, `CreatureDisplayID`, `DisplayScale` * 1.3, `Probability` FROM `creature_template_model` WHERE `CreatureID` = 1988;
INSERT INTO `creature_template_model` (`CreatureID`, `Idx`, `CreatureDisplayID`, `DisplayScale`, `Probability`)
SELECT 9100313, `Idx`, `CreatureDisplayID`, `DisplayScale`, `Probability` FROM `creature_template_model` WHERE `CreatureID` = 4262;
DELETE FROM `creature_equip_template` WHERE `CreatureID` IN (9100303, 9100313);
INSERT INTO `creature_equip_template` (`CreatureID`, `ID`, `ItemID1`, `ItemID2`, `ItemID3`)
SELECT 9100303, `ID`, `ItemID1`, `ItemID2`, `ItemID3` FROM `creature_equip_template` WHERE `CreatureID` = 1988;
INSERT INTO `creature_equip_template` (`CreatureID`, `ID`, `ItemID1`, `ItemID2`, `ItemID3`)
SELECT 9100313, `ID`, `ItemID1`, `ItemID2`, `ItemID3` FROM `creature_equip_template` WHERE `CreatureID` = 4262;

-- Ammen Vale: Blightfeather <Mutated Elder> (copy of creature 16537) and Warden Tavaar (copy of creature 16733)
DELETE FROM `creature_template` WHERE `entry` IN (9100304, 9100314);
DROP TEMPORARY TABLE IF EXISTS `tmp_pyw`;
CREATE TEMPORARY TABLE `tmp_pyw` SELECT * FROM `creature_template` WHERE `entry` = 16537;
UPDATE `tmp_pyw` SET `entry` = 9100304, `difficulty_entry_1` = 0, `difficulty_entry_2` = 0, `difficulty_entry_3` = 0,
`KillCredit1` = 0, `KillCredit2` = 0, `name` = 'Blightfeather', `subname` = 'Mutated Elder', `minlevel` = 5, `maxlevel` = 5,
`rank` = 1, `HealthModifier` = 2.5, `DamageModifier` = 1.5, `lootid` = 9100304, `pickpocketloot` = 0, `skinloot` = 0,
`mingold` = 50, `maxgold` = 150, `AIName` = '', `ScriptName` = '';
INSERT INTO `creature_template` SELECT * FROM `tmp_pyw`;
DROP TEMPORARY TABLE `tmp_pyw`;
CREATE TEMPORARY TABLE `tmp_pyw` SELECT * FROM `creature_template` WHERE `entry` = 16733;
UPDATE `tmp_pyw` SET `entry` = 9100314, `difficulty_entry_1` = 0, `difficulty_entry_2` = 0, `difficulty_entry_3` = 0,
`KillCredit1` = 0, `KillCredit2` = 0, `name` = 'Warden Tavaar', `subname` = 'Trial Warden', `gossip_menu_id` = 0,
`npcflag` = 2, `minlevel` = 20, `maxlevel` = 20, `lootid` = 0, `pickpocketloot` = 0, `skinloot` = 0, `AIName` = '',
`ScriptName` = '';
INSERT INTO `creature_template` SELECT * FROM `tmp_pyw`;
DROP TEMPORARY TABLE `tmp_pyw`;
DELETE FROM `creature_template_model` WHERE `CreatureID` IN (9100304, 9100314);
INSERT INTO `creature_template_model` (`CreatureID`, `Idx`, `CreatureDisplayID`, `DisplayScale`, `Probability`)
SELECT 9100304, `Idx`, `CreatureDisplayID`, `DisplayScale` * 1.3, `Probability` FROM `creature_template_model` WHERE `CreatureID` = 16537;
INSERT INTO `creature_template_model` (`CreatureID`, `Idx`, `CreatureDisplayID`, `DisplayScale`, `Probability`)
SELECT 9100314, `Idx`, `CreatureDisplayID`, `DisplayScale`, `Probability` FROM `creature_template_model` WHERE `CreatureID` = 16733;
DELETE FROM `creature_equip_template` WHERE `CreatureID` IN (9100304, 9100314);
INSERT INTO `creature_equip_template` (`CreatureID`, `ID`, `ItemID1`, `ItemID2`, `ItemID3`)
SELECT 9100304, `ID`, `ItemID1`, `ItemID2`, `ItemID3` FROM `creature_equip_template` WHERE `CreatureID` = 16537;
INSERT INTO `creature_equip_template` (`CreatureID`, `ID`, `ItemID1`, `ItemID2`, `ItemID3`)
SELECT 9100314, `ID`, `ItemID1`, `ItemID2`, `ItemID3` FROM `creature_equip_template` WHERE `CreatureID` = 16733;

-- Valley of Trials: Felgrin the Vile <Burning Familiar> (copy of creature 3101) and Warden Grokka (copy of creature 5952)
DELETE FROM `creature_template` WHERE `entry` IN (9100305, 9100315);
DROP TEMPORARY TABLE IF EXISTS `tmp_pyw`;
CREATE TEMPORARY TABLE `tmp_pyw` SELECT * FROM `creature_template` WHERE `entry` = 3101;
UPDATE `tmp_pyw` SET `entry` = 9100305, `difficulty_entry_1` = 0, `difficulty_entry_2` = 0, `difficulty_entry_3` = 0,
`KillCredit1` = 0, `KillCredit2` = 0, `name` = 'Felgrin the Vile', `subname` = 'Burning Familiar', `minlevel` = 5, `maxlevel` = 5,
`rank` = 1, `HealthModifier` = 2.5, `DamageModifier` = 1.5, `lootid` = 9100305, `pickpocketloot` = 0, `skinloot` = 0,
`mingold` = 50, `maxgold` = 150, `AIName` = '', `ScriptName` = '';
INSERT INTO `creature_template` SELECT * FROM `tmp_pyw`;
DROP TEMPORARY TABLE `tmp_pyw`;
CREATE TEMPORARY TABLE `tmp_pyw` SELECT * FROM `creature_template` WHERE `entry` = 5952;
UPDATE `tmp_pyw` SET `entry` = 9100315, `difficulty_entry_1` = 0, `difficulty_entry_2` = 0, `difficulty_entry_3` = 0,
`KillCredit1` = 0, `KillCredit2` = 0, `name` = 'Warden Grokka', `subname` = 'Trial Warden', `gossip_menu_id` = 0,
`npcflag` = 2, `minlevel` = 20, `maxlevel` = 20, `lootid` = 0, `pickpocketloot` = 0, `skinloot` = 0, `AIName` = '',
`ScriptName` = '';
INSERT INTO `creature_template` SELECT * FROM `tmp_pyw`;
DROP TEMPORARY TABLE `tmp_pyw`;
DELETE FROM `creature_template_model` WHERE `CreatureID` IN (9100305, 9100315);
INSERT INTO `creature_template_model` (`CreatureID`, `Idx`, `CreatureDisplayID`, `DisplayScale`, `Probability`)
SELECT 9100305, `Idx`, `CreatureDisplayID`, `DisplayScale` * 1.3, `Probability` FROM `creature_template_model` WHERE `CreatureID` = 3101;
INSERT INTO `creature_template_model` (`CreatureID`, `Idx`, `CreatureDisplayID`, `DisplayScale`, `Probability`)
SELECT 9100315, `Idx`, `CreatureDisplayID`, `DisplayScale`, `Probability` FROM `creature_template_model` WHERE `CreatureID` = 5952;
DELETE FROM `creature_equip_template` WHERE `CreatureID` IN (9100305, 9100315);
INSERT INTO `creature_equip_template` (`CreatureID`, `ID`, `ItemID1`, `ItemID2`, `ItemID3`)
SELECT 9100305, `ID`, `ItemID1`, `ItemID2`, `ItemID3` FROM `creature_equip_template` WHERE `CreatureID` = 3101;
INSERT INTO `creature_equip_template` (`CreatureID`, `ID`, `ItemID1`, `ItemID2`, `ItemID3`)
SELECT 9100315, `ID`, `ItemID1`, `ItemID2`, `ItemID3` FROM `creature_equip_template` WHERE `CreatureID` = 5952;

-- Deathknell: Boneguard Varek <Risen Champion> (copy of creature 1890) and Warden Ezra Vane (copy of creature 1742)
DELETE FROM `creature_template` WHERE `entry` IN (9100306, 9100316);
DROP TEMPORARY TABLE IF EXISTS `tmp_pyw`;
CREATE TEMPORARY TABLE `tmp_pyw` SELECT * FROM `creature_template` WHERE `entry` = 1890;
UPDATE `tmp_pyw` SET `entry` = 9100306, `difficulty_entry_1` = 0, `difficulty_entry_2` = 0, `difficulty_entry_3` = 0,
`KillCredit1` = 0, `KillCredit2` = 0, `name` = 'Boneguard Varek', `subname` = 'Risen Champion', `minlevel` = 5, `maxlevel` = 5,
`rank` = 1, `HealthModifier` = 2.5, `DamageModifier` = 1.5, `lootid` = 9100306, `pickpocketloot` = 0, `skinloot` = 0,
`mingold` = 50, `maxgold` = 150, `AIName` = '', `ScriptName` = '';
INSERT INTO `creature_template` SELECT * FROM `tmp_pyw`;
DROP TEMPORARY TABLE `tmp_pyw`;
CREATE TEMPORARY TABLE `tmp_pyw` SELECT * FROM `creature_template` WHERE `entry` = 1742;
UPDATE `tmp_pyw` SET `entry` = 9100316, `difficulty_entry_1` = 0, `difficulty_entry_2` = 0, `difficulty_entry_3` = 0,
`KillCredit1` = 0, `KillCredit2` = 0, `name` = 'Warden Ezra Vane', `subname` = 'Trial Warden', `gossip_menu_id` = 0,
`npcflag` = 2, `minlevel` = 20, `maxlevel` = 20, `lootid` = 0, `pickpocketloot` = 0, `skinloot` = 0, `AIName` = '',
`ScriptName` = '';
INSERT INTO `creature_template` SELECT * FROM `tmp_pyw`;
DROP TEMPORARY TABLE `tmp_pyw`;
DELETE FROM `creature_template_model` WHERE `CreatureID` IN (9100306, 9100316);
INSERT INTO `creature_template_model` (`CreatureID`, `Idx`, `CreatureDisplayID`, `DisplayScale`, `Probability`)
SELECT 9100306, `Idx`, `CreatureDisplayID`, `DisplayScale` * 1.3, `Probability` FROM `creature_template_model` WHERE `CreatureID` = 1890;
INSERT INTO `creature_template_model` (`CreatureID`, `Idx`, `CreatureDisplayID`, `DisplayScale`, `Probability`)
SELECT 9100316, `Idx`, `CreatureDisplayID`, `DisplayScale`, `Probability` FROM `creature_template_model` WHERE `CreatureID` = 1742;
DELETE FROM `creature_equip_template` WHERE `CreatureID` IN (9100306, 9100316);
INSERT INTO `creature_equip_template` (`CreatureID`, `ID`, `ItemID1`, `ItemID2`, `ItemID3`)
SELECT 9100306, `ID`, `ItemID1`, `ItemID2`, `ItemID3` FROM `creature_equip_template` WHERE `CreatureID` = 1890;
INSERT INTO `creature_equip_template` (`CreatureID`, `ID`, `ItemID1`, `ItemID2`, `ItemID3`)
SELECT 9100316, `ID`, `ItemID1`, `ItemID2`, `ItemID3` FROM `creature_equip_template` WHERE `CreatureID` = 1742;

-- Camp Narache: Gnashpaw <Palemane Packleader> (copy of creature 2949) and Warden Hakota Stormhoof (copy of creature 3222)
DELETE FROM `creature_template` WHERE `entry` IN (9100307, 9100317);
DROP TEMPORARY TABLE IF EXISTS `tmp_pyw`;
CREATE TEMPORARY TABLE `tmp_pyw` SELECT * FROM `creature_template` WHERE `entry` = 2949;
UPDATE `tmp_pyw` SET `entry` = 9100307, `difficulty_entry_1` = 0, `difficulty_entry_2` = 0, `difficulty_entry_3` = 0,
`KillCredit1` = 0, `KillCredit2` = 0, `name` = 'Gnashpaw', `subname` = 'Palemane Packleader', `minlevel` = 5, `maxlevel` = 5,
`rank` = 1, `HealthModifier` = 2.5, `DamageModifier` = 1.5, `lootid` = 9100307, `pickpocketloot` = 0, `skinloot` = 0,
`mingold` = 50, `maxgold` = 150, `AIName` = '', `ScriptName` = '';
INSERT INTO `creature_template` SELECT * FROM `tmp_pyw`;
DROP TEMPORARY TABLE `tmp_pyw`;
CREATE TEMPORARY TABLE `tmp_pyw` SELECT * FROM `creature_template` WHERE `entry` = 3222;
UPDATE `tmp_pyw` SET `entry` = 9100317, `difficulty_entry_1` = 0, `difficulty_entry_2` = 0, `difficulty_entry_3` = 0,
`KillCredit1` = 0, `KillCredit2` = 0, `name` = 'Warden Hakota Stormhoof', `subname` = 'Trial Warden', `gossip_menu_id` = 0,
`npcflag` = 2, `minlevel` = 20, `maxlevel` = 20, `lootid` = 0, `pickpocketloot` = 0, `skinloot` = 0, `AIName` = '',
`ScriptName` = '';
INSERT INTO `creature_template` SELECT * FROM `tmp_pyw`;
DROP TEMPORARY TABLE `tmp_pyw`;
DELETE FROM `creature_template_model` WHERE `CreatureID` IN (9100307, 9100317);
INSERT INTO `creature_template_model` (`CreatureID`, `Idx`, `CreatureDisplayID`, `DisplayScale`, `Probability`)
SELECT 9100307, `Idx`, `CreatureDisplayID`, `DisplayScale` * 1.3, `Probability` FROM `creature_template_model` WHERE `CreatureID` = 2949;
INSERT INTO `creature_template_model` (`CreatureID`, `Idx`, `CreatureDisplayID`, `DisplayScale`, `Probability`)
SELECT 9100317, `Idx`, `CreatureDisplayID`, `DisplayScale`, `Probability` FROM `creature_template_model` WHERE `CreatureID` = 3222;
DELETE FROM `creature_equip_template` WHERE `CreatureID` IN (9100307, 9100317);
INSERT INTO `creature_equip_template` (`CreatureID`, `ID`, `ItemID1`, `ItemID2`, `ItemID3`)
SELECT 9100307, `ID`, `ItemID1`, `ItemID2`, `ItemID3` FROM `creature_equip_template` WHERE `CreatureID` = 2949;
INSERT INTO `creature_equip_template` (`CreatureID`, `ID`, `ItemID1`, `ItemID2`, `ItemID3`)
SELECT 9100317, `ID`, `ItemID1`, `ItemID2`, `ItemID3` FROM `creature_equip_template` WHERE `CreatureID` = 3222;

-- Sunstrider Isle: Lumivar <Unbound Wraith> (copy of creature 15273) and Warden Saelis Dawnblade (copy of creature 15371)
DELETE FROM `creature_template` WHERE `entry` IN (9100308, 9100318);
DROP TEMPORARY TABLE IF EXISTS `tmp_pyw`;
CREATE TEMPORARY TABLE `tmp_pyw` SELECT * FROM `creature_template` WHERE `entry` = 15273;
UPDATE `tmp_pyw` SET `entry` = 9100308, `difficulty_entry_1` = 0, `difficulty_entry_2` = 0, `difficulty_entry_3` = 0,
`KillCredit1` = 0, `KillCredit2` = 0, `name` = 'Lumivar', `subname` = 'Unbound Wraith', `minlevel` = 5, `maxlevel` = 5,
`rank` = 1, `HealthModifier` = 2.5, `DamageModifier` = 1.5, `lootid` = 9100308, `pickpocketloot` = 0, `skinloot` = 0,
`mingold` = 50, `maxgold` = 150, `AIName` = '', `ScriptName` = '';
INSERT INTO `creature_template` SELECT * FROM `tmp_pyw`;
DROP TEMPORARY TABLE `tmp_pyw`;
CREATE TEMPORARY TABLE `tmp_pyw` SELECT * FROM `creature_template` WHERE `entry` = 15371;
UPDATE `tmp_pyw` SET `entry` = 9100318, `difficulty_entry_1` = 0, `difficulty_entry_2` = 0, `difficulty_entry_3` = 0,
`KillCredit1` = 0, `KillCredit2` = 0, `name` = 'Warden Saelis Dawnblade', `subname` = 'Trial Warden', `gossip_menu_id` = 0,
`npcflag` = 2, `minlevel` = 20, `maxlevel` = 20, `lootid` = 0, `pickpocketloot` = 0, `skinloot` = 0, `AIName` = '',
`ScriptName` = '';
INSERT INTO `creature_template` SELECT * FROM `tmp_pyw`;
DROP TEMPORARY TABLE `tmp_pyw`;
DELETE FROM `creature_template_model` WHERE `CreatureID` IN (9100308, 9100318);
INSERT INTO `creature_template_model` (`CreatureID`, `Idx`, `CreatureDisplayID`, `DisplayScale`, `Probability`)
SELECT 9100308, `Idx`, `CreatureDisplayID`, `DisplayScale` * 1.3, `Probability` FROM `creature_template_model` WHERE `CreatureID` = 15273;
INSERT INTO `creature_template_model` (`CreatureID`, `Idx`, `CreatureDisplayID`, `DisplayScale`, `Probability`)
SELECT 9100318, `Idx`, `CreatureDisplayID`, `DisplayScale`, `Probability` FROM `creature_template_model` WHERE `CreatureID` = 15371;
DELETE FROM `creature_equip_template` WHERE `CreatureID` IN (9100308, 9100318);
INSERT INTO `creature_equip_template` (`CreatureID`, `ID`, `ItemID1`, `ItemID2`, `ItemID3`)
SELECT 9100308, `ID`, `ItemID1`, `ItemID2`, `ItemID3` FROM `creature_equip_template` WHERE `CreatureID` = 15273;
INSERT INTO `creature_equip_template` (`CreatureID`, `ID`, `ItemID1`, `ItemID2`, `ItemID3`)
SELECT 9100318, `ID`, `ItemID1`, `ItemID2`, `ItemID3` FROM `creature_equip_template` WHERE `CreatureID` = 15371;

-- Spawns: tough mobs respawn after 2 minutes; wardens stand 3 yards to the right of the first quest giver.
DELETE FROM `creature` WHERE `guid` BETWEEN 9100501 AND 9100516 AND `id` IN (9100301, 9100302, 9100303, 9100304, 9100305, 9100306, 9100307, 9100308, 9100311, 9100312, 9100313, 9100314, 9100315, 9100316, 9100317, 9100318);
INSERT INTO `creature` (`guid`, `id`, `map`, `spawnMask`, `phaseMask`, `equipment_id`, `position_x`, `position_y`, `position_z`, `orientation`, `spawntimesecs`, `wander_distance`, `MovementType`) VALUES
(9100501, 9100301, 0, 1, 1, 1, -9037.21, -261.45, 73.681, 0.964, 120, 0, 0), -- Mulvane the Bruiser
(9100502, 9100302, 0, 1, 1, 1, -6319.916, 309.751, 379.02, 0.251, 120, 0, 0), -- Gruk Stonejaw
(9100503, 9100303, 1, 1, 1, 0, 10282.949, 944.134, 1337.71, 4.978, 120, 0, 0), -- Thornhide
(9100504, 9100304, 530, 1, 1, 0, -4348.609, -13836.109, 69.682, 0.199, 120, 0, 0), -- Blightfeather
(9100505, 9100305, 1, 1, 1, 1, -257.533, -4315.438, 56.035, 2.968, 120, 0, 0), -- Felgrin the Vile
(9100506, 9100306, 0, 1, 1, 1, 1874.664, 1483.64, 85.48, 2.377, 120, 0, 0), -- Boneguard Varek
(9100507, 9100307, 1, 1, 1, 1, -2721.827, -382.406, -3.88, 2.562, 120, 0, 0), -- Gnashpaw
(9100508, 9100308, 530, 1, 1, 0, 10191.426, -6046.999, 25.96, 5.186, 120, 0, 0), -- Lumivar
(9100509, 9100311, 0, 1, 1, 1, -8948.212, -129.374, 83.72, 3.334, 300, 0, 0), -- Warden Aldric Hale
(9100510, 9100312, 0, 1, 1, 1, -6236.322, 334.084, 382.911, 3.002, 300, 0, 0), -- Warden Brenna Coalbeard
(9100511, 9100313, 1, 1, 1, 1, 10315.678, 832.317, 1326.48, 2.548, 300, 0, 0), -- Warden Ilyara Moonshade
(9100512, 9100314, 530, 1, 1, 1, -4042.073, -13775.062, 75.308, 5.184, 300, 0, 0), -- Warden Tavaar
(9100513, 9100315, 1, 1, 1, 1, -610.491, -4250.549, 39.039, 3.281, 300, 0, 0), -- Warden Grokka
(9100514, 9100316, 0, 1, 1, 1, 1671.995, 1675.292, 120.802, 0.035, 300, 0, 0), -- Warden Ezra Vane
(9100515, 9100317, 1, 1, 1, 1, -2912.805, -254.542, 53.024, 3.176, 300, 0, 0), -- Warden Hakota Stormhoof
(9100516, 9100318, 530, 1, 1, 0, 10354.624, -6358.476, 34.115, 2.077, 300, 0, 0); -- Warden Saelis Dawnblade

-- Head of a Worthy Foe: quest item, a copy of Garrick's Head (182) for its icon.
DELETE FROM `item_template` WHERE `entry` = 9100003;
DROP TEMPORARY TABLE IF EXISTS `tmp_pyw`;
CREATE TEMPORARY TABLE `tmp_pyw` SELECT * FROM `item_template` WHERE `entry` = 182;
UPDATE `tmp_pyw` SET `entry` = 9100003, `name` = 'Head of a Worthy Foe', `startquest` = 0, `PageText` = 0,
`maxcount` = 1, `description` = 'Proof that you are ready to leave.';
INSERT INTO `item_template` SELECT * FROM `tmp_pyw`;
DROP TEMPORARY TABLE `tmp_pyw`;

-- Loot: the head (only while on the quest) and Linen Cloth.
DELETE FROM `creature_loot_template` WHERE `Entry` BETWEEN 9100301 AND 9100308;
INSERT INTO `creature_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`) VALUES
(9100301, 9100003, 0, 100, 1, 1, 0, 1, 1, 'Mulvane the Bruiser - Head of a Worthy Foe'),
(9100301, 2589, 0, 50, 0, 1, 0, 1, 2, 'Mulvane the Bruiser - Linen Cloth'),
(9100302, 9100003, 0, 100, 1, 1, 0, 1, 1, 'Gruk Stonejaw - Head of a Worthy Foe'),
(9100302, 2589, 0, 50, 0, 1, 0, 1, 2, 'Gruk Stonejaw - Linen Cloth'),
(9100303, 9100003, 0, 100, 1, 1, 0, 1, 1, 'Thornhide - Head of a Worthy Foe'),
(9100303, 2589, 0, 50, 0, 1, 0, 1, 2, 'Thornhide - Linen Cloth'),
(9100304, 9100003, 0, 100, 1, 1, 0, 1, 1, 'Blightfeather - Head of a Worthy Foe'),
(9100304, 2589, 0, 50, 0, 1, 0, 1, 2, 'Blightfeather - Linen Cloth'),
(9100305, 9100003, 0, 100, 1, 1, 0, 1, 1, 'Felgrin the Vile - Head of a Worthy Foe'),
(9100305, 2589, 0, 50, 0, 1, 0, 1, 2, 'Felgrin the Vile - Linen Cloth'),
(9100306, 9100003, 0, 100, 1, 1, 0, 1, 1, 'Boneguard Varek - Head of a Worthy Foe'),
(9100306, 2589, 0, 50, 0, 1, 0, 1, 2, 'Boneguard Varek - Linen Cloth'),
(9100307, 9100003, 0, 100, 1, 1, 0, 1, 1, 'Gnashpaw - Head of a Worthy Foe'),
(9100307, 2589, 0, 50, 0, 1, 0, 1, 2, 'Gnashpaw - Linen Cloth'),
(9100308, 9100003, 0, 100, 1, 1, 0, 1, 1, 'Lumivar - Head of a Worthy Foe'),
(9100308, 2589, 0, 50, 0, 1, 0, 1, 2, 'Lumivar - Linen Cloth');

-- Quests, one per class (QuestSortID puts each under the class heading in the quest log). Quest level 5, from level 3.
-- Hunters choose a bow, gun or crossbow; Shamans a staff or shield.
DELETE FROM `quest_template` WHERE `ID` IN (9100401, 9100402, 9100403, 9100404, 9100405, 9100406, 9100407, 9100408, 9100409);
INSERT INTO `quest_template` (`ID`, `QuestType`, `QuestLevel`, `MinLevel`, `QuestSortID`, `QuestInfoID`, `SuggestedGroupNum`, `AllowableRaces`, `RewardXPDifficulty`, `RewardMoney`, `Flags`, `RewardItem1`, `RewardAmount1`, `RewardChoiceItemID1`, `RewardChoiceItemQuantity1`, `RewardChoiceItemID2`, `RewardChoiceItemQuantity2`, `RewardChoiceItemID3`, `RewardChoiceItemQuantity3`, `RequiredItemId1`, `RequiredItemCount1`, `LogTitle`, `LogDescription`, `QuestDescription`, `AreaDescription`, `QuestCompletionLog`) VALUES
(9100401, 2, 5, 3, -81, 0, 0, 0, 5, 100, 0, 9100011, 1, 0, 0, 0, 0, 0, 0, 9100003, 1, 'Prove Your Worth', 'Bring the Head of a Worthy Foe to the Trial Warden.', 'You\'ve done well so far, $n, but the road beyond this place is harder than anything you\'ve faced here. Before you leave, prove you\'re ready.$B$BA creature stronger than the rest prowls the edge of these lands. Hunt it down and bring me its head, and I\'ll see that you\'re properly armed for what lies ahead.', '', 'Return to the Trial Warden.'), -- Warrior
(9100402, 2, 5, 3, -141, 0, 0, 0, 5, 100, 0, 9100012, 1, 0, 0, 0, 0, 0, 0, 9100003, 1, 'Prove Your Worth', 'Bring the Head of a Worthy Foe to the Trial Warden.', 'You\'ve done well so far, $n, but the road beyond this place is harder than anything you\'ve faced here. Before you leave, prove you\'re ready.$B$BA creature stronger than the rest prowls the edge of these lands. Hunt it down and bring me its head, and I\'ll see that you\'re properly armed for what lies ahead.', '', 'Return to the Trial Warden.'), -- Paladin
(9100403, 2, 5, 3, -261, 0, 0, 0, 5, 100, 0, 0, 0, 9100013, 1, 9100020, 1, 9100021, 1, 9100003, 1, 'Prove Your Worth', 'Bring the Head of a Worthy Foe to the Trial Warden.', 'You\'ve done well so far, $n, but the road beyond this place is harder than anything you\'ve faced here. Before you leave, prove you\'re ready.$B$BA creature stronger than the rest prowls the edge of these lands. Hunt it down and bring me its head, and I\'ll see that you\'re properly armed for what lies ahead.', '', 'Return to the Trial Warden.'), -- Hunter
(9100404, 2, 5, 3, -162, 0, 0, 0, 5, 100, 0, 9100014, 1, 0, 0, 0, 0, 0, 0, 9100003, 1, 'Prove Your Worth', 'Bring the Head of a Worthy Foe to the Trial Warden.', 'You\'ve done well so far, $n, but the road beyond this place is harder than anything you\'ve faced here. Before you leave, prove you\'re ready.$B$BA creature stronger than the rest prowls the edge of these lands. Hunt it down and bring me its head, and I\'ll see that you\'re properly armed for what lies ahead.', '', 'Return to the Trial Warden.'), -- Rogue
(9100405, 2, 5, 3, -262, 0, 0, 0, 5, 100, 0, 9100015, 1, 0, 0, 0, 0, 0, 0, 9100003, 1, 'Prove Your Worth', 'Bring the Head of a Worthy Foe to the Trial Warden.', 'You\'ve done well so far, $n, but the road beyond this place is harder than anything you\'ve faced here. Before you leave, prove you\'re ready.$B$BA creature stronger than the rest prowls the edge of these lands. Hunt it down and bring me its head, and I\'ll see that you\'re properly armed for what lies ahead.', '', 'Return to the Trial Warden.'), -- Priest
(9100406, 2, 5, 3, -82, 0, 0, 0, 5, 100, 0, 0, 0, 9100022, 1, 9100016, 1, 0, 0, 9100003, 1, 'Prove Your Worth', 'Bring the Head of a Worthy Foe to the Trial Warden.', 'You\'ve done well so far, $n, but the road beyond this place is harder than anything you\'ve faced here. Before you leave, prove you\'re ready.$B$BA creature stronger than the rest prowls the edge of these lands. Hunt it down and bring me its head, and I\'ll see that you\'re properly armed for what lies ahead.', '', 'Return to the Trial Warden.'), -- Shaman
(9100407, 2, 5, 3, -161, 0, 0, 0, 5, 100, 0, 9100017, 1, 0, 0, 0, 0, 0, 0, 9100003, 1, 'Prove Your Worth', 'Bring the Head of a Worthy Foe to the Trial Warden.', 'You\'ve done well so far, $n, but the road beyond this place is harder than anything you\'ve faced here. Before you leave, prove you\'re ready.$B$BA creature stronger than the rest prowls the edge of these lands. Hunt it down and bring me its head, and I\'ll see that you\'re properly armed for what lies ahead.', '', 'Return to the Trial Warden.'), -- Mage
(9100408, 2, 5, 3, -61, 0, 0, 0, 5, 100, 0, 9100018, 1, 0, 0, 0, 0, 0, 0, 9100003, 1, 'Prove Your Worth', 'Bring the Head of a Worthy Foe to the Trial Warden.', 'You\'ve done well so far, $n, but the road beyond this place is harder than anything you\'ve faced here. Before you leave, prove you\'re ready.$B$BA creature stronger than the rest prowls the edge of these lands. Hunt it down and bring me its head, and I\'ll see that you\'re properly armed for what lies ahead.', '', 'Return to the Trial Warden.'), -- Warlock
(9100409, 2, 5, 3, -263, 0, 0, 0, 5, 100, 0, 9100019, 1, 0, 0, 0, 0, 0, 0, 9100003, 1, 'Prove Your Worth', 'Bring the Head of a Worthy Foe to the Trial Warden.', 'You\'ve done well so far, $n, but the road beyond this place is harder than anything you\'ve faced here. Before you leave, prove you\'re ready.$B$BA creature stronger than the rest prowls the edge of these lands. Hunt it down and bring me its head, and I\'ll see that you\'re properly armed for what lies ahead.', '', 'Return to the Trial Warden.'); -- Druid

DELETE FROM `quest_template_addon` WHERE `ID` IN (9100401, 9100402, 9100403, 9100404, 9100405, 9100406, 9100407, 9100408, 9100409);
INSERT INTO `quest_template_addon` (`ID`, `AllowableClasses`) VALUES
(9100401, 1),
(9100402, 2),
(9100403, 4),
(9100404, 8),
(9100405, 16),
(9100406, 64),
(9100407, 128),
(9100408, 256),
(9100409, 1024);

DELETE FROM `quest_request_items` WHERE `ID` IN (9100401, 9100402, 9100403, 9100404, 9100405, 9100406, 9100407, 9100408, 9100409);
INSERT INTO `quest_request_items` (`ID`, `EmoteOnComplete`, `EmoteOnIncomplete`, `CompletionText`) VALUES
(9100401, 1, 1, 'Have you found the beast, $n? I\'ll need its head as proof.'),
(9100402, 1, 1, 'Have you found the beast, $n? I\'ll need its head as proof.'),
(9100403, 1, 1, 'Have you found the beast, $n? I\'ll need its head as proof.'),
(9100404, 1, 1, 'Have you found the beast, $n? I\'ll need its head as proof.'),
(9100405, 1, 1, 'Have you found the beast, $n? I\'ll need its head as proof.'),
(9100406, 1, 1, 'Have you found the beast, $n? I\'ll need its head as proof.'),
(9100407, 1, 1, 'Have you found the beast, $n? I\'ll need its head as proof.'),
(9100408, 1, 1, 'Have you found the beast, $n? I\'ll need its head as proof.'),
(9100409, 1, 1, 'Have you found the beast, $n? I\'ll need its head as proof.');

DELETE FROM `quest_offer_reward` WHERE `ID` IN (9100401, 9100402, 9100403, 9100404, 9100405, 9100406, 9100407, 9100408, 9100409);
INSERT INTO `quest_offer_reward` (`ID`, `Emote1`, `RewardText`) VALUES
(9100401, 66, 'So it\'s done. You\'ve proven yourself, $n. Take this, and wield it well. It will serve you long after you leave these lands.'),
(9100402, 66, 'So it\'s done. You\'ve proven yourself, $n. Take this, and wield it well. It will serve you long after you leave these lands.'),
(9100403, 66, 'So it\'s done. You\'ve proven yourself, $n. Take this, and wield it well. It will serve you long after you leave these lands.'),
(9100404, 66, 'So it\'s done. You\'ve proven yourself, $n. Take this, and wield it well. It will serve you long after you leave these lands.'),
(9100405, 66, 'So it\'s done. You\'ve proven yourself, $n. Take this, and wield it well. It will serve you long after you leave these lands.'),
(9100406, 66, 'So it\'s done. You\'ve proven yourself, $n. Take this, and wield it well. It will serve you long after you leave these lands.'),
(9100407, 66, 'So it\'s done. You\'ve proven yourself, $n. Take this, and wield it well. It will serve you long after you leave these lands.'),
(9100408, 66, 'So it\'s done. You\'ve proven yourself, $n. Take this, and wield it well. It will serve you long after you leave these lands.'),
(9100409, 66, 'So it\'s done. You\'ve proven yourself, $n. Take this, and wield it well. It will serve you long after you leave these lands.');

-- Every warden starts and ends every class's quest.
DELETE FROM `creature_queststarter` WHERE `id` BETWEEN 9100311 AND 9100318;
INSERT INTO `creature_queststarter` (`id`, `quest`) VALUES
(9100311, 9100401),
(9100311, 9100402),
(9100311, 9100403),
(9100311, 9100404),
(9100311, 9100405),
(9100311, 9100406),
(9100311, 9100407),
(9100311, 9100408),
(9100311, 9100409),
(9100312, 9100401),
(9100312, 9100402),
(9100312, 9100403),
(9100312, 9100404),
(9100312, 9100405),
(9100312, 9100406),
(9100312, 9100407),
(9100312, 9100408),
(9100312, 9100409),
(9100313, 9100401),
(9100313, 9100402),
(9100313, 9100403),
(9100313, 9100404),
(9100313, 9100405),
(9100313, 9100406),
(9100313, 9100407),
(9100313, 9100408),
(9100313, 9100409),
(9100314, 9100401),
(9100314, 9100402),
(9100314, 9100403),
(9100314, 9100404),
(9100314, 9100405),
(9100314, 9100406),
(9100314, 9100407),
(9100314, 9100408),
(9100314, 9100409),
(9100315, 9100401),
(9100315, 9100402),
(9100315, 9100403),
(9100315, 9100404),
(9100315, 9100405),
(9100315, 9100406),
(9100315, 9100407),
(9100315, 9100408),
(9100315, 9100409),
(9100316, 9100401),
(9100316, 9100402),
(9100316, 9100403),
(9100316, 9100404),
(9100316, 9100405),
(9100316, 9100406),
(9100316, 9100407),
(9100316, 9100408),
(9100316, 9100409),
(9100317, 9100401),
(9100317, 9100402),
(9100317, 9100403),
(9100317, 9100404),
(9100317, 9100405),
(9100317, 9100406),
(9100317, 9100407),
(9100317, 9100408),
(9100317, 9100409),
(9100318, 9100401),
(9100318, 9100402),
(9100318, 9100403),
(9100318, 9100404),
(9100318, 9100405),
(9100318, 9100406),
(9100318, 9100407),
(9100318, 9100408),
(9100318, 9100409);
DELETE FROM `creature_questender` WHERE `id` BETWEEN 9100311 AND 9100318;
INSERT INTO `creature_questender` (`id`, `quest`) VALUES
(9100311, 9100401),
(9100311, 9100402),
(9100311, 9100403),
(9100311, 9100404),
(9100311, 9100405),
(9100311, 9100406),
(9100311, 9100407),
(9100311, 9100408),
(9100311, 9100409),
(9100312, 9100401),
(9100312, 9100402),
(9100312, 9100403),
(9100312, 9100404),
(9100312, 9100405),
(9100312, 9100406),
(9100312, 9100407),
(9100312, 9100408),
(9100312, 9100409),
(9100313, 9100401),
(9100313, 9100402),
(9100313, 9100403),
(9100313, 9100404),
(9100313, 9100405),
(9100313, 9100406),
(9100313, 9100407),
(9100313, 9100408),
(9100313, 9100409),
(9100314, 9100401),
(9100314, 9100402),
(9100314, 9100403),
(9100314, 9100404),
(9100314, 9100405),
(9100314, 9100406),
(9100314, 9100407),
(9100314, 9100408),
(9100314, 9100409),
(9100315, 9100401),
(9100315, 9100402),
(9100315, 9100403),
(9100315, 9100404),
(9100315, 9100405),
(9100315, 9100406),
(9100315, 9100407),
(9100315, 9100408),
(9100315, 9100409),
(9100316, 9100401),
(9100316, 9100402),
(9100316, 9100403),
(9100316, 9100404),
(9100316, 9100405),
(9100316, 9100406),
(9100316, 9100407),
(9100316, 9100408),
(9100316, 9100409),
(9100317, 9100401),
(9100317, 9100402),
(9100317, 9100403),
(9100317, 9100404),
(9100317, 9100405),
(9100317, 9100406),
(9100317, 9100407),
(9100317, 9100408),
(9100317, 9100409),
(9100318, 9100401),
(9100318, 9100402),
(9100318, 9100403),
(9100318, 9100404),
(9100318, 9100405),
(9100318, 9100406),
(9100318, 9100407),
(9100318, 9100408),
(9100318, 9100409);
