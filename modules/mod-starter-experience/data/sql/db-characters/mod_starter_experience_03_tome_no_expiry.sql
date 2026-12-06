-- Clears the 7-day timer on Tomes of Attunement (9100004) handed out before world file 34 removed it.
UPDATE `item_instance` SET `duration` = 0 WHERE `itemEntry` = 9100004;
