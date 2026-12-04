-- Starting professions are now Blacksmithing, Leatherworking, Tailoring, Mining and Skinning, so new characters no
-- longer need the Runed Copper Rod (Enchanting), Jeweler's Kit (Jewelcrafting) or Virtuoso Inking Set (Inscription).
DELETE FROM `playercreateinfo_item` WHERE `race` = 0 AND `class` = 0 AND `itemid` IN (6218, 20815, 39505);

-- Adventurer's Multitool: drop the Defibrillate use effect (spell 54732) copied from the Gnomish Army Knife, and
-- spell out what it replaces.
UPDATE `item_template` SET `spellid_1` = 0, `spellcooldown_1` = -1, `spellcategory_1` = 0,
`spellcategorycooldown_1` = -1, `description` = 'Mining Pick, Skinning Knife and Blacksmith Hammer in one.'
WHERE `entry` = 9100002;
