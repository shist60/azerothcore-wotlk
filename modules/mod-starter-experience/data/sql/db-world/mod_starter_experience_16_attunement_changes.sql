-- Attunement changes: Hunter's Marked Prey (9) and Priest's Shadowed Light (14) removed; the Mage's Frost Ward now
-- procs from Frostbolt (116) instead of Fireball. Characters who had a removed attunement active lose it on their
-- next login and can pick another at a keeper.
DELETE FROM `mod_attunement` WHERE `ID` IN (9, 14);
UPDATE `mod_attunement` SET `TriggerSpell` = 116,
`Description` = '10% chance on Frostbolt to freeze nearby enemies in place (Frost Nova).'
WHERE `ID` = 22;
