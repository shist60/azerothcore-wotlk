-- Apprentice training in every profession at level 1 instead of 5.
-- 2020 Blacksmithing, 2155 Leatherworking, 2275 Alchemy, 2372 Herbalism, 2581 Mining,
-- 3911 Tailoring, 4039 Engineering, 7414 Enchanting, 7733 Fishing, 25245 Jewelcrafting,
-- 45375 Inscription. Skinning, Cooking and First Aid already have no level requirement.
UPDATE `trainer_spell` SET `ReqLevel` = 1
WHERE `SpellId` IN (2020, 2155, 2275, 2372, 2581, 3911, 4039, 7414, 7733, 25245, 45375) AND `ReqLevel` = 5;
