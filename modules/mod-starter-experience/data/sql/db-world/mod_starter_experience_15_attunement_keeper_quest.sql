-- "The Attunement Keeper": after Prove Your Worth, the zone's Trial Warden sends the player to an Attunement Keeper in
-- the next town to choose their first attunement. Keepers (9100320) now also stand beside the innkeeper in those
-- towns (spawn guids 9100609-9100616), so players can try attunements without going to a capital.
-- One quest per starting zone (9100411-9100418), available once any class's Prove Your Worth is rewarded (the
-- conditions below, one OR group per class). It completes when the player chooses an attunement at any keeper
-- (src/attunements.cpp) and is turned in to any keeper.

-- Keepers give and take quests as well as showing their menu (npcflag 1 gossip + 2 quest giver).
UPDATE `creature_template` SET `npcflag` = 3 WHERE `entry` = 9100320;

DELETE FROM `creature` WHERE `guid` BETWEEN 9100609 AND 9100616 AND `id` = 9100320;
INSERT INTO `creature` (`guid`, `id`, `map`, `spawnMask`, `phaseMask`, `equipment_id`, `position_x`, `position_y`, `position_z`, `orientation`, `spawntimesecs`, `wander_distance`, `MovementType`) VALUES
(9100609, 9100320, 0, 1, 1, 0, -9465.879, 19.044, 57.046, 3.037, 300, 0, 0), -- Goldshire, beside Innkeeper Farley
(9100610, 9100320, 0, 1, 1, 0, -5601.335, -526.91, 399.737, 2.129, 300, 0, 0), -- Kharanos, beside Innkeeper Belm
(9100611, 9100320, 1, 1, 1, 0, 9800.025, 978.903, 1313.98, 4.8, 300, 0, 0), -- Dolanaar, beside Innkeeper Keldamyr
(9100612, 9100320, 530, 1, 1, 0, -4133.687, -12469.615, 44.185, 3.905, 300, 0, 0), -- Azure Watch, beside Caregiver Chellan
(9100613, 9100320, 1, 1, 1, 0, 336.447, -4688.071, 16.541, 4.189, 300, 0, 0), -- Razor Hill, beside Innkeeper Grosk
(9100614, 9100320, 0, 1, 1, 0, 2265.209, 244.984, 34.34, 3.752, 300, 0, 0), -- Brill, beside Innkeeper Renee
(9100615, 9100320, 1, 1, 1, 0, -2363.254, -351.055, -8.874, 5.847, 300, 0, 0), -- Bloodhoof Village, beside Innkeeper Kauth
(9100616, 9100320, 530, 1, 1, 0, 9478.832, -6855.362, 17.425, 1.728, 300, 0, 0); -- Falconwing Square, beside Innkeeper Delaniel

