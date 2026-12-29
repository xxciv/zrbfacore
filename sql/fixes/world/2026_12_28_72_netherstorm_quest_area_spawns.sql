-- Netherstorm quest map area check (directive check 23): quest objective spawns that sit outside their quest's map
-- area where TDB and AzerothCore (identical here) put them inside. Counts kept. Built on top of Wayfarer's
-- Netherstorm zone review (PR #159), which added the 4 TDB Daughters of Destiny and kept 4 dump ones.

-- The Minions of Culuthas (10336), Eye of Culuthas 20394: the 5 dump spawns with no TDB match go to the 5 TDB
-- spots nobody covered (nearest first), with TDB's movement (72355 and 72361 patrol their TDB paths, which our
-- waypoint_data already has).
UPDATE `creature` SET `position_x`=4642.58, `position_y`=2399.99, `position_z`=192.624, `orientation`=6.16101, `spawndist`=0, `MovementType`=0 WHERE `guid`=57465 AND `id`=20394;
UPDATE `creature` SET `position_x`=4601.16, `position_y`=2454.66, `position_z`=198.087, `orientation`=4.81711, `spawndist`=0, `MovementType`=0 WHERE `guid`=57467 AND `id`=20394;
UPDATE `creature` SET `position_x`=4615.71, `position_y`=2602.97, `position_z`=204.427, `orientation`=5.26654, `spawndist`=0, `MovementType`=2 WHERE `guid`=57433 AND `id`=20394;
UPDATE `creature` SET `position_x`=4724.26, `position_y`=2379.57, `position_z`=198.47,  `orientation`=1.88218, `spawndist`=0, `MovementType`=2 WHERE `guid`=57432 AND `id`=20394;
UPDATE `creature` SET `position_x`=4719.99, `position_y`=2354.21, `position_z`=200.124, `orientation`=1.41372, `spawndist`=0, `MovementType`=0 WHERE `guid`=57421 AND `id`=20394;
DELETE FROM `creature_addon` WHERE `guid` IN (57432,57433);
INSERT INTO `creature_addon` (`guid`,`path_id`) VALUES (57433,723550),(57432,723610);

-- A Dark Pact (10380), Daughter of Destiny 18860: the 4 dump spawns ~150 yd east of the quest area pair up with
-- the 4 TDB spots (4 yd beside each, same wander 5 yd), so the area holds all 8.
UPDATE `creature` SET `position_x`=3927.11, `position_y`=3782,    `position_z`=122.454, `orientation`=4.02296 WHERE `guid`=78027 AND `id`=18860;
UPDATE `creature` SET `position_x`=3829.46, `position_y`=3830.6,  `position_z`=103.632, `orientation`=3.93041 WHERE `guid`=78028 AND `id`=18860;
UPDATE `creature` SET `position_x`=4040.08, `position_y`=3878.77, `position_z`=191.878, `orientation`=6.27891 WHERE `guid`=78029 AND `id`=18860;
UPDATE `creature` SET `position_x`=3888.74, `position_y`=3911.89, `position_z`=179.921, `orientation`=5.39399 WHERE `guid`=78030 AND `id`=18860;

SELECT 'netherstorm_quest_areas' AS `check`,
 (SELECT COUNT(*) FROM `creature` WHERE `id`=20394 AND `position_x` BETWEEN 4500 AND 4760 AND `position_y` BETWEEN 2340 AND 2700) AS `eyes_in_area`,
 (SELECT COUNT(*) FROM `creature` WHERE `guid` IN (78027,78028,78029,78030) AND `position_x` < 4050) AS `daughters_moved`,
 (SELECT COUNT(*) FROM `creature_addon` WHERE `guid` IN (57432,57433) AND `path_id` IN (723550,723610)) AS `eye_paths`;
