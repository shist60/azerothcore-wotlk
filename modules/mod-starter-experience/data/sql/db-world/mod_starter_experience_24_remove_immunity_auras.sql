-- Follow-up to file 23. A few creatures get their school immunity from a permanent aura (an "Immunity: <school>"
-- spell attached to every spawn) instead of from creature_immunities, so file 23 didn't reach them. This removes
-- just the immunity spell and keeps their other auras.
-- Each update only applies if the auras are still exactly as in the base game, so nothing else is overwritten.
-- Left alone on purpose: Plague Slime (Naxxramas; it changes colour and immunity as a fight mechanic), creatures
-- immune to every school, and temporary combat spells such as Quick Flame Ward.

-- Molten Elemental (Ragefire Chasm): Immunity: Fire (7942)
UPDATE `creature_template_addon` SET `auras` = '18268' WHERE `entry` = 11321 AND `auras` = '18268 7942';
-- Infernal: Immunity: Fire (7942)
UPDATE `creature_template_addon` SET `auras` = '4525 19483' WHERE `entry` = 89 AND `auras` = '7942 4525 19483';
-- Shadowfang Whitescalp (Shadowfang Keep): Immunity: Frost (7940)
UPDATE `creature_template_addon` SET `auras` = '' WHERE `entry` = 3851 AND `auras` = '7940';
-- Viscous Fallout (Gnomeregan): Immunity: Frost (7940)
UPDATE `creature_template_addon` SET `auras` = '9460' WHERE `entry` = 7079 AND `auras` = '7940 9460';
