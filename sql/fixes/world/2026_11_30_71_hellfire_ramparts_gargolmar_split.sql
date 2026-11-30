-- Hellfire Ramparts (map 543): Watchkeeper Gargolmar's pack split, 2026-11-30.
--
-- Gargolmar stood at the bonfire (-1192,1440) with two Hellfire Watchers (they heal him) and two Bleeding Hollow
-- Darkcasters within 8.5 yards: five elites in one pull (Pandaria the same). AzerothCore keeps Gargolmar and his
-- two Watchers 90 yards further up the ramp at (-1187,1530) and leaves the Darkcasters at the fire. Same here:
-- Gargolmar and the Watchers move to AzerothCore's spots (standing, no patrol), the two Darkcasters stay at the
-- fire as their own pull. Nothing is removed.
-- Backup zr_backup_hr_gargolmar_creature.
-- Undo: REPLACE INTO `creature` SELECT * FROM `zr_backup_hr_gargolmar_creature`;

CREATE TABLE IF NOT EXISTS `zr_backup_hr_gargolmar_creature` LIKE `creature`;
INSERT IGNORE INTO `zr_backup_hr_gargolmar_creature` SELECT * FROM `creature` WHERE `map` = 543 AND `guid` IN (53809,53807,53808);

UPDATE `creature` SET `position_x` = -1187.19, `position_y` = 1530.46, `position_z` = 68.4997, `orientation` = 2.40991, `MovementType` = 0, `spawndist` = 0 WHERE `guid` = 53809 AND `id` = 17306; -- Gargolmar
UPDATE `creature` SET `position_x` = -1180.11, `position_y` = 1530.83, `position_z` = 68.4766, `orientation` = 2.40996, `MovementType` = 0, `spawndist` = 0 WHERE `guid` = 53807 AND `id` = 17309; -- Watcher
UPDATE `creature` SET `position_x` = -1186.79, `position_y` = 1523.38, `position_z` = 68.4754, `orientation` = 2.4099,  `MovementType` = 0, `spawndist` = 0 WHERE `guid` = 53808 AND `id` = 17309; -- Watcher

-- Check: expect Gargolmar and Watchers moved 3, Darkcasters at the fire 2
SELECT CONCAT('Gargolmar and Watchers moved ', (SELECT COUNT(*) FROM `creature` WHERE `guid` IN (53809,53807,53808) AND ROUND(`position_y`) BETWEEN 1523 AND 1531),
    ', Darkcasters at the fire ', (SELECT COUNT(*) FROM `creature` WHERE `guid` IN (53806,53837) AND ROUND(`position_y`) BETWEEN 1435 AND 1441)) AS `check`;
