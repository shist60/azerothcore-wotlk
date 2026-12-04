-- More attunements, built on each class's other rotation abilities from levels 1-10 (IDs 31-55), all unlocked by the
-- class's Prove Your Worth. Abilities that hit and then tick (Flame Shock, Immolate, Moonfire) can proc on either.
-- SortOrder is regrouped so the keeper lists each class's attunements together: Warrior 100s, Paladin 200s, Hunter
-- 300s, Rogue 400s, Priest 500s, Shaman 600s, Mage 700s, Warlock 800s, Druid 900s.
DELETE FROM `mod_attunement` WHERE `ID` IN (31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55);
INSERT INTO `mod_attunement` (`ID`, `Name`, `Description`, `ClassMask`, `TriggerSpell`, `Chance`, `CastSpell`, `Target`, `Cooldown`, `UnlockQuest`, `SortOrder`) VALUES
(31, 'Blood Frenzy', '10% chance on each Rend tick to Bloodrage, generating rage.', 1, 772, 10, 2687, 1, 20000, 9100401, 0),
(32, 'Crippling Wounds', '10% chance on each Rend tick to Hamstring your target.', 1, 772, 10, 1715, 0, 8000, 9100401, 0),
(33, 'Victor\'s Shout', '50% chance on Victory Rush to let out a Battle Shout.', 1, 34428, 50, 6673, 1, 30000, 9100401, 0),
(34, 'Judged Worthy', '20% chance on Judgement to protect you with Divine Protection.', 2, 20187, 20, 498, 1, 60000, 9100402, 0),
(35, 'Mending Verdict', '25% chance on Judgement to heal you with Holy Light.', 2, 20187, 25, 635, 1, 6000, 9100402, 0),
(36, 'Stunning Verdict', '10% chance on Judgement to stun your target (Hammer of Justice).', 2, 20187, 10, 853, 0, 20000, 9100402, 0),
(37, 'Arcane Venom', '30% chance on Arcane Shot to apply Serpent Sting.', 4, 3044, 30, 1978, 0, 0, 9100403, 0),
(38, 'Concussive Arcana', '15% chance on Arcane Shot to daze your target (Concussive Shot).', 4, 3044, 15, 5116, 0, 10000, 9100403, 0),
(39, 'Lingering Wound', '25% chance on Eviscerate to leave your target bleeding (Rend).', 8, 2098, 25, 772, 0, 0, 9100404, 0),
(40, 'Evasive Finish', '10% chance on Eviscerate to grant you Evasion.', 8, 2098, 10, 5277, 1, 60000, 9100404, 0),
(41, 'Shadowed Mind', '30% chance on Mind Blast to afflict your target with Shadow Word: Pain.', 16, 8092, 30, 589, 0, 0, 9100405, 0),
(42, 'Mind Ward', '15% chance on Mind Blast to shield you (Power Word: Shield).', 16, 8092, 15, 17, 1, 15000, 9100405, 0),
(43, 'Dark Mending', '10% chance on each Shadow Word: Pain tick to Renew you.', 16, 589, 10, 139, 1, 8000, 9100405, 0),
(44, 'Seismic Flame', '20% chance on Earth Shock to also Flame Shock your target.', 64, 8042, 20, 8050, 0, 6000, 9100406, 0),
(45, 'Molten Echo', '15% chance on Flame Shock (hit or tick) to strike your target with Lightning Bolt.', 64, 8050, 15, 403, 0, 4000, 9100406, 0),
(46, 'Searing Ward', '10% chance on Flame Shock (hit or tick) to surround you with Lightning Shield.', 64, 8050, 10, 324, 1, 10000, 9100406, 0),
(47, 'Kindling', '20% chance on Fire Blast to hurl a Fireball at your target.', 128, 2136, 20, 133, 0, 6000, 9100407, 0),
(48, 'Frosted Blast', '15% chance on Fire Blast to hit your target with a Frostbolt.', 128, 2136, 15, 116, 0, 6000, 9100407, 0),
(49, 'Arcane Echo', '10% chance on each Arcane Missile to release an Arcane Explosion.', 128, 7268, 10, 1449, 1, 6000, 9100407, 0),
(50, 'Conflagrant Shadows', '15% chance on Immolate (hit or tick) to fire a Shadow Bolt at your target.', 256, 348, 15, 686, 0, 5000, 9100408, 0),
(51, 'Creeping Agony', '10% chance on each Corruption tick to place Curse of Agony on your target.', 256, 172, 10, 980, 0, 15000, 9100408, 0),
(52, 'Dread', '5% chance on each Corruption tick to Fear your target.', 256, 172, 5, 5782, 0, 30000, 9100408, 0),
(53, 'Lunar Echo', '20% chance on Moonfire (hit or tick) to strike your target with Wrath.', 1024, 8921, 20, 5176, 0, 4000, 9100409, 0),
(54, 'Moonlit Thorns', '15% chance on Moonfire (hit or tick) to cover you in Thorns.', 1024, 8921, 15, 467, 1, 30000, 9100409, 0),
(55, 'Nature\'s Grasp', '10% chance on Moonfire (hit or tick) to grant you Nature\'s Grasp.', 1024, 8921, 10, 16689, 1, 30000, 9100409, 0);

