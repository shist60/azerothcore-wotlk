-- Elemental attunements: a level 10 quest, "Elemental Attunement", from new Attunement Keepers outside the
-- auction houses in the eight capitals. Kill one of each of three new elementals (lightning, fire, frost) to
-- unlock three new attunements (and, from file 28, attunement slot 2 for them). Values as first set here; file 28
-- raises Lightning to a 50% chance and Fire to 25% extra damage plus 20% burning:
--   Lightning: 25% chance per hit to call a lightning strike for 50% of the hit's damage, which jumps to up to 3
--              nearby enemies for 75%, 50% and 25% of the strike.
--   Fire:      each hit deals 10% extra fire damage and sets the target burning for 15% more over 6 sec.
--   Frost:     each hit chills the target (10% slower per stack, up to 5). At 5 stacks it is frozen for 5 sec.
-- All three react to direct hits only (attacks and damaging spells), not to damage over time.
-- The elementals (9100331-9100333) are spawned in file 28.
-- IDs: quest 9100431, keeper 9100322 (spawns 9100617-9100624), elementals 9100331-9100333, attunements 4-6.

-- 1. The three new attunements, unlocked by the quest.
DELETE FROM `mod_attunement` WHERE `ID` IN (4, 5, 6);
INSERT INTO `mod_attunement` (`ID`, `Name`, `Description`, `Type`, `Value`, `ClassMask`, `UnlockQuest`, `SortOrder`) VALUES
(4, 'Lightning', '25% chance on hit to call a lightning strike that jumps to up to 3 nearby enemies.', 4, 25, 0, 9100431, 4),
(5, 'Fire', 'Hits deal 10% extra fire damage and set the target burning for 15% more over 6 sec.', 5, 10, 0, 9100431, 5),
(6, 'Frost', 'Hits chill the target (10% slower per stack). At 5 stacks it is frozen for 5 sec.', 6, 10, 0, 9100431, 6);

-- 2. Attunement Keeper for the auction houses (9100322): a copy of the existing keeper, with the same menu.
DELETE FROM `creature_template` WHERE `entry` = 9100322;
DROP TEMPORARY TABLE IF EXISTS `tmp_elemental`;
CREATE TEMPORARY TABLE `tmp_elemental` SELECT * FROM `creature_template` WHERE `entry` = 9100320;
UPDATE `tmp_elemental` SET `entry` = 9100322;
INSERT INTO `creature_template` SELECT * FROM `tmp_elemental`;
DROP TEMPORARY TABLE `tmp_elemental`;
DELETE FROM `creature_template_model` WHERE `CreatureID` = 9100322;
INSERT INTO `creature_template_model` (`CreatureID`, `Idx`, `CreatureDisplayID`, `DisplayScale`, `Probability`)
SELECT 9100322, `Idx`, `CreatureDisplayID`, `DisplayScale`, `Probability` FROM `creature_template_model` WHERE `CreatureID` = 9100320;
DELETE FROM `creature_equip_template` WHERE `CreatureID` = 9100322;
INSERT INTO `creature_equip_template` (`CreatureID`, `ID`, `ItemID1`, `ItemID2`, `ItemID3`)
SELECT 9100322, `ID`, `ItemID1`, `ItemID2`, `ItemID3` FROM `creature_equip_template` WHERE `CreatureID` = 9100320;

-- Spawned a few steps in front of an auctioneer in each capital; move them outside with .npc move if needed.
DELETE FROM `creature` WHERE `guid` BETWEEN 9100617 AND 9100624;
INSERT INTO `creature` (`guid`, `id`, `map`, `spawnMask`, `phaseMask`, `equipment_id`, `position_x`, `position_y`, `position_z`, `orientation`, `spawntimesecs`, `wander_distance`, `MovementType`) VALUES
(9100617, 9100322, 0, 1, 1, 0, -8818.308, 661.254, 97.4645, 0.401426, 300, 0, 0), -- Stormwind, in front of Auctioneer Fitch
(9100618, 9100322, 0, 1, 1, 0, -4965.385, -915.144, 505.169, 0.785398, 300, 0, 0), -- Ironforge, in front of Auctioneer Lympkin
(9100619, 9100322, 1, 1, 1, 0, 9859.837, 2341.112, 1321.67, 5.67232, 300, 0, 0), -- Darnassus, in front of Auctioneer Golothas
(9100620, 9100322, 530, 1, 1, 0, -4024.448, -11730.921, -151.822, 0.436332, 300, 0, 0), -- The Exodar, in front of Fanin
(9100621, 9100322, 1, 1, 1, 0, 1667.133, -4460.294, 20.3911, 1.71042, 300, 0, 0), -- Orgrimmar, in front of Auctioneer Wabang
(9100622, 9100322, 0, 1, 1, 0, 1613.205, 187.358, -56.7907, 0.05236, 300, 0, 0), -- Undercity, in front of Auctioneer Yarly
(9100623, 9100322, 1, 1, 1, 0, -1202.747, 110.998, 134.949, 3.05433, 300, 0, 0), -- Thunder Bluff, in front of Auctioneer Gullem
(9100624, 9100322, 530, 1, 1, 0, 9682.647, -7520.875, 18.2629, 1.62316, 300, 0, 0); -- Silvermoon City, in front of Ithillan

