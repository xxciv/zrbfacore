-- Escape from Durnholde: the Durnholde Armorer stood about five yards from the spot where
-- Thrall knocks him out (waypoint 9), so Thrall hit him from a distance.
-- Moved to the AzerothCore spot, a yard from that waypoint, facing the door Thrall comes in by.
UPDATE `creature` SET `position_x` = 2183.04, `position_y` = 111.732, `position_z` = 89.4549, `orientation` = 4.185
WHERE `guid` = 93406 AND `id` = 18764;

SELECT CONCAT('Armorer at ', ROUND(`position_x`, 2), ' ', ROUND(`position_y`, 2)) AS `check` FROM `creature` WHERE `guid` = 93406;
