-- The client won't open a training window for a trainer with the invisible model (11686), so the Trainer's
-- Tome trainers get a normal body (1300, a human trainer) shrunk to 1%: a speck at the player's feet.
-- Only the player who opened the tome can see their trainer.
UPDATE `creature_template_model` SET `CreatureDisplayID` = 1300, `DisplayScale` = 0.01
WHERE `CreatureID` IN (9100101, 9100102, 9100103, 9100104, 9100105, 9100106, 9100107, 9100108, 9100109, 9100110,
9100111, 9100112, 9100113, 9100114, 9100121, 9100122, 9100123, 9100124, 9100125, 9100126, 9100127, 9100128,
9100129, 9100131) AND `Idx` = 0;
