-- World fixes: Borean Tundra follow-up from Herald's quest checks, 2026-12-31. Run after 2026_12_31_31.
-- Safe to run twice (DELETE by guid + entry; absolute positions by guid + entry).

-- 1. Dead Caravan (The Honored Dead 11593): the dump had Dead Caravan Workers 25343 on 6 spots where TDB 8.3.7 has a
-- Dead Caravan Guard 25342, and the zone review added TDB's guards on top (0.0 yd apart, two corpses in one).
-- The 6 workers under the guards go: 11 workers stay (TDB 10) and 19 guards (TDB 19); both give the quest credit.
DELETE FROM `creature` WHERE `id`=25343 AND `guid` IN (103357,103358,103360,103365,103366,103369);
DELETE FROM `creature_addon` WHERE `guid` IN (103357,103358,103360,103365,103366,103369);

-- 2. Festering Ghouls 25660 (I'm Stuck in this Damned Cage... / quests that need 20): 14 of ours stood 20-120 yd
-- outside the ghoul area, while 15 TDB spots in it had none (TDB and AzerothCore agree on all 29 spots). The 14 move
-- onto those spots with TDB's movement. Count unchanged (28; TDB's 29th spot is next to Longrunner Bristlehorn).
UPDATE `creature` SET `position_x`=4191.39,`position_y`=4582.4,`position_z`=11.8416,`orientation`=0.847784,`MovementType`=1,`spawndist`=5 WHERE `guid`=97514 AND `id`=25660; -- TDB 101517, 183 yd
UPDATE `creature` SET `position_x`=4239.97,`position_y`=4660.31,`position_z`=7.15563,`orientation`=2.22967,`MovementType`=0,`spawndist`=0 WHERE `guid`=97515 AND `id`=25660; -- TDB 101674, 244 yd
UPDATE `creature` SET `position_x`=4149.45,`position_y`=4735.79,`position_z`=12.1923,`orientation`=5.23714,`MovementType`=1,`spawndist`=5 WHERE `guid`=97516 AND `id`=25660; -- TDB 101522, 79 yd
UPDATE `creature` SET `position_x`=4253.6,`position_y`=4723.78,`position_z`=11.8416,`orientation`=1.03104,`MovementType`=1,`spawndist`=5 WHERE `guid`=97517 AND `id`=25660; -- TDB 101670, 195 yd
UPDATE `creature` SET `position_x`=4190.46,`position_y`=4739.13,`position_z`=11.7769,`orientation`=1.46051,`MovementType`=1,`spawndist`=5 WHERE `guid`=97519 AND `id`=25660; -- TDB 101675, 119 yd
UPDATE `creature` SET `position_x`=4185.06,`position_y`=4583.14,`position_z`=11.8416,`orientation`=3.78988,`MovementType`=1,`spawndist`=5 WHERE `guid`=97520 AND `id`=25660; -- TDB 101654, 113 yd
UPDATE `creature` SET `position_x`=4147.75,`position_y`=4621.65,`position_z`=11.9666,`orientation`=2.4378,`MovementType`=1,`spawndist`=5 WHERE `guid`=97521 AND `id`=25660; -- TDB 101672, 58 yd
UPDATE `creature` SET `position_x`=4116.53,`position_y`=4520.66,`position_z`=12.4666,`orientation`=1.1482,`MovementType`=1,`spawndist`=5 WHERE `guid`=97522 AND `id`=25660; -- TDB 101521, 20 yd
UPDATE `creature` SET `position_x`=4124.15,`position_y`=4585.44,`position_z`=11.8416,`orientation`=2.39315,`MovementType`=1,`spawndist`=5 WHERE `guid`=97523 AND `id`=25660; -- TDB 101520, 17 yd
UPDATE `creature` SET `position_x`=4218.34,`position_y`=4624.2,`position_z`=16.9494,`orientation`=2.02012,`MovementType`=1,`spawndist`=5 WHERE `guid`=97524 AND `id`=25660; -- TDB 101516, 29 yd
UPDATE `creature` SET `position_x`=4150.97,`position_y`=4624.47,`position_z`=12.3416,`orientation`=1.92001,`MovementType`=1,`spawndist`=5 WHERE `guid`=97525 AND `id`=25660; -- TDB 101515, 27 yd
UPDATE `creature` SET `position_x`=4180.37,`position_y`=4516.63,`position_z`=25.2794,`orientation`=3.36585,`MovementType`=1,`spawndist`=5 WHERE `guid`=97527 AND `id`=25660; -- TDB 101685, 23 yd
UPDATE `creature` SET `position_x`=4119.63,`position_y`=4514.02,`position_z`=14.4666,`orientation`=2.14581,`MovementType`=1,`spawndist`=5 WHERE `guid`=97528 AND `id`=25660; -- TDB 101656, 68 yd
UPDATE `creature` SET `position_x`=4181.5,`position_y`=4517.45,`position_z`=24.9416,`orientation`=5.95512,`MovementType`=1,`spawndist`=5 WHERE `guid`=97529 AND `id`=25660; -- TDB 101500, 69 yd
DELETE FROM `creature_addon` WHERE `guid` IN (97523,97522,97527,97525,97524,97521,97528,97529,97516,97520,97519,97514,97517,97515);

-- check
SELECT COUNT(*) AS `workers_under_guards` FROM `creature` WHERE `guid` IN (103357,103358,103360,103365,103366,103369);
SELECT COUNT(*) AS `ghouls_moved` FROM `creature` c JOIN (
  SELECT 97523 AS g,4124.15 AS x,4585.44 AS y
  UNION ALL SELECT 97522 AS g,4116.53 AS x,4520.66 AS y
  UNION ALL SELECT 97527 AS g,4180.37 AS x,4516.63 AS y
  UNION ALL SELECT 97525 AS g,4150.97 AS x,4624.47 AS y
  UNION ALL SELECT 97524 AS g,4218.34 AS x,4624.2 AS y
  UNION ALL SELECT 97521 AS g,4147.75 AS x,4621.65 AS y
  UNION ALL SELECT 97528 AS g,4119.63 AS x,4514.02 AS y
  UNION ALL SELECT 97529 AS g,4181.5 AS x,4517.45 AS y
  UNION ALL SELECT 97516 AS g,4149.45 AS x,4735.79 AS y
  UNION ALL SELECT 97520 AS g,4185.06 AS x,4583.14 AS y
  UNION ALL SELECT 97519 AS g,4190.46 AS x,4739.13 AS y
  UNION ALL SELECT 97514 AS g,4191.39 AS x,4582.4 AS y
  UNION ALL SELECT 97517 AS g,4253.6 AS x,4723.78 AS y
  UNION ALL SELECT 97515 AS g,4239.97 AS x,4660.31 AS y
) t ON c.`guid`=t.g AND ABS(c.`position_x`-t.x)<0.01 AND ABS(c.`position_y`-t.y)<0.01;
