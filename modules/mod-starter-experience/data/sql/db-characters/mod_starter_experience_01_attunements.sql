-- Attunements per character (see src/attunements.cpp). mod_attunement_active: the attunement in each slot (0-2).
-- mod_attunement_discovered: attunements a character found outside their unlock quest (rare drops, books, later
-- quests). Rows are removed when the character is deleted.
CREATE TABLE IF NOT EXISTS `mod_attunement_active` (
  `guid` int unsigned NOT NULL,
  `slot` tinyint unsigned NOT NULL,
  `attunement` int unsigned NOT NULL,
  PRIMARY KEY (`guid`, `slot`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `mod_attunement_discovered` (
  `guid` int unsigned NOT NULL,
  `attunement` int unsigned NOT NULL,
  PRIMARY KEY (`guid`, `attunement`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