UPDATE `mod_attunement` SET `SortOrder` = 101 WHERE `ID` = 1;
UPDATE `mod_attunement` SET `SortOrder` = 102 WHERE `ID` = 2;
UPDATE `mod_attunement` SET `SortOrder` = 103 WHERE `ID` = 3;
UPDATE `mod_attunement` SET `SortOrder` = 104 WHERE `ID` = 31;
UPDATE `mod_attunement` SET `SortOrder` = 105 WHERE `ID` = 32;
UPDATE `mod_attunement` SET `SortOrder` = 106 WHERE `ID` = 33;
UPDATE `mod_attunement` SET `SortOrder` = 201 WHERE `ID` = 4;
UPDATE `mod_attunement` SET `SortOrder` = 202 WHERE `ID` = 5;
UPDATE `mod_attunement` SET `SortOrder` = 203 WHERE `ID` = 6;
UPDATE `mod_attunement` SET `SortOrder` = 204 WHERE `ID` = 34;
UPDATE `mod_attunement` SET `SortOrder` = 205 WHERE `ID` = 35;
UPDATE `mod_attunement` SET `SortOrder` = 206 WHERE `ID` = 36;
UPDATE `mod_attunement` SET `SortOrder` = 301 WHERE `ID` = 7;
UPDATE `mod_attunement` SET `SortOrder` = 302 WHERE `ID` = 8;
UPDATE `mod_attunement` SET `SortOrder` = 303 WHERE `ID` = 37;
UPDATE `mod_attunement` SET `SortOrder` = 304 WHERE `ID` = 38;
UPDATE `mod_attunement` SET `SortOrder` = 401 WHERE `ID` = 10;
UPDATE `mod_attunement` SET `SortOrder` = 402 WHERE `ID` = 11;
UPDATE `mod_attunement` SET `SortOrder` = 403 WHERE `ID` = 12;
UPDATE `mod_attunement` SET `SortOrder` = 404 WHERE `ID` = 39;
UPDATE `mod_attunement` SET `SortOrder` = 405 WHERE `ID` = 40;
UPDATE `mod_attunement` SET `SortOrder` = 501 WHERE `ID` = 13;
UPDATE `mod_attunement` SET `SortOrder` = 502 WHERE `ID` = 15;
UPDATE `mod_attunement` SET `SortOrder` = 503 WHERE `ID` = 41;
UPDATE `mod_attunement` SET `SortOrder` = 504 WHERE `ID` = 42;
UPDATE `mod_attunement` SET `SortOrder` = 505 WHERE `ID` = 43;
UPDATE `mod_attunement` SET `SortOrder` = 601 WHERE `ID` = 16;
UPDATE `mod_attunement` SET `SortOrder` = 602 WHERE `ID` = 17;
UPDATE `mod_attunement` SET `SortOrder` = 603 WHERE `ID` = 18;
UPDATE `mod_attunement` SET `SortOrder` = 604 WHERE `ID` = 19;
UPDATE `mod_attunement` SET `SortOrder` = 605 WHERE `ID` = 44;
UPDATE `mod_attunement` SET `SortOrder` = 606 WHERE `ID` = 45;
UPDATE `mod_attunement` SET `SortOrder` = 607 WHERE `ID` = 46;
UPDATE `mod_attunement` SET `SortOrder` = 701 WHERE `ID` = 20;
UPDATE `mod_attunement` SET `SortOrder` = 702 WHERE `ID` = 21;
UPDATE `mod_attunement` SET `SortOrder` = 703 WHERE `ID` = 22;
UPDATE `mod_attunement` SET `SortOrder` = 704 WHERE `ID` = 47;
UPDATE `mod_attunement` SET `SortOrder` = 705 WHERE `ID` = 48;
UPDATE `mod_attunement` SET `SortOrder` = 706 WHERE `ID` = 49;
UPDATE `mod_attunement` SET `SortOrder` = 801 WHERE `ID` = 23;
UPDATE `mod_attunement` SET `SortOrder` = 802 WHERE `ID` = 24;
UPDATE `mod_attunement` SET `SortOrder` = 803 WHERE `ID` = 25;
UPDATE `mod_attunement` SET `SortOrder` = 804 WHERE `ID` = 26;
UPDATE `mod_attunement` SET `SortOrder` = 805 WHERE `ID` = 50;
UPDATE `mod_attunement` SET `SortOrder` = 806 WHERE `ID` = 51;
UPDATE `mod_attunement` SET `SortOrder` = 807 WHERE `ID` = 52;
UPDATE `mod_attunement` SET `SortOrder` = 901 WHERE `ID` = 27;
UPDATE `mod_attunement` SET `SortOrder` = 902 WHERE `ID` = 28;
UPDATE `mod_attunement` SET `SortOrder` = 903 WHERE `ID` = 29;
UPDATE `mod_attunement` SET `SortOrder` = 904 WHERE `ID` = 30;
UPDATE `mod_attunement` SET `SortOrder` = 905 WHERE `ID` = 53;
UPDATE `mod_attunement` SET `SortOrder` = 906 WHERE `ID` = 54;
UPDATE `mod_attunement` SET `SortOrder` = 907 WHERE `ID` = 55;
