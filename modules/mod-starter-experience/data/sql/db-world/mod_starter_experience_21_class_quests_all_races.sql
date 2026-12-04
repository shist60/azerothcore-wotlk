-- Class quests for the new race/class pairs from file 20.
-- Abilities like Bear Form, Redemption, Voidwalker, pet taming and the shaman totems only come from class quests, and
-- each quest version is limited to certain races. This file adds the new races to one version per ability, on
-- their own faction and as close to their starting area as possible. The original races are unchanged.
-- Shamans need their Earth Totem at level 4, too early to travel, so the five starting areas whose race had no
-- shamans get a local replica of Call of Earth from a Spirit of Earth beside their Shaman Trainer.

-- 1. Quest versions opened to the new races (AllowableRaces bits added; running this again changes nothing).
--   Shaman, Call of Water (Water Totem, level 20): Human, Dwarf, Night Elf, Gnome use the version from Farseer Nobundo
--   Shaman, Call of Air (Air Totem, level 30): Human, Dwarf, Night Elf, Gnome use the version from Farseer Nobundo
--   Hunter, Taming the Beast (level 10): Human, Gnome use the version from Grif Wildheart
--   Hunter, Taming the Beast (level 10): Undead use the version from Lieutenant Dawnrunner
--   Hunter, Training the Beast (level 10): Human, Gnome use the version from Grif Wildheart
--   Hunter, Training the Beast (level 10): Undead use the version from Lieutenant Dawnrunner
--   Warlock, The Binding: Voidwalker (level 10): Tauren, Troll use the version from Gan'rul Bloodeye
--   Druid, Body and Heart: Bear Form (level 10): Human, Dwarf, Gnome, Draenei use the version from Mathrengyl Bearwalker
--   Druid, Body and Heart: Bear Form (level 10): Orc, Undead, Troll, Blood Elf use the version from Turak Runetotem
--   Paladin, Redemption (level 12): Orc, Undead, Tauren, Troll use the version from Knight-Lord Bloodvalor
--   Paladin, Redemption (level 12): Night Elf use the version from Jol
--   Paladin, Redemption (level 12): Gnome use the version from Tiza Battleforge
--   Paladin, Charger (level 60): Orc, Undead, Tauren, Troll use the version from Knight-Lord Bloodvalor
--   Paladin, Charger (level 60): Night Elf, Gnome use the version from Lord Grayson Shadowbreaker
--   Warlock, Dreadsteed of Xoroth (level 60): Dwarf, Night Elf, Tauren, Troll, Draenei
--   Paladin, Redemption: Gnomes also get the Dwarf breadcrumbs (1646, 2997, 2999, 3000), because quest 1647 needs 1646
UPDATE `quest_template` SET `AllowableRaces` = `AllowableRaces` | 160 WHERE `ID` = 1501 AND `AllowableRaces` <> 0; -- Creature of the Void
UPDATE `quest_template` SET `AllowableRaces` = `AllowableRaces` | 160 WHERE `ID` = 1504 AND `AllowableRaces` <> 0; -- The Binding
UPDATE `quest_template` SET `AllowableRaces` = `AllowableRaces` | 64 WHERE `ID` = 1646 AND `AllowableRaces` <> 0; -- The Tome of Divinity
UPDATE `quest_template` SET `AllowableRaces` = `AllowableRaces` | 64 WHERE `ID` = 1647 AND `AllowableRaces` <> 0; -- The Tome of Divinity
UPDATE `quest_template` SET `AllowableRaces` = `AllowableRaces` | 64 WHERE `ID` = 1648 AND `AllowableRaces` <> 0; -- The Tome of Divinity
UPDATE `quest_template` SET `AllowableRaces` = `AllowableRaces` | 64 WHERE `ID` = 1778 AND `AllowableRaces` <> 0; -- The Tome of Divinity
UPDATE `quest_template` SET `AllowableRaces` = `AllowableRaces` | 64 WHERE `ID` = 1779 AND `AllowableRaces` <> 0; -- The Tome of Divinity
UPDATE `quest_template` SET `AllowableRaces` = `AllowableRaces` | 64 WHERE `ID` = 1783 AND `AllowableRaces` <> 0; -- The Tome of Divinity
UPDATE `quest_template` SET `AllowableRaces` = `AllowableRaces` | 64 WHERE `ID` = 1784 AND `AllowableRaces` <> 0; -- The Tome of Divinity
UPDATE `quest_template` SET `AllowableRaces` = `AllowableRaces` | 64 WHERE `ID` = 1785 AND `AllowableRaces` <> 0; -- The Tome of Divinity
UPDATE `quest_template` SET `AllowableRaces` = `AllowableRaces` | 64 WHERE `ID` = 2997 AND `AllowableRaces` <> 0; -- Tome of Divinity
UPDATE `quest_template` SET `AllowableRaces` = `AllowableRaces` | 64 WHERE `ID` = 2999 AND `AllowableRaces` <> 0; -- Tome of Divinity
UPDATE `quest_template` SET `AllowableRaces` = `AllowableRaces` | 64 WHERE `ID` = 3000 AND `AllowableRaces` <> 0; -- Tome of Divinity
UPDATE `quest_template` SET `AllowableRaces` = `AllowableRaces` | 1093 WHERE `ID` = 5921 AND `AllowableRaces` <> 0; -- Moonglade
UPDATE `quest_template` SET `AllowableRaces` = `AllowableRaces` | 658 WHERE `ID` = 5922 AND `AllowableRaces` <> 0; -- Moonglade
UPDATE `quest_template` SET `AllowableRaces` = `AllowableRaces` | 1093 WHERE `ID` = 5929 AND `AllowableRaces` <> 0; -- Great Bear Spirit
UPDATE `quest_template` SET `AllowableRaces` = `AllowableRaces` | 658 WHERE `ID` = 5930 AND `AllowableRaces` <> 0; -- Great Bear Spirit
UPDATE `quest_template` SET `AllowableRaces` = `AllowableRaces` | 1093 WHERE `ID` = 5931 AND `AllowableRaces` <> 0; -- Back to Darnassus
UPDATE `quest_template` SET `AllowableRaces` = `AllowableRaces` | 658 WHERE `ID` = 5932 AND `AllowableRaces` <> 0; -- Back to Thunder Bluff
UPDATE `quest_template` SET `AllowableRaces` = `AllowableRaces` | 1093 WHERE `ID` = 6001 AND `AllowableRaces` <> 0; -- Body and Heart
UPDATE `quest_template` SET `AllowableRaces` = `AllowableRaces` | 658 WHERE `ID` = 6002 AND `AllowableRaces` <> 0; -- Body and Heart
UPDATE `quest_template` SET `AllowableRaces` = `AllowableRaces` | 65 WHERE `ID` = 6064 AND `AllowableRaces` <> 0; -- Taming the Beast
UPDATE `quest_template` SET `AllowableRaces` = `AllowableRaces` | 65 WHERE `ID` = 6084 AND `AllowableRaces` <> 0; -- Taming the Beast
UPDATE `quest_template` SET `AllowableRaces` = `AllowableRaces` | 65 WHERE `ID` = 6085 AND `AllowableRaces` <> 0; -- Taming the Beast
UPDATE `quest_template` SET `AllowableRaces` = `AllowableRaces` | 65 WHERE `ID` = 6086 AND `AllowableRaces` <> 0; -- Training the Beast
UPDATE `quest_template` SET `AllowableRaces` = `AllowableRaces` | 1196 WHERE `ID` = 7629 AND `AllowableRaces` <> 0; -- Imp Delivery
UPDATE `quest_template` SET `AllowableRaces` = `AllowableRaces` | 1196 WHERE `ID` = 7631 AND `AllowableRaces` <> 0; -- Dreadsteed of Xoroth
UPDATE `quest_template` SET `AllowableRaces` = `AllowableRaces` | 72 WHERE `ID` = 7637 AND `AllowableRaces` <> 0; -- Emphasis on Sacrifice
UPDATE `quest_template` SET `AllowableRaces` = `AllowableRaces` | 72 WHERE `ID` = 7639 AND `AllowableRaces` <> 0; -- To Show Due Judgment
UPDATE `quest_template` SET `AllowableRaces` = `AllowableRaces` | 72 WHERE `ID` = 7640 AND `AllowableRaces` <> 0; -- Exorcising Terrordale
UPDATE `quest_template` SET `AllowableRaces` = `AllowableRaces` | 72 WHERE `ID` = 7641 AND `AllowableRaces` <> 0; -- The Work of Grimand Elmore
UPDATE `quest_template` SET `AllowableRaces` = `AllowableRaces` | 72 WHERE `ID` = 7642 AND `AllowableRaces` <> 0; -- Collection of Goods
UPDATE `quest_template` SET `AllowableRaces` = `AllowableRaces` | 72 WHERE `ID` = 7643 AND `AllowableRaces` <> 0; -- Ancient Equine Spirit
UPDATE `quest_template` SET `AllowableRaces` = `AllowableRaces` | 72 WHERE `ID` = 7644 AND `AllowableRaces` <> 0; -- Blessed Arcanite Barding
UPDATE `quest_template` SET `AllowableRaces` = `AllowableRaces` | 72 WHERE `ID` = 7646 AND `AllowableRaces` <> 0; -- The Divination Scryer
UPDATE `quest_template` SET `AllowableRaces` = `AllowableRaces` | 72 WHERE `ID` = 7647 AND `AllowableRaces` <> 0; -- Judgment and Redemption
UPDATE `quest_template` SET `AllowableRaces` = `AllowableRaces` | 72 WHERE `ID` = 7648 AND `AllowableRaces` <> 0; -- Grimand's Finest Work
UPDATE `quest_template` SET `AllowableRaces` = `AllowableRaces` | 16 WHERE `ID` = 9484 AND `AllowableRaces` <> 0; -- Taming the Beast
UPDATE `quest_template` SET `AllowableRaces` = `AllowableRaces` | 16 WHERE `ID` = 9485 AND `AllowableRaces` <> 0; -- Taming the Beast
UPDATE `quest_template` SET `AllowableRaces` = `AllowableRaces` | 16 WHERE `ID` = 9486 AND `AllowableRaces` <> 0; -- Taming the Beast
UPDATE `quest_template` SET `AllowableRaces` = `AllowableRaces` | 77 WHERE `ID` = 9501 AND `AllowableRaces` <> 0; -- Call of Water
UPDATE `quest_template` SET `AllowableRaces` = `AllowableRaces` | 77 WHERE `ID` = 9503 AND `AllowableRaces` <> 0; -- Call of Water
UPDATE `quest_template` SET `AllowableRaces` = `AllowableRaces` | 77 WHERE `ID` = 9504 AND `AllowableRaces` <> 0; -- Call of Water
UPDATE `quest_template` SET `AllowableRaces` = `AllowableRaces` | 77 WHERE `ID` = 9508 AND `AllowableRaces` <> 0; -- Call of Water
UPDATE `quest_template` SET `AllowableRaces` = `AllowableRaces` | 77 WHERE `ID` = 9509 AND `AllowableRaces` <> 0; -- Call of Water
UPDATE `quest_template` SET `AllowableRaces` = `AllowableRaces` | 77 WHERE `ID` = 9552 AND `AllowableRaces` <> 0; -- Call of Air
UPDATE `quest_template` SET `AllowableRaces` = `AllowableRaces` | 77 WHERE `ID` = 9553 AND `AllowableRaces` <> 0; -- Call of Air
UPDATE `quest_template` SET `AllowableRaces` = `AllowableRaces` | 77 WHERE `ID` = 9554 AND `AllowableRaces` <> 0; -- Call of Air
UPDATE `quest_template` SET `AllowableRaces` = `AllowableRaces` | 8 WHERE `ID` = 9598 AND `AllowableRaces` <> 0; -- Redemption
UPDATE `quest_template` SET `AllowableRaces` = `AllowableRaces` | 8 WHERE `ID` = 9600 AND `AllowableRaces` <> 0; -- Redemption
UPDATE `quest_template` SET `AllowableRaces` = `AllowableRaces` | 16 WHERE `ID` = 9673 AND `AllowableRaces` <> 0; -- Beast Training
UPDATE `quest_template` SET `AllowableRaces` = `AllowableRaces` | 178 WHERE `ID` = 9678 AND `AllowableRaces` <> 0; -- The First Trial
UPDATE `quest_template` SET `AllowableRaces` = `AllowableRaces` | 178 WHERE `ID` = 9681 AND `AllowableRaces` <> 0; -- A Study in Power
UPDATE `quest_template` SET `AllowableRaces` = `AllowableRaces` | 178 WHERE `ID` = 9684 AND `AllowableRaces` <> 0; -- Claiming the Light
UPDATE `quest_template` SET `AllowableRaces` = `AllowableRaces` | 178 WHERE `ID` = 9685 AND `AllowableRaces` <> 0; -- Redeeming the Dead
UPDATE `quest_template` SET `AllowableRaces` = `AllowableRaces` | 178 WHERE `ID` = 9721 AND `AllowableRaces` <> 0; -- A Summons from Lord Solanar
UPDATE `quest_template` SET `AllowableRaces` = `AllowableRaces` | 178 WHERE `ID` = 9722 AND `AllowableRaces` <> 0; -- The Master's Path
UPDATE `quest_template` SET `AllowableRaces` = `AllowableRaces` | 178 WHERE `ID` = 9723 AND `AllowableRaces` <> 0; -- A Gesture of Commitment
UPDATE `quest_template` SET `AllowableRaces` = `AllowableRaces` | 178 WHERE `ID` = 9735 AND `AllowableRaces` <> 0; -- True Masters of the Light
UPDATE `quest_template` SET `AllowableRaces` = `AllowableRaces` | 178 WHERE `ID` = 9736 AND `AllowableRaces` <> 0; -- True Masters of the Light
UPDATE `quest_template` SET `AllowableRaces` = `AllowableRaces` | 178 WHERE `ID` = 9737 AND `AllowableRaces` <> 0; -- True Masters of the Light