-- 3. The elementals: copies of the Minor Manifestations of Air, Fire and Water, made hostile, level 12-13, with no
-- school immunities. Spawned in file 28.
DELETE FROM `creature_template` WHERE `entry` = 9100331;
DROP TEMPORARY TABLE IF EXISTS `tmp_elemental`;
CREATE TEMPORARY TABLE `tmp_elemental` SELECT * FROM `creature_template` WHERE `entry` = 5902;
UPDATE `tmp_elemental` SET `entry` = 9100331, `difficulty_entry_1` = 0, `difficulty_entry_2` = 0, `difficulty_entry_3` = 0,
`KillCredit1` = 0, `KillCredit2` = 0, `name` = 'Crackling Stormling', `subname` = 'Lightning Elemental', `gossip_menu_id` = 0, `npcflag` = 0,
`faction` = 14, `minlevel` = 12, `maxlevel` = 13, `rank` = 0, `HealthModifier` = 1.5, `lootid` = 0,
`pickpocketloot` = 0, `skinloot` = 0, `mingold` = 20, `maxgold` = 60, `CreatureImmunitiesId` = 0, `flags_extra` = 0,
`AIName` = '',
`ScriptName` = '';
INSERT INTO `creature_template` SELECT * FROM `tmp_elemental`;
DROP TEMPORARY TABLE `tmp_elemental`;
DELETE FROM `creature_template_model` WHERE `CreatureID` = 9100331;
INSERT INTO `creature_template_model` (`CreatureID`, `Idx`, `CreatureDisplayID`, `DisplayScale`, `Probability`)
SELECT 9100331, `Idx`, `CreatureDisplayID`, `DisplayScale`, `Probability` FROM `creature_template_model` WHERE `CreatureID` = 5902;
DELETE FROM `creature_template_addon` WHERE `entry` = 9100331;
DELETE FROM `creature_template` WHERE `entry` = 9100332;
DROP TEMPORARY TABLE IF EXISTS `tmp_elemental`;
CREATE TEMPORARY TABLE `tmp_elemental` SELECT * FROM `creature_template` WHERE `entry` = 5893;
UPDATE `tmp_elemental` SET `entry` = 9100332, `difficulty_entry_1` = 0, `difficulty_entry_2` = 0, `difficulty_entry_3` = 0,
`KillCredit1` = 0, `KillCredit2` = 0, `name` = 'Smoldering Emberling', `subname` = 'Fire Elemental', `gossip_menu_id` = 0, `npcflag` = 0,
`faction` = 14, `minlevel` = 12, `maxlevel` = 13, `rank` = 0, `HealthModifier` = 1.5, `lootid` = 0,
`pickpocketloot` = 0, `skinloot` = 0, `mingold` = 20, `maxgold` = 60, `CreatureImmunitiesId` = 0, `flags_extra` = 0,
`AIName` = '',
`ScriptName` = '';
INSERT INTO `creature_template` SELECT * FROM `tmp_elemental`;
DROP TEMPORARY TABLE `tmp_elemental`;
DELETE FROM `creature_template_model` WHERE `CreatureID` = 9100332;
INSERT INTO `creature_template_model` (`CreatureID`, `Idx`, `CreatureDisplayID`, `DisplayScale`, `Probability`)
SELECT 9100332, `Idx`, `CreatureDisplayID`, `DisplayScale`, `Probability` FROM `creature_template_model` WHERE `CreatureID` = 5893;
DELETE FROM `creature_template_addon` WHERE `entry` = 9100332;
DELETE FROM `creature_template` WHERE `entry` = 9100333;
DROP TEMPORARY TABLE IF EXISTS `tmp_elemental`;
CREATE TEMPORARY TABLE `tmp_elemental` SELECT * FROM `creature_template` WHERE `entry` = 5895;
UPDATE `tmp_elemental` SET `entry` = 9100333, `difficulty_entry_1` = 0, `difficulty_entry_2` = 0, `difficulty_entry_3` = 0,
`KillCredit1` = 0, `KillCredit2` = 0, `name` = 'Rimebound Frostling', `subname` = 'Frost Elemental', `gossip_menu_id` = 0, `npcflag` = 0,
`faction` = 14, `minlevel` = 12, `maxlevel` = 13, `rank` = 0, `HealthModifier` = 1.5, `lootid` = 0,
`pickpocketloot` = 0, `skinloot` = 0, `mingold` = 20, `maxgold` = 60, `CreatureImmunitiesId` = 0, `flags_extra` = 0,
`AIName` = '',
`ScriptName` = '';
INSERT INTO `creature_template` SELECT * FROM `tmp_elemental`;
DROP TEMPORARY TABLE `tmp_elemental`;
DELETE FROM `creature_template_model` WHERE `CreatureID` = 9100333;
INSERT INTO `creature_template_model` (`CreatureID`, `Idx`, `CreatureDisplayID`, `DisplayScale`, `Probability`)
SELECT 9100333, `Idx`, `CreatureDisplayID`, `DisplayScale`, `Probability` FROM `creature_template_model` WHERE `CreatureID` = 5895;
DELETE FROM `creature_template_addon` WHERE `entry` = 9100333;

