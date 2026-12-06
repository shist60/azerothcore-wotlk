-- Elemental Attunement (9100431) had no quest log category (QuestSortID 0), which the game shows as "Missing header!
-- (quest designers)". It now goes under a new "Attunements" header: quest sort 500, added here for the server and in
-- the client's QuestSort.dbc (patch-y.MPQ / patch-enUS-y.MPQ). A negative QuestSortID means a category, not a zone.
DELETE FROM `questsort_dbc` WHERE `ID` = 500;
INSERT INTO `questsort_dbc` VALUES
(500, 'Attunements', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', 16712190);
UPDATE `quest_template` SET `QuestSortID` = -500 WHERE `ID` = 9100431;
