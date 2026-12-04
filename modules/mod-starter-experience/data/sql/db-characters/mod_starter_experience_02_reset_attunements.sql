-- Attunements were reworked into haste, crit and regeneration bonuses with new IDs, so every character's old choice is
-- cleared; they pick again at any Attunement Keeper.
DELETE FROM `mod_attunement_active`;
DELETE FROM `mod_attunement_discovered`;
