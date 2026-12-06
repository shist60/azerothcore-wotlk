-- Block Outland and Northrend for players. Game Masters (accounts with GM rights) are not affected.
-- Blood Elf and Draenei lands (Eversong Woods, Silvermoon, Azuremyst Isle, The Exodar) stay open: they share a map with
-- Outland, so Outland is closed at its entrances instead of map-wide.

-- 1. The Dark Portal: walking into it no longer sends players to Hellfire Peninsula.
-- To reopen it, put this row back:
-- (4354, 'Dark Portal To Outland', 530, -248.149, 921.875, 84.3885, 1.58415)
DELETE FROM `areatrigger_teleport` WHERE `ID` = 4354;

-- 2. Northrend: the whole continent (map 571) is disabled, so any teleport there (spells, items, summons) fails with
-- a "can't enter" message and the player stays where they are.
DELETE FROM `disables` WHERE `sourceType` = 2 AND `entry` = 571;
INSERT INTO `disables` (`sourceType`, `entry`, `flags`, `params_0`, `params_1`, `comment`) VALUES
(2, 571, 0, '', '', 'mod-starter-experience: Northrend closed');

-- 3. Boats and zeppelins to Northrend are removed, so the docks stand empty. (A player riding one across would
-- otherwise be dropped in the open sea when it reached Northrend.) To bring them back, put these rows back:
-- (10, 181688, 'Menethil Harbor, Wetlands and Valgarde, Howling Fjord (Boat, Alliance ("Northspear"))', '')
-- (11, 181689, 'Undercity, Tirisfal Glades and Vengeance Landing, Howling Fjord (Zeppelin, Horde ("Cloudkisser"))', '')
-- (12, 186238, 'Orgrimmar, Durotar and Warsong Hold, Borean Tundra (Zeppelin, Horde ("The Mighty Wind"))', '')
-- (17, 190536, 'Valiance Keep, Borean Tundra and Stormwind Harbor (Boat, Alliance ("The Kraken"))', '')
DELETE FROM `transports` WHERE `entry` IN (181688, 181689, 186238, 190536);

-- 4. Mage teleports and portals to Shattrath (learnable at 60 and 65) would skip the Dark Portal, and the Dalaran
-- ones would only fail on arrival, so all six are disabled for players.
DELETE FROM `disables` WHERE `sourceType` = 0 AND `entry` IN (33690, 35715, 33691, 35717, 53140, 53142);
INSERT INTO `disables` (`sourceType`, `entry`, `flags`, `params_0`, `params_1`, `comment`) VALUES
(0, 33690, 1, '', '', 'mod-starter-experience: Teleport: Shattrath (Alliance)'),
(0, 35715, 1, '', '', 'mod-starter-experience: Teleport: Shattrath (Horde)'),
(0, 33691, 1, '', '', 'mod-starter-experience: Portal: Shattrath (Alliance)'),
(0, 35717, 1, '', '', 'mod-starter-experience: Portal: Shattrath (Horde)'),
(0, 53140, 1, '', '', 'mod-starter-experience: Teleport: Dalaran'),
(0, 53142, 1, '', '', 'mod-starter-experience: Portal: Dalaran');