DELETE FROM `quest_template` WHERE `ID` IN (9100411, 9100412, 9100413, 9100414, 9100415, 9100416, 9100417, 9100418);
INSERT INTO `quest_template` (`ID`, `QuestType`, `QuestLevel`, `MinLevel`, `QuestSortID`, `QuestInfoID`, `SuggestedGroupNum`, `AllowableRaces`, `RewardXPDifficulty`, `RewardMoney`, `Flags`, `LogTitle`, `LogDescription`, `QuestDescription`, `AreaDescription`, `QuestCompletionLog`) VALUES
(9100411, 2, 5, 3, 12, 0, 0, 0, 3, 50, 0, 'The Attunement Keeper', 'Speak to the Attunement Keeper at the inn in Goldshire and choose an attunement.', 'You\'ve earned more than a weapon, $n. Proving yourself has awakened something in you: an attunement, waiting to be shaped.$B$BAn Attunement Keeper waits at the inn in Goldshire. Speak with them and choose the power that suits you. You can change your choice any time you visit a keeper, there or in any capital city.', '', 'Return to the Attunement Keeper in Goldshire.'), -- Northshire Valley to Goldshire
(9100412, 2, 5, 3, 1, 0, 0, 0, 3, 50, 0, 'The Attunement Keeper', 'Speak to the Attunement Keeper at the inn in Kharanos and choose an attunement.', 'You\'ve earned more than a weapon, $n. Proving yourself has awakened something in you: an attunement, waiting to be shaped.$B$BAn Attunement Keeper waits at the inn in Kharanos. Speak with them and choose the power that suits you. You can change your choice any time you visit a keeper, there or in any capital city.', '', 'Return to the Attunement Keeper in Kharanos.'), -- Coldridge Valley to Kharanos
(9100413, 2, 5, 3, 141, 0, 0, 0, 3, 50, 0, 'The Attunement Keeper', 'Speak to the Attunement Keeper at the inn in Dolanaar and choose an attunement.', 'You\'ve earned more than a weapon, $n. Proving yourself has awakened something in you: an attunement, waiting to be shaped.$B$BAn Attunement Keeper waits at the inn in Dolanaar. Speak with them and choose the power that suits you. You can change your choice any time you visit a keeper, there or in any capital city.', '', 'Return to the Attunement Keeper in Dolanaar.'), -- Shadowglen to Dolanaar
(9100414, 2, 5, 3, 3524, 0, 0, 0, 3, 50, 0, 'The Attunement Keeper', 'Speak to the Attunement Keeper at the inn in Azure Watch and choose an attunement.', 'You\'ve earned more than a weapon, $n. Proving yourself has awakened something in you: an attunement, waiting to be shaped.$B$BAn Attunement Keeper waits at the inn in Azure Watch. Speak with them and choose the power that suits you. You can change your choice any time you visit a keeper, there or in any capital city.', '', 'Return to the Attunement Keeper in Azure Watch.'), -- Ammen Vale to Azure Watch
(9100415, 2, 5, 3, 14, 0, 0, 0, 3, 50, 0, 'The Attunement Keeper', 'Speak to the Attunement Keeper at the inn in Razor Hill and choose an attunement.', 'You\'ve earned more than a weapon, $n. Proving yourself has awakened something in you: an attunement, waiting to be shaped.$B$BAn Attunement Keeper waits at the inn in Razor Hill. Speak with them and choose the power that suits you. You can change your choice any time you visit a keeper, there or in any capital city.', '', 'Return to the Attunement Keeper in Razor Hill.'), -- Valley of Trials to Razor Hill
(9100416, 2, 5, 3, 85, 0, 0, 0, 3, 50, 0, 'The Attunement Keeper', 'Speak to the Attunement Keeper at the inn in Brill and choose an attunement.', 'You\'ve earned more than a weapon, $n. Proving yourself has awakened something in you: an attunement, waiting to be shaped.$B$BAn Attunement Keeper waits at the inn in Brill. Speak with them and choose the power that suits you. You can change your choice any time you visit a keeper, there or in any capital city.', '', 'Return to the Attunement Keeper in Brill.'), -- Deathknell to Brill
(9100417, 2, 5, 3, 215, 0, 0, 0, 3, 50, 0, 'The Attunement Keeper', 'Speak to the Attunement Keeper at the inn in Bloodhoof Village and choose an attunement.', 'You\'ve earned more than a weapon, $n. Proving yourself has awakened something in you: an attunement, waiting to be shaped.$B$BAn Attunement Keeper waits at the inn in Bloodhoof Village. Speak with them and choose the power that suits you. You can change your choice any time you visit a keeper, there or in any capital city.', '', 'Return to the Attunement Keeper in Bloodhoof Village.'), -- Camp Narache to Bloodhoof Village
(9100418, 2, 5, 3, 3430, 0, 0, 0, 3, 50, 0, 'The Attunement Keeper', 'Speak to the Attunement Keeper at the inn in Falconwing Square and choose an attunement.', 'You\'ve earned more than a weapon, $n. Proving yourself has awakened something in you: an attunement, waiting to be shaped.$B$BAn Attunement Keeper waits at the inn in Falconwing Square. Speak with them and choose the power that suits you. You can change your choice any time you visit a keeper, there or in any capital city.', '', 'Return to the Attunement Keeper in Falconwing Square.'); -- Sunstrider Isle to Falconwing Square

-- SpecialFlags 2: completed by the script when the player chooses an attunement.
DELETE FROM `quest_template_addon` WHERE `ID` IN (9100411, 9100412, 9100413, 9100414, 9100415, 9100416, 9100417, 9100418);
INSERT INTO `quest_template_addon` (`ID`, `SpecialFlags`) VALUES
(9100411, 2),
(9100412, 2),
(9100413, 2),
(9100414, 2),
(9100415, 2),
(9100416, 2),
(9100417, 2),
(9100418, 2);