-- 2. Spirit of Earth (9100321): a copy of the Spirit of the Vale that only gives quests.
DELETE FROM `creature_template` WHERE `entry` = 9100321;
DROP TEMPORARY TABLE IF EXISTS `tmp_coe`;
CREATE TEMPORARY TABLE `tmp_coe` SELECT * FROM `creature_template` WHERE `entry` = 17087;
UPDATE `tmp_coe` SET `entry` = 9100321, `difficulty_entry_1` = 0, `difficulty_entry_2` = 0, `difficulty_entry_3` = 0,
`KillCredit1` = 0, `KillCredit2` = 0, `name` = 'Spirit of Earth', `subname` = 'Call of Earth', `gossip_menu_id` = 0,
`npcflag` = 2, `faction` = 35, `minlevel` = 10, `maxlevel` = 10, `AIName` = '', `ScriptName` = '';
INSERT INTO `creature_template` SELECT * FROM `tmp_coe`;
DROP TEMPORARY TABLE `tmp_coe`;
DELETE FROM `creature_template_model` WHERE `CreatureID` = 9100321;
INSERT INTO `creature_template_model` (`CreatureID`, `Idx`, `CreatureDisplayID`, `DisplayScale`, `Probability`)
SELECT 9100321, `Idx`, `CreatureDisplayID`, `DisplayScale` * 0.6, `Probability` FROM `creature_template_model` WHERE `CreatureID` = 17087;

