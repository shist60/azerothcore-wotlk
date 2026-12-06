-- The Tome of Attunement (9100004) kept the 7-day lifetime of the event item it was copied from (Book of Romantic
-- Poems), plus its flag that makes that lifetime run while logged off. Both removed: the tome no longer expires.
-- Tomes already in bags are fixed by db-characters/mod_starter_experience_03_tome_no_expiry.sql.
UPDATE `item_template` SET `duration` = 0, `Flags` = 0 WHERE `entry` = 9100004;
