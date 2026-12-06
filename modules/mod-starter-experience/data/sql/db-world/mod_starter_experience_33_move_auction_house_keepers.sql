-- Auction house Attunement Keepers (spawns 9100617-9100624 from file 27) at the spots chosen in game with .npc move,
-- and the Elemental Attunement hand-in markers (file 28, markers 15-22) moved to match.
-- The server already has these positions (.npc move saves them); this file keeps a fresh database in step.
UPDATE `creature` SET `map` = 0, `position_x` = -8828.255, `position_y` = 649.438, `position_z` = 94.898, `orientation` = 5.233 WHERE `guid` = 9100617; -- Stormwind
UPDATE `creature` SET `map` = 0, `position_x` = -4938.816, `position_y` = -916.513, `position_z` = 501.659, `orientation` = 5.328 WHERE `guid` = 9100618; -- Ironforge
UPDATE `creature` SET `map` = 1, `position_x` = 9857.323, `position_y` = 2285.956, `position_z` = 1325.963, `orientation` = 4.781 WHERE `guid` = 9100619; -- Darnassus
UPDATE `creature` SET `map` = 530, `position_x` = -4024.448, `position_y` = -11730.921, `position_z` = -151.822, `orientation` = 0.436 WHERE `guid` = 9100620; -- The Exodar (unchanged)
UPDATE `creature` SET `map` = 1, `position_x` = 1659.949, `position_y` = -4428.55, `position_z` = 17.397, `orientation` = 2.182 WHERE `guid` = 9100621; -- Orgrimmar
UPDATE `creature` SET `map` = 0, `position_x` = 1595.481, `position_y` = 212.533, `position_z` = -55.578, `orientation` = 1.545 WHERE `guid` = 9100622; -- Undercity
UPDATE `creature` SET `map` = 1, `position_x` = -1245.743, `position_y` = 76.47, `position_z` = 128.512, `orientation` = 5.362 WHERE `guid` = 9100623; -- Thunder Bluff
UPDATE `creature` SET `map` = 530, `position_x` = 9686.692, `position_y` = -7446.354, `position_z` = 13.604, `orientation` = 1.517 WHERE `guid` = 9100624; -- Silvermoon City

UPDATE `quest_poi_points` SET `X` = -8828, `Y` = 649 WHERE `QuestID` = 9100431 AND `Idx1` = 15 AND `Idx2` = 0; -- Stormwind
UPDATE `quest_poi_points` SET `X` = -4939, `Y` = -917 WHERE `QuestID` = 9100431 AND `Idx1` = 16 AND `Idx2` = 0; -- Ironforge
UPDATE `quest_poi_points` SET `X` = 9857, `Y` = 2286 WHERE `QuestID` = 9100431 AND `Idx1` = 17 AND `Idx2` = 0; -- Darnassus
UPDATE `quest_poi_points` SET `X` = -4024, `Y` = -11731 WHERE `QuestID` = 9100431 AND `Idx1` = 18 AND `Idx2` = 0; -- The Exodar (unchanged)
UPDATE `quest_poi_points` SET `X` = 1660, `Y` = -4429 WHERE `QuestID` = 9100431 AND `Idx1` = 19 AND `Idx2` = 0; -- Orgrimmar
UPDATE `quest_poi_points` SET `X` = 1595, `Y` = 213 WHERE `QuestID` = 9100431 AND `Idx1` = 20 AND `Idx2` = 0; -- Undercity
UPDATE `quest_poi_points` SET `X` = -1246, `Y` = 76 WHERE `QuestID` = 9100431 AND `Idx1` = 21 AND `Idx2` = 0; -- Thunder Bluff
UPDATE `quest_poi_points` SET `X` = 9687, `Y` = -7446 WHERE `QuestID` = 9100431 AND `Idx1` = 22 AND `Idx2` = 0; -- Silvermoon City