-- 3. Call of Earth replicas (9100421-9100425), one per starting area. Copies of the Draenei quest 9451, so they give
-- the same rewards (Earth Totem and the earth totem spells), with a local kill objective instead of the Ammen Vale
-- chain. Each is limited to the races that start there.
DELETE FROM `quest_template` WHERE `ID` BETWEEN 9100421 AND 9100425;
DROP TEMPORARY TABLE IF EXISTS `tmp_coe`;
CREATE TEMPORARY TABLE `tmp_coe` SELECT * FROM `quest_template` WHERE `ID` = 9451;
UPDATE `tmp_coe` SET `ID` = 9100421, `AllowableRaces` = 1, `StartItem` = 0, `RequiredItemId1` = 0, `RequiredItemCount1` = 0,
`RequiredNpcOrGo1` = 38, `RequiredNpcOrGoCount1` = 6, `QuestLevel` = 4, `MinLevel` = 4, `RewardNextQuest` = 0,
`LogDescription` = 'Slay 6 Defias Thugs, then return to the Spirit of Earth in Northshire Valley.',
`QuestDescription` = 'The spirits of earth do not answer a shaman they have not tested, $n. The Defias Thugs here wound this land; they are your test.$B$BSlay 6 of them. When you return, the earth will know you, and I will give you what you need to make your first totem.',
`AreaDescription` = '', `QuestCompletionLog` = 'Return to the Spirit of Earth in Northshire Valley.';
INSERT INTO `quest_template` SELECT * FROM `tmp_coe`;
UPDATE `tmp_coe` SET `ID` = 9100422, `AllowableRaces` = 68, `StartItem` = 0, `RequiredItemId1` = 0, `RequiredItemCount1` = 0,
`RequiredNpcOrGo1` = 724, `RequiredNpcOrGoCount1` = 6, `QuestLevel` = 4, `MinLevel` = 4, `RewardNextQuest` = 0,
`LogDescription` = 'Slay 6 Burly Rockjaw Troggs, then return to the Spirit of Earth in Coldridge Valley.',
`QuestDescription` = 'The spirits of earth do not answer a shaman they have not tested, $n. The Burly Rockjaw Troggs here wound this land; they are your test.$B$BSlay 6 of them. When you return, the earth will know you, and I will give you what you need to make your first totem.',
`AreaDescription` = '', `QuestCompletionLog` = 'Return to the Spirit of Earth in Coldridge Valley.';
INSERT INTO `quest_template` SELECT * FROM `tmp_coe`;
UPDATE `tmp_coe` SET `ID` = 9100423, `AllowableRaces` = 8, `StartItem` = 0, `RequiredItemId1` = 0, `RequiredItemCount1` = 0,
`RequiredNpcOrGo1` = 1988, `RequiredNpcOrGoCount1` = 6, `QuestLevel` = 4, `MinLevel` = 4, `RewardNextQuest` = 0,
`LogDescription` = 'Slay 6 Grell, then return to the Spirit of Earth in Shadowglen.',
`QuestDescription` = 'The spirits of earth do not answer a shaman they have not tested, $n. The Grell here wound this land; they are your test.$B$BSlay 6 of them. When you return, the earth will know you, and I will give you what you need to make your first totem.',
`AreaDescription` = '', `QuestCompletionLog` = 'Return to the Spirit of Earth in Shadowglen.';
INSERT INTO `quest_template` SELECT * FROM `tmp_coe`;
UPDATE `tmp_coe` SET `ID` = 9100424, `AllowableRaces` = 16, `StartItem` = 0, `RequiredItemId1` = 0, `RequiredItemCount1` = 0,
`RequiredNpcOrGo1` = 1890, `RequiredNpcOrGoCount1` = 6, `QuestLevel` = 4, `MinLevel` = 4, `RewardNextQuest` = 0,
`LogDescription` = 'Slay 6 Rattlecage Skeletons, then return to the Spirit of Earth in Deathknell.',
`QuestDescription` = 'The spirits of earth do not answer a shaman they have not tested, $n. The Rattlecage Skeletons here wound this land; they are your test.$B$BSlay 6 of them. When you return, the earth will know you, and I will give you what you need to make your first totem.',
`AreaDescription` = '', `QuestCompletionLog` = 'Return to the Spirit of Earth in Deathknell.';
INSERT INTO `quest_template` SELECT * FROM `tmp_coe`;
UPDATE `tmp_coe` SET `ID` = 9100425, `AllowableRaces` = 512, `StartItem` = 0, `RequiredItemId1` = 0, `RequiredItemCount1` = 0,
`RequiredNpcOrGo1` = 15273, `RequiredNpcOrGoCount1` = 6, `QuestLevel` = 4, `MinLevel` = 4, `RewardNextQuest` = 0,
`LogDescription` = 'Slay 6 Arcane Wraiths, then return to the Spirit of Earth in Sunstrider Isle.',
`QuestDescription` = 'The spirits of earth do not answer a shaman they have not tested, $n. The Arcane Wraiths here wound this land; they are your test.$B$BSlay 6 of them. When you return, the earth will know you, and I will give you what you need to make your first totem.',
`AreaDescription` = '', `QuestCompletionLog` = 'Return to the Spirit of Earth in Sunstrider Isle.';
INSERT INTO `quest_template` SELECT * FROM `tmp_coe`;
DROP TEMPORARY TABLE `tmp_coe`;
DELETE FROM `quest_template_addon` WHERE `ID` BETWEEN 9100421 AND 9100425;
INSERT INTO `quest_template_addon` (`ID`, `AllowableClasses`) VALUES
(9100421, 64),
(9100422, 64),
(9100423, 64),
(9100424, 64),
(9100425, 64);
DELETE FROM `quest_request_items` WHERE `ID` BETWEEN 9100421 AND 9100425;
INSERT INTO `quest_request_items` (`ID`, `EmoteOnComplete`, `EmoteOnIncomplete`, `CompletionText`) VALUES
(9100421, 1, 1, 'The earth is listening, $n. Has the test been met?'),
(9100422, 1, 1, 'The earth is listening, $n. Has the test been met?'),
(9100423, 1, 1, 'The earth is listening, $n. Has the test been met?'),
(9100424, 1, 1, 'The earth is listening, $n. Has the test been met?'),
(9100425, 1, 1, 'The earth is listening, $n. Has the test been met?');
DELETE FROM `quest_offer_reward` WHERE `ID` BETWEEN 9100421 AND 9100425;
INSERT INTO `quest_offer_reward` (`ID`, `Emote1`, `RewardText`) VALUES
(9100421, 1, 'The earth knows you now. Take this piece of it and make your totem; its strength is yours to call on.'),
(9100422, 1, 'The earth knows you now. Take this piece of it and make your totem; its strength is yours to call on.'),
(9100423, 1, 'The earth knows you now. Take this piece of it and make your totem; its strength is yours to call on.'),
(9100424, 1, 'The earth knows you now. Take this piece of it and make your totem; its strength is yours to call on.'),
(9100425, 1, 'The earth knows you now. Take this piece of it and make your totem; its strength is yours to call on.');
DELETE FROM `creature_queststarter` WHERE `id` = 9100321;
INSERT INTO `creature_queststarter` (`id`, `quest`) VALUES
(9100321, 9100421),
(9100321, 9100422),
(9100321, 9100423),
(9100321, 9100424),
(9100321, 9100425);
DELETE FROM `creature_questender` WHERE `id` = 9100321;
INSERT INTO `creature_questender` (`id`, `quest`) VALUES
(9100321, 9100421),
(9100321, 9100422),
(9100321, 9100423),
(9100321, 9100424),
(9100321, 9100425);

-- 4. Spirit of Earth spawns: just behind the Shaman Trainer added in file 20 (guids 9100751-9100755).
DELETE FROM `creature` WHERE `guid` BETWEEN 9100751 AND 9100760;
INSERT INTO `creature` (`guid`, `id`, `map`, `spawnMask`, `phaseMask`, `equipment_id`, `position_x`, `position_y`, `position_z`, `orientation`, `spawntimesecs`, `wander_distance`, `MovementType`) VALUES
(9100751, 9100321, 0, 1, 1, 0, -8943.878, -125.473, 83.72, 3.334, 300, 0, 0), -- Northshire
(9100752, 9100321, 0, 1, 1, 0, -6231.788, 330.417, 382.911, 3.002, 300, 0, 0), -- Coldridge Valley
(9100753, 9100321, 1, 1, 1, 0, 10321.501, 832.007, 1326.48, 2.548, 300, 0, 0), -- Shadowglen
(9100754, 9100321, 0, 1, 1, 0, 1666.788, 1681.113, 120.802, 0.035, 300, 0, 0), -- Deathknell
(9100755, 9100321, 530, 1, 1, 0, 10359.672, -6361.394, 34.115, 2.077, 300, 0, 0); -- Sunstrider Isle
