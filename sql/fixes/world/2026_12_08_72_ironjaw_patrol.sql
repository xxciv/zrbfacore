-- Ironjaw 18670 (The Elusive Ironjaw 10022 / Patriarch Ironjaw 10023), Terokkar Forest.
-- The world dump had 24 static copies of him (guids 78249-78272), each one a point a sniffer
-- caught on his patrol. TDB 8.3.7's single spawn (-2257 3547 -21.6) is about 200 yards from where
-- the quest's map marker sends you (quest_poi_points -2192 3338; Four stood on it at
-- -2195.67 3345.63 -30.10). Four found no Ironjaw there.
-- Now there is exactly one Ironjaw, guid 78262. He starts on the quest marker and walks a loop
-- through 17 of the sniffed points around it, pausing 15 s at three of them. The 7 outlying points
-- (78249-78255) to the north and west are left off the loop. This file is self-contained: it puts
-- him back even if an earlier file deleted every copy.
DELETE FROM `creature` WHERE `id`=18670;
DELETE FROM `creature_addon` WHERE `guid` BETWEEN 78249 AND 78272;
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`spawndist`,`currentwaypoint`,`curhealth`,`curmana`,`MovementType`,`npcflag`,`unit_flags`,`unit_flags2`,`unit_flags3`,`dynamicflags`,`ScriptName`,`VerifiedBuild`) VALUES
(78262,18670,530,3519,3519,'0',0,0,0,-1,0,0,-2195.67,3345.63,-30.10,4.58,300,0,0,0,0,2,0,0,0,0,0,'',0);
INSERT INTO `creature_addon` (`guid`,`path_id`,`bytes1`,`bytes2`) VALUES (78262,782620,0,4097);
DELETE FROM `waypoint_data` WHERE `id`=782620;
INSERT INTO `waypoint_data` (`id`,`point`,`position_x`,`position_y`,`position_z`,`orientation`,`delay`,`move_type`) VALUES
(782620,1,-2195.67,3345.63,-30.10,0,15000,0),
(782620,2,-2178.52,3363.86,-33.98,0,0,0),
(782620,3,-2255.69,3335.05,-14.80,0,0,0),
(782620,4,-2255.83,3353.68,-18.80,0,0,0),
(782620,5,-2257.23,3380.39,-22.85,0,0,0),
(782620,6,-2276.56,3411.62,-16.38,0,0,0),
(782620,7,-2294.66,3421.62,-13.49,0,0,0),
(782620,8,-2394.73,3398.40,-13.37,0,15000,0),
(782620,9,-2444.00,3351.57,-16.74,0,0,0),
(782620,10,-2440.23,3374.41,-18.11,0,0,0),
(782620,11,-2432.76,3416.75,-22.00,0,0,0),
(782620,12,-2412.89,3437.89,-15.86,0,0,0),
(782620,13,-2391.14,3461.02,-9.60,0,0,0),
(782620,14,-2316.46,3468.58,-17.41,0,0,0),
(782620,15,-2280.82,3490.97,-26.19,0,15000,0),
(782620,16,-2256.10,3505.10,-26.20,0,0,0),
(782620,17,-2228.72,3399.71,-21.19,0,0,0),
(782620,18,-2209.17,3398.33,-27.23,0,0,0);
SELECT `guid`, `position_x`, `position_y`, `MovementType` FROM `creature` WHERE `id`=18670;
