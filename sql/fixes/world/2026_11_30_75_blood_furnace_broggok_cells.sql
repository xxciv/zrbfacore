-- The Blood Furnace (map 542): Broggok's prison cells hold at most four, 2026-11-30.
--
-- The Broggok event opens four cells one after another; every Nascent Fel Orc in a cell (elite) attacks at once.
-- The cells held 5, 3, 6 and 4 (Pandaria and AzerothCore the same). For a solo player, the 5 and the 6 are capped
-- at 4: one orc from the first cell (92489) and two from the third (92494, 92495) are parked in
-- zr_parked_bf_broggok_prisoners, so the waves are 4, 3, 4, 4. Their only quest tie is the Make Them Bleed item
-- (23894), which nearly every mob in the instance drops, so the quest is unaffected.
-- Undo: REPLACE INTO `creature` SELECT * FROM `zr_parked_bf_broggok_prisoners`;

CREATE TABLE IF NOT EXISTS `zr_parked_bf_broggok_prisoners` LIKE `creature`;
INSERT IGNORE INTO `zr_parked_bf_broggok_prisoners` SELECT * FROM `creature` WHERE `map` = 542 AND `guid` IN (92489,92494,92495);
DELETE FROM `creature` WHERE `map` = 542 AND `guid` IN (92489,92494,92495) AND `id` = 17398;

-- Check: expect cells 4 3 4 4, parked 3
SELECT CONCAT('Cells ',
    (SELECT COUNT(*) FROM `creature` WHERE `map` = 542 AND `id` = 17398 AND `position_x` BETWEEN 405 AND 423 AND `position_y` BETWEEN 106 AND 123), ' ',
    (SELECT COUNT(*) FROM `creature` WHERE `map` = 542 AND `id` = 17398 AND `position_x` BETWEEN 405 AND 423 AND `position_y` BETWEEN 76 AND 91), ' ',
    (SELECT COUNT(*) FROM `creature` WHERE `map` = 542 AND `id` = 17398 AND `position_x` BETWEEN 490 AND 506 AND `position_y` BETWEEN 106 AND 123), ' ',
    (SELECT COUNT(*) FROM `creature` WHERE `map` = 542 AND `id` = 17398 AND `position_x` BETWEEN 490 AND 506 AND `position_y` BETWEEN 76 AND 91),
    ', parked ', (SELECT COUNT(*) FROM `zr_parked_bf_broggok_prisoners`)) AS `check`;