DELETE FROM `quest_request_items` WHERE `ID` IN (9100411, 9100412, 9100413, 9100414, 9100415, 9100416, 9100417, 9100418);
INSERT INTO `quest_request_items` (`ID`, `EmoteOnComplete`, `EmoteOnIncomplete`, `CompletionText`) VALUES
(9100411, 1, 1, 'Have you chosen yet, $n? Pick the attunement that suits you from my list, then speak to me again.'),
(9100412, 1, 1, 'Have you chosen yet, $n? Pick the attunement that suits you from my list, then speak to me again.'),
(9100413, 1, 1, 'Have you chosen yet, $n? Pick the attunement that suits you from my list, then speak to me again.'),
(9100414, 1, 1, 'Have you chosen yet, $n? Pick the attunement that suits you from my list, then speak to me again.'),
(9100415, 1, 1, 'Have you chosen yet, $n? Pick the attunement that suits you from my list, then speak to me again.'),
(9100416, 1, 1, 'Have you chosen yet, $n? Pick the attunement that suits you from my list, then speak to me again.'),
(9100417, 1, 1, 'Have you chosen yet, $n? Pick the attunement that suits you from my list, then speak to me again.'),
(9100418, 1, 1, 'Have you chosen yet, $n? Pick the attunement that suits you from my list, then speak to me again.');

DELETE FROM `quest_offer_reward` WHERE `ID` IN (9100411, 9100412, 9100413, 9100414, 9100415, 9100416, 9100417, 9100418);
INSERT INTO `quest_offer_reward` (`ID`, `Emote1`, `RewardText`) VALUES
(9100411, 1, 'A fine choice. Try it out on the road ahead, and come back to me, or any keeper in the capital cities, whenever you want to change it.'),
(9100412, 1, 'A fine choice. Try it out on the road ahead, and come back to me, or any keeper in the capital cities, whenever you want to change it.'),
(9100413, 1, 'A fine choice. Try it out on the road ahead, and come back to me, or any keeper in the capital cities, whenever you want to change it.'),
(9100414, 1, 'A fine choice. Try it out on the road ahead, and come back to me, or any keeper in the capital cities, whenever you want to change it.'),
(9100415, 1, 'A fine choice. Try it out on the road ahead, and come back to me, or any keeper in the capital cities, whenever you want to change it.'),
(9100416, 1, 'A fine choice. Try it out on the road ahead, and come back to me, or any keeper in the capital cities, whenever you want to change it.'),
(9100417, 1, 'A fine choice. Try it out on the road ahead, and come back to me, or any keeper in the capital cities, whenever you want to change it.'),
(9100418, 1, 'A fine choice. Try it out on the road ahead, and come back to me, or any keeper in the capital cities, whenever you want to change it.');

-- Each zone's Trial Warden starts that zone's quest; any Attunement Keeper ends it.
DELETE FROM `creature_queststarter` WHERE `quest` IN (9100411, 9100412, 9100413, 9100414, 9100415, 9100416, 9100417, 9100418);
INSERT INTO `creature_queststarter` (`id`, `quest`) VALUES
(9100311, 9100411),
(9100312, 9100412),
(9100313, 9100413),
(9100314, 9100414),
(9100315, 9100415),
(9100316, 9100416),
(9100317, 9100417),
(9100318, 9100418);
DELETE FROM `creature_questender` WHERE `quest` IN (9100411, 9100412, 9100413, 9100414, 9100415, 9100416, 9100417, 9100418);
INSERT INTO `creature_questender` (`id`, `quest`) VALUES
(9100320, 9100411),
(9100320, 9100412),
(9100320, 9100413),
(9100320, 9100414),
(9100320, 9100415),
(9100320, 9100416),
(9100320, 9100417),
(9100320, 9100418);

