-- Remove single-school immunities, so a Fireball can hurt a Fire Elemental, Frostbolt a Water Elemental, and so on.
-- About 250 creatures: mostly elementals (fire, earth/nature, water/frost, arcane), plus some infernals, giants,
-- dragonkin and named mobs.
-- Kept as they are:
--   * Bosses (rank 3), whose immunities are part of the fight: Ragnaros, Baron Geddon, Nefarian, the Emerald dragons,
--     Azuregos, the Twin Emperors and so on.
--   * Immunities to several schools at once or to physical damage, which mark special creatures (for example
--     ones meant to be killed a particular way).
--   * Immunities to mechanics such as stun or fear, which are separate from school immunities.
-- Each affected immunity profile in creature_immunities gets a copy without the school immunity (ID + 9100000), and
-- non-boss creatures are pointed at the copy. Bosses sharing a profile keep the original.
-- To undo: point creatures back with
--   UPDATE creature_template SET CreatureImmunitiesId = CreatureImmunitiesId - 9100000
--   WHERE CreatureImmunitiesId BETWEEN 9099000 AND 9102999;

DROP TEMPORARY TABLE IF EXISTS `tmp_immunities`;
CREATE TEMPORARY TABLE `tmp_immunities` SELECT * FROM `creature_immunities`
WHERE `SchoolMask` IN (2, 4, 8, 16, 32, 64) AND `ID` < 9099000;
UPDATE `tmp_immunities` SET `ID` = `ID` + 9100000, `SchoolMask` = 0;
REPLACE INTO `creature_immunities` SELECT * FROM `tmp_immunities`;
DROP TEMPORARY TABLE `tmp_immunities`;

UPDATE `creature_template` AS `ct`
JOIN `creature_immunities` AS `ci` ON `ci`.`ID` = `ct`.`CreatureImmunitiesId`
SET `ct`.`CreatureImmunitiesId` = `ci`.`ID` + 9100000
WHERE `ci`.`SchoolMask` IN (2, 4, 8, 16, 32, 64) AND `ci`.`ID` < 9099000 AND `ct`.`rank` <> 3;
