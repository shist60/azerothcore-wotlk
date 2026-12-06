-- Slot 1 attunements 10 points stronger: Swiftness 20% haste, Precision 20% critical strike chance, Renewal 15% of
-- maximum health and mana every 5 seconds. (Lone Wolf's damage reduction, now 15% per empty party slot and 60% solo,
-- is in src/solo_dungeons.cpp.)
UPDATE `mod_attunement` SET `Value` = 20, `Description` = '20% haste: faster attacks and spell casting.' WHERE `ID` = 1;
UPDATE `mod_attunement` SET `Value` = 20, `Description` = '20% critical strike chance with attacks and spells.' WHERE `ID` = 2;
UPDATE `mod_attunement` SET `Value` = 15, `Description` = 'Restores 15% of your maximum health and mana every 5 seconds.' WHERE `ID` = 3;

-- Buff tooltips to match (the client's copy is in the rebuilt patch-y.MPQ / patch-enUS-y.MPQ).
UPDATE `spell_dbc` SET `Description_Lang_enUS` = 'Haste increased by 20%.', `AuraDescription_Lang_enUS` = 'Haste increased by 20%.' WHERE `ID` = 91001;
UPDATE `spell_dbc` SET `Description_Lang_enUS` = 'Critical strike chance increased by 20%.', `AuraDescription_Lang_enUS` = 'Critical strike chance increased by 20%.' WHERE `ID` = 91002;
UPDATE `spell_dbc` SET `Description_Lang_enUS` = 'Restores 15% of maximum health and mana every 5 sec.', `AuraDescription_Lang_enUS` = 'Restores 15% of maximum health and mana every 5 sec.' WHERE `ID` = 91003;
UPDATE `spell_dbc` SET `Description_Lang_enUS` = 'In a dungeon, for each empty party slot: damage and healing done increased by 10%, and damage taken reduced by 15%.', `AuraDescription_Lang_enUS` = 'For each empty party slot (shown by the stack count): damage and healing done increased by 10%, and damage taken reduced by 15%.' WHERE `ID` = 91004;
