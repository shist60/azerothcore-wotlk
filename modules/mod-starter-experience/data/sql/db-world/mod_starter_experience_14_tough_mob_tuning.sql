-- Prove Your Worth tough mobs (9100301-9100308): no longer elite, and half the health they had (2.5x -> 1.25x a
-- normal mob of their level). Damage stays at 1.5x.
UPDATE `creature_template` SET `rank` = 0, `HealthModifier` = 1.25 WHERE `entry` BETWEEN 9100301 AND 9100308;
