-- Fixes for the elemental effect spells from file 26, which kept requirements from the spells they were copied from:
--   * Frozen (copy of Deep Freeze) could only be cast on a target that was already frozen, so 5 Chilled stacks never
--     froze anything.
--   * Lightning Strike, Searing Flames and Burning required the player to face the target, which could stop a
--     lightning jump to an enemy behind them.
-- The client's copy of these spells doesn't need changing: these checks only matter on the server.
UPDATE `spell_dbc` SET `FacingCasterFlags` = 0, `CasterAuraState` = 0, `TargetAuraState` = 0,
`ExcludeCasterAuraState` = 0, `ExcludeTargetAuraState` = 0, `CasterAuraSpell` = 0, `TargetAuraSpell` = 0,
`ExcludeCasterAuraSpell` = 0, `ExcludeTargetAuraSpell` = 0, `RequiresSpellFocus` = 0
WHERE `ID` BETWEEN 91009 AND 91013;
