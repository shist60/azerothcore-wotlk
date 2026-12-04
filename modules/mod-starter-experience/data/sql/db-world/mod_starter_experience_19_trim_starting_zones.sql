-- Plan changes: the starting-zone Copper Veins from file 08 are removed (new characters no longer start with
-- professions; see src/), and attunements are stronger: Swiftness and Precision 10%, Renewal 5%.
DELETE FROM `gameobject` WHERE `guid` BETWEEN 9100201 AND 9100248 AND `id` = 1731;

UPDATE `mod_attunement` SET `Value` = 10, `Description` = '10% haste: faster attacks and spell casting.' WHERE `ID` = 1;
UPDATE `mod_attunement` SET `Value` = 10, `Description` = '10% critical strike chance with attacks and spells.'
WHERE `ID` = 2;
UPDATE `mod_attunement` SET `Value` = 5,
`Description` = 'Restores 5% of your maximum health and mana every 5 seconds.' WHERE `ID` = 3;