-- 4. The quest (9100431): a copy of quest 9100421 with its rewards cleared, open to every race and class.
DELETE FROM `quest_template` WHERE `ID` = 9100431;
DROP TEMPORARY TABLE IF EXISTS `tmp_elemental`;
CREATE TEMPORARY TABLE `tmp_elemental` SELECT * FROM `quest_template` WHERE `ID` = 9100421;
UPDATE `tmp_elemental` SET `ID` = 9100431, `QuestType` = 2, `QuestLevel` = 12, `MinLevel` = 10, `QuestSortID` = 0,
`AllowableRaces` = 0, `RewardXPDifficulty` = 5, `RewardMoneyDifficulty` = 5, `RewardDisplaySpell` = 0, `RewardSpell` = 0,
`RewardNextQuest` = 0, `StartItem` = 0, `Flags` = 0, `RewardItem1` = 0, `RewardAmount1` = 0,
`RequiredNpcOrGo1` = 9100331, `RequiredNpcOrGoCount1` = 1, `RequiredNpcOrGo2` = 9100332, `RequiredNpcOrGoCount2` = 1,
`RequiredNpcOrGo3` = 9100333, `RequiredNpcOrGoCount3` = 1, `RequiredItemId1` = 0, `RequiredItemCount1` = 0,
`LogTitle` = 'Elemental Attunement',
`LogDescription` = 'Defeat a Crackling Stormling, a Smoldering Emberling and a Rimebound Frostling, then return to an Attunement Keeper.',
`QuestDescription` = 'The elements answer those who prove they can stand against them, $n. Find a Crackling Stormling, a Smoldering Emberling and a Rimebound Frostling, and defeat each one.$B$BDo that, and any Attunement Keeper can attune you to lightning, fire or frost.',
`AreaDescription` = '', `QuestCompletionLog` = 'Return to an Attunement Keeper.';
INSERT INTO `quest_template` SELECT * FROM `tmp_elemental`;
DROP TEMPORARY TABLE `tmp_elemental`;
DELETE FROM `quest_template_addon` WHERE `ID` = 9100431;
DELETE FROM `quest_request_items` WHERE `ID` = 9100431;
INSERT INTO `quest_request_items` (`ID`, `EmoteOnComplete`, `EmoteOnIncomplete`, `CompletionText`) VALUES
(9100431, 1, 1, 'Have you faced all three, $n? Lightning, fire and frost.');
DELETE FROM `quest_offer_reward` WHERE `ID` = 9100431;
INSERT INTO `quest_offer_reward` (`ID`, `Emote1`, `RewardText`) VALUES
(9100431, 1, 'Lightning, fire and frost all know you now. Choose one of them at any Attunement Keeper, and it will answer when you strike.');
-- Given by the auction house keepers; handed in at any Attunement Keeper.
DELETE FROM `creature_queststarter` WHERE `quest` = 9100431;
INSERT INTO `creature_queststarter` (`id`, `quest`) VALUES
(9100322, 9100431);
DELETE FROM `creature_questender` WHERE `quest` = 9100431;
INSERT INTO `creature_questender` (`id`, `quest`) VALUES
(9100320, 9100431),
(9100322, 9100431);
