-- Renewal now restores 3% of maximum health and mana every second (the C++ ticks it every second instead of every
-- 5), the same 15% per 5 seconds but steady instead of in one chunk.
UPDATE `mod_attunement` SET `Value` = 3, `Description` = 'Restores 3% of your maximum health and mana every second.' WHERE `ID` = 3;
UPDATE `spell_dbc` SET `Description_Lang_enUS` = 'Restores 3% of maximum health and mana every second.', `AuraDescription_Lang_enUS` = 'Restores 3% of maximum health and mana every second.' WHERE `ID` = 91003;