-- Available once any Prove Your Worth (9100401-9100409) is rewarded: one ElseGroup per class quest, so any one counts.
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId` = 19 AND `SourceEntry` IN (9100411, 9100412, 9100413, 9100414, 9100415, 9100416, 9100417, 9100418);
INSERT INTO `conditions` (`SourceTypeOrReferenceId`, `SourceGroup`, `SourceEntry`, `SourceId`, `ElseGroup`, `ConditionTypeOrReference`, `ConditionTarget`, `ConditionValue1`, `ConditionValue2`, `ConditionValue3`, `NegativeCondition`, `ErrorType`, `ErrorTextId`, `ScriptName`, `Comment`) VALUES
(19, 0, 9100411, 0, 0, 8, 0, 9100401, 0, 0, 0, 0, 0, '', 'The Attunement Keeper: available after Prove Your Worth (9100401)'),
(19, 0, 9100411, 0, 1, 8, 0, 9100402, 0, 0, 0, 0, 0, '', 'The Attunement Keeper: available after Prove Your Worth (9100402)'),
(19, 0, 9100411, 0, 2, 8, 0, 9100403, 0, 0, 0, 0, 0, '', 'The Attunement Keeper: available after Prove Your Worth (9100403)'),
(19, 0, 9100411, 0, 3, 8, 0, 9100404, 0, 0, 0, 0, 0, '', 'The Attunement Keeper: available after Prove Your Worth (9100404)'),
(19, 0, 9100411, 0, 4, 8, 0, 9100405, 0, 0, 0, 0, 0, '', 'The Attunement Keeper: available after Prove Your Worth (9100405)'),
(19, 0, 9100411, 0, 5, 8, 0, 9100406, 0, 0, 0, 0, 0, '', 'The Attunement Keeper: available after Prove Your Worth (9100406)'),
(19, 0, 9100411, 0, 6, 8, 0, 9100407, 0, 0, 0, 0, 0, '', 'The Attunement Keeper: available after Prove Your Worth (9100407)'),
(19, 0, 9100411, 0, 7, 8, 0, 9100408, 0, 0, 0, 0, 0, '', 'The Attunement Keeper: available after Prove Your Worth (9100408)'),
(19, 0, 9100411, 0, 8, 8, 0, 9100409, 0, 0, 0, 0, 0, '', 'The Attunement Keeper: available after Prove Your Worth (9100409)'),
(19, 0, 9100412, 0, 0, 8, 0, 9100401, 0, 0, 0, 0, 0, '', 'The Attunement Keeper: available after Prove Your Worth (9100401)'),
(19, 0, 9100412, 0, 1, 8, 0, 9100402, 0, 0, 0, 0, 0, '', 'The Attunement Keeper: available after Prove Your Worth (9100402)'),
(19, 0, 9100412, 0, 2, 8, 0, 9100403, 0, 0, 0, 0, 0, '', 'The Attunement Keeper: available after Prove Your Worth (9100403)'),
(19, 0, 9100412, 0, 3, 8, 0, 9100404, 0, 0, 0, 0, 0, '', 'The Attunement Keeper: available after Prove Your Worth (9100404)'),
(19, 0, 9100412, 0, 4, 8, 0, 9100405, 0, 0, 0, 0, 0, '', 'The Attunement Keeper: available after Prove Your Worth (9100405)'),
(19, 0, 9100412, 0, 5, 8, 0, 9100406, 0, 0, 0, 0, 0, '', 'The Attunement Keeper: available after Prove Your Worth (9100406)'),
(19, 0, 9100412, 0, 6, 8, 0, 9100407, 0, 0, 0, 0, 0, '', 'The Attunement Keeper: available after Prove Your Worth (9100407)'),
(19, 0, 9100412, 0, 7, 8, 0, 9100408, 0, 0, 0, 0, 0, '', 'The Attunement Keeper: available after Prove Your Worth (9100408)'),
(19, 0, 9100412, 0, 8, 8, 0, 9100409, 0, 0, 0, 0, 0, '', 'The Attunement Keeper: available after Prove Your Worth (9100409)'),
(19, 0, 9100413, 0, 0, 8, 0, 9100401, 0, 0, 0, 0, 0, '', 'The Attunement Keeper: available after Prove Your Worth (9100401)'),
(19, 0, 9100413, 0, 1, 8, 0, 9100402, 0, 0, 0, 0, 0, '', 'The Attunement Keeper: available after Prove Your Worth (9100402)'),
(19, 0, 9100413, 0, 2, 8, 0, 9100403, 0, 0, 0, 0, 0, '', 'The Attunement Keeper: available after Prove Your Worth (9100403)'),
(19, 0, 9100413, 0, 3, 8, 0, 9100404, 0, 0, 0, 0, 0, '', 'The Attunement Keeper: available after Prove Your Worth (9100404)'),
(19, 0, 9100413, 0, 4, 8, 0, 9100405, 0, 0, 0, 0, 0, '', 'The Attunement Keeper: available after Prove Your Worth (9100405)'),
(19, 0, 9100413, 0, 5, 8, 0, 9100406, 0, 0, 0, 0, 0, '', 'The Attunement Keeper: available after Prove Your Worth (9100406)'),
(19, 0, 9100413, 0, 6, 8, 0, 9100407, 0, 0, 0, 0, 0, '', 'The Attunement Keeper: available after Prove Your Worth (9100407)'),
(19, 0, 9100413, 0, 7, 8, 0, 9100408, 0, 0, 0, 0, 0, '', 'The Attunement Keeper: available after Prove Your Worth (9100408)'),
(19, 0, 9100413, 0, 8, 8, 0, 9100409, 0, 0, 0, 0, 0, '', 'The Attunement Keeper: available after Prove Your Worth (9100409)'),
(19, 0, 9100414, 0, 0, 8, 0, 9100401, 0, 0, 0, 0, 0, '', 'The Attunement Keeper: available after Prove Your Worth (9100401)'),
(19, 0, 9100414, 0, 1, 8, 0, 9100402, 0, 0, 0, 0, 0, '', 'The Attunement Keeper: available after Prove Your Worth (9100402)'),
(19, 0, 9100414, 0, 2, 8, 0, 9100403, 0, 0, 0, 0, 0, '', 'The Attunement Keeper: available after Prove Your Worth (9100403)'),
(19, 0, 9100414, 0, 3, 8, 0, 9100404, 0, 0, 0, 0, 0, '', 'The Attunement Keeper: available after Prove Your Worth (9100404)'),
(19, 0, 9100414, 0, 4, 8, 0, 9100405, 0, 0, 0, 0, 0, '', 'The Attunement Keeper: available after Prove Your Worth (9100405)'),
(19, 0, 9100414, 0, 5, 8, 0, 9100406, 0, 0, 0, 0, 0, '', 'The Attunement Keeper: available after Prove Your Worth (9100406)'),
(19, 0, 9100414, 0, 6, 8, 0, 9100407, 0, 0, 0, 0, 0, '', 'The Attunement Keeper: available after Prove Your Worth (9100407)'),
(19, 0, 9100414, 0, 7, 8, 0, 9100408, 0, 0, 0, 0, 0, '', 'The Attunement Keeper: available after Prove Your Worth (9100408)'),
(19, 0, 9100414, 0, 8, 8, 0, 9100409, 0, 0, 0, 0, 0, '', 'The Attunement Keeper: available after Prove Your Worth (9100409)'),
(19, 0, 9100415, 0, 0, 8, 0, 9100401, 0, 0, 0, 0, 0, '', 'The Attunement Keeper: available after Prove Your Worth (9100401)'),
(19, 0, 9100415, 0, 1, 8, 0, 9100402, 0, 0, 0, 0, 0, '', 'The Attunement Keeper: available after Prove Your Worth (9100402)'),
(19, 0, 9100415, 0, 2, 8, 0, 9100403, 0, 0, 0, 0, 0, '', 'The Attunement Keeper: available after Prove Your Worth (9100403)'),
(19, 0, 9100415, 0, 3, 8, 0, 9100404, 0, 0, 0, 0, 0, '', 'The Attunement Keeper: available after Prove Your Worth (9100404)'),
(19, 0, 9100415, 0, 4, 8, 0, 9100405, 0, 0, 0, 0, 0, '', 'The Attunement Keeper: available after Prove Your Worth (9100405)'),
(19, 0, 9100415, 0, 5, 8, 0, 9100406, 0, 0, 0, 0, 0, '', 'The Attunement Keeper: available after Prove Your Worth (9100406)'),
(19, 0, 9100415, 0, 6, 8, 0, 9100407, 0, 0, 0, 0, 0, '', 'The Attunement Keeper: available after Prove Your Worth (9100407)'),
(19, 0, 9100415, 0, 7, 8, 0, 9100408, 0, 0, 0, 0, 0, '', 'The Attunement Keeper: available after Prove Your Worth (9100408)'),
(19, 0, 9100415, 0, 8, 8, 0, 9100409, 0, 0, 0, 0, 0, '', 'The Attunement Keeper: available after Prove Your Worth (9100409)'),
(19, 0, 9100416, 0, 0, 8, 0, 9100401, 0, 0, 0, 0, 0, '', 'The Attunement Keeper: available after Prove Your Worth (9100401)'),
(19, 0, 9100416, 0, 1, 8, 0, 9100402, 0, 0, 0, 0, 0, '', 'The Attunement Keeper: available after Prove Your Worth (9100402)'),
(19, 0, 9100416, 0, 2, 8, 0, 9100403, 0, 0, 0, 0, 0, '', 'The Attunement Keeper: available after Prove Your Worth (9100403)'),
(19, 0, 9100416, 0, 3, 8, 0, 9100404, 0, 0, 0, 0, 0, '', 'The Attunement Keeper: available after Prove Your Worth (9100404)'),
(19, 0, 9100416, 0, 4, 8, 0, 9100405, 0, 0, 0, 0, 0, '', 'The Attunement Keeper: available after Prove Your Worth (9100405)'),
(19, 0, 9100416, 0, 5, 8, 0, 9100406, 0, 0, 0, 0, 0, '', 'The Attunement Keeper: available after Prove Your Worth (9100406)'),
(19, 0, 9100416, 0, 6, 8, 0, 9100407, 0, 0, 0, 0, 0, '', 'The Attunement Keeper: available after Prove Your Worth (9100407)'),
(19, 0, 9100416, 0, 7, 8, 0, 9100408, 0, 0, 0, 0, 0, '', 'The Attunement Keeper: available after Prove Your Worth (9100408)'),
(19, 0, 9100416, 0, 8, 8, 0, 9100409, 0, 0, 0, 0, 0, '', 'The Attunement Keeper: available after Prove Your Worth (9100409)'),
(19, 0, 9100417, 0, 0, 8, 0, 9100401, 0, 0, 0, 0, 0, '', 'The Attunement Keeper: available after Prove Your Worth (9100401)'),
(19, 0, 9100417, 0, 1, 8, 0, 9100402, 0, 0, 0, 0, 0, '', 'The Attunement Keeper: available after Prove Your Worth (9100402)'),
(19, 0, 9100417, 0, 2, 8, 0, 9100403, 0, 0, 0, 0, 0, '', 'The Attunement Keeper: available after Prove Your Worth (9100403)'),
(19, 0, 9100417, 0, 3, 8, 0, 9100404, 0, 0, 0, 0, 0, '', 'The Attunement Keeper: available after Prove Your Worth (9100404)'),
(19, 0, 9100417, 0, 4, 8, 0, 9100405, 0, 0, 0, 0, 0, '', 'The Attunement Keeper: available after Prove Your Worth (9100405)'),
(19, 0, 9100417, 0, 5, 8, 0, 9100406, 0, 0, 0, 0, 0, '', 'The Attunement Keeper: available after Prove Your Worth (9100406)'),
(19, 0, 9100417, 0, 6, 8, 0, 9100407, 0, 0, 0, 0, 0, '', 'The Attunement Keeper: available after Prove Your Worth (9100407)'),
(19, 0, 9100417, 0, 7, 8, 0, 9100408, 0, 0, 0, 0, 0, '', 'The Attunement Keeper: available after Prove Your Worth (9100408)'),
(19, 0, 9100417, 0, 8, 8, 0, 9100409, 0, 0, 0, 0, 0, '', 'The Attunement Keeper: available after Prove Your Worth (9100409)'),
(19, 0, 9100418, 0, 0, 8, 0, 9100401, 0, 0, 0, 0, 0, '', 'The Attunement Keeper: available after Prove Your Worth (9100401)'),
(19, 0, 9100418, 0, 1, 8, 0, 9100402, 0, 0, 0, 0, 0, '', 'The Attunement Keeper: available after Prove Your Worth (9100402)'),
(19, 0, 9100418, 0, 2, 8, 0, 9100403, 0, 0, 0, 0, 0, '', 'The Attunement Keeper: available after Prove Your Worth (9100403)'),
(19, 0, 9100418, 0, 3, 8, 0, 9100404, 0, 0, 0, 0, 0, '', 'The Attunement Keeper: available after Prove Your Worth (9100404)'),
(19, 0, 9100418, 0, 4, 8, 0, 9100405, 0, 0, 0, 0, 0, '', 'The Attunement Keeper: available after Prove Your Worth (9100405)'),
(19, 0, 9100418, 0, 5, 8, 0, 9100406, 0, 0, 0, 0, 0, '', 'The Attunement Keeper: available after Prove Your Worth (9100406)'),
(19, 0, 9100418, 0, 6, 8, 0, 9100407, 0, 0, 0, 0, 0, '', 'The Attunement Keeper: available after Prove Your Worth (9100407)'),
(19, 0, 9100418, 0, 7, 8, 0, 9100408, 0, 0, 0, 0, 0, '', 'The Attunement Keeper: available after Prove Your Worth (9100408)'),
(19, 0, 9100418, 0, 8, 8, 0, 9100409, 0, 0, 0, 0, 0, '', 'The Attunement Keeper: available after Prove Your Worth (9100409)');
