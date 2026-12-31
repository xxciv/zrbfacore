-- World fixes: Netherstorm, 2026-12-27 (Wayfarer): three groups onto the TDB 8.3.7 / AzerothCore spots (both agree spot for spot).
-- Found by the new "wrong place, right count" check after the Nether Rays: these sat in the right area but 100-300 yd off.
-- Voidshrieker 18870: our 7 swapped for TDB's 7 (2 on their patrol paths, already in waypoint_data). Count kept (Fel Armament drop).
-- Sunfury Astromancer 19643: our 8 swapped for TDB's 4 (its quest drops come from 25 other Sunfury mobs too).
-- Daughter of Destiny 18860 (quest kill, 3 needed): keeps 8; our 4 farthest east go, TDB's 4 spots come in.
-- New guids 735407049-735407063. Runs on top of 2026_12_15_35 and Herald's quest SQL; safe to run twice.
DELETE FROM `creature` WHERE `guid` IN (57574,57561,57544,57532,57522,57533,57534) AND `id`=18870;
DELETE FROM `creature` WHERE `guid` IN (81146,81147,81148,81149,81150,81151,81152,81153) AND `id`=19643;
DELETE FROM `creature` WHERE `guid` IN (78031,78032,78033,78034) AND `id`=18860;
DELETE FROM `creature_addon` WHERE `guid` IN (57574,57561,57544,57532,57522,57533,57534,81146,81147,81148,81149,81150,81151,81152,81153,78031,78032,78033,78034);
DELETE FROM `creature` WHERE `guid` BETWEEN 735407049 AND 735407063;
DELETE FROM `creature_addon` WHERE `guid` BETWEEN 735407049 AND 735407063;
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`spawndist`,`currentwaypoint`,`curhealth`,`curmana`,`MovementType`,`npcflag`,`unit_flags`,`unit_flags2`,`unit_flags3`,`dynamicflags`,`ScriptName`,`VerifiedBuild`) VALUES
(735407049,18860,530,3523,3523,'0',0,0,0,-1,0,0,3923.11,3782,122.454,4.02296,300,5,0,1,0,1,0,0,0,0,0,'',0),
(735407050,18860,530,3523,3523,'0',0,0,0,-1,0,0,3825.46,3830.6,103.632,3.93041,300,5,0,1,0,1,0,0,0,0,0,'',0),
(735407051,18860,530,3523,3523,'0',0,0,0,-1,0,0,4036.08,3878.77,191.878,6.27891,300,5,0,1,0,1,0,0,0,0,0,'',0),
(735407052,18860,530,3523,3523,'0',0,0,0,-1,0,0,3884.74,3911.89,179.921,5.39399,300,5,0,1,0,1,0,0,0,0,0,'',0),
(735407053,18870,530,3523,3523,'0',0,0,0,-1,0,0,3798.83,1750.28,178.759,6.28309,300,0,0,1,0,2,0,0,0,0,0,'',0),
(735407054,18870,530,3523,3523,'0',0,0,0,-1,0,0,3883.1,2175.37,235.458,5.03527,300,5,0,1,0,1,0,0,0,0,0,'',0),
(735407055,18870,530,3523,3523,'0',0,0,0,-1,0,0,4103.67,2008.72,230.726,3.12046,300,0,0,1,0,2,0,0,0,0,0,'',0),
(735407056,18870,530,3523,3523,'0',0,0,0,-1,0,0,4027.92,2080.44,254.493,2.4625,300,5,0,1,0,1,0,0,0,0,0,'',0),
(735407057,18870,530,3523,3523,'0',0,0,0,-1,0,0,3998.14,2144.21,236.371,3.03963,300,5,0,1,0,1,0,0,0,0,0,'',0),
(735407058,18870,530,3523,3523,'0',0,0,0,-1,0,0,4078.55,2084.31,253.994,0.907571,300,0,0,1,0,0,0,0,0,0,0,'',0),
(735407059,18870,530,3523,3523,'0',0,0,0,-1,0,0,4050.52,2113.09,260.246,5.98648,300,0,0,1,0,0,0,0,0,0,0,'',0),
(735407060,19643,530,3523,3523,'0',0,0,0,-1,0,0,3023.93,4077,150.251,6.13899,300,5,0,1,0,1,0,0,0,0,0,'',0),
(735407061,19643,530,3523,3523,'0',0,0,0,-1,0,0,2920.27,4021.77,149.854,4.47949,300,5,0,1,0,1,0,0,0,0,0,'',0),
(735407062,19643,530,3523,3523,'0',0,0,0,-1,0,0,2654.42,4236.81,154.341,3.32127,300,5,0,1,0,1,0,0,0,0,0,'',0),
(735407063,19643,530,3523,3523,'0',0,0,0,-1,0,0,2666.74,4028.4,175.025,5.5783,300,5,0,1,0,1,0,0,0,0,0,'',0);
INSERT INTO `creature_addon` (`guid`,`path_id`,`mount`,`bytes1`,`bytes2`,`emote`,`aiAnimKit`,`movementAnimKit`,`meleeAnimKit`,`visibilityDistanceType`,`auras`) VALUES
(735407053,675090,0,0,1,0,0,0,0,0,''),
(735407055,675110,0,0,1,0,0,0,0,0,'');

-- check: voidshriekers 7, astromancers 4, daughters 8
SELECT (SELECT COUNT(*) FROM `creature` WHERE `id`=18870) AS voidshriekers,
       (SELECT COUNT(*) FROM `creature` WHERE `id`=19643) AS astromancers,
       (SELECT COUNT(*) FROM `creature` WHERE `id`=18860) AS daughters;
