-- World fixes: Netherstorm Nether Rays, 2026-12-27 (Wayfarer)
-- TDB 8.3.7 and AzerothCore agree spot for spot on 19 Nether Rays 18880 spread over the zone (west of Area 52, the
-- Ruins of Enkaat cliffs, the river by Manaforge Coruu, Eco-Dome Midrealm, the north), most on patrol paths. Ours had 19
-- too, but 17 of them were the old dump's cluster south of Area 52 on wander 5; the zone review (2026_12_15_35) kept them
-- because a quest mob never drops below its count. That Little Extra Kick (Nether Ray Stinger) points at the TDB spots,
-- where there were none. Now: the 17 dump spawns go, TDB's 17 missing spots come in (guids 735407032-735407048) with
-- their paths (already in our waypoint_data, ids TDB guid*10). Count stays 19. 75359 and 735404184 already sat on TDB spots.
-- Runs on top of 2026_12_15_35 and Herald's Netherstorm quest SQL; safe to run twice.
DELETE FROM `creature` WHERE `id`=18880 AND `guid` IN (75840,75836,75837,75835,75839,75360,75358,75361,75363,75364,75362,75841,75838,75842,77759,58211,57308);
DELETE FROM `creature_addon` WHERE `guid` IN (75840,75836,75837,75835,75839,75360,75358,75361,75363,75364,75362,75841,75838,75842,77759,58211,57308);
DELETE FROM `creature` WHERE `guid` BETWEEN 735407032 AND 735407048;
DELETE FROM `creature_addon` WHERE `guid` BETWEEN 735407032 AND 735407048;
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`spawndist`,`currentwaypoint`,`curhealth`,`curmana`,`MovementType`,`npcflag`,`unit_flags`,`unit_flags2`,`unit_flags3`,`dynamicflags`,`ScriptName`,`VerifiedBuild`) VALUES
(735407032,18880,530,3523,3523,'0',0,0,0,-1,0,0,3307.2,4042.88,154.878,1.34431,300,0,0,1,0,2,0,0,0,0,0,'',0),
(735407033,18880,530,3523,3523,'0',0,0,0,-1,0,0,3500.97,4111.48,119.743,2.19912,300,0,0,1,0,2,0,0,0,0,0,'',0),
(735407034,18880,530,3523,3523,'0',0,0,0,-1,0,0,3187.84,3354.89,103.685,4.08862,300,0,0,1,0,2,0,0,0,0,0,'',0),
(735407035,18880,530,3523,3523,'0',0,0,0,-1,0,0,3205.65,3602.59,129.265,3.92699,300,0,0,1,0,2,0,0,0,0,0,'',0),
(735407036,18880,530,3523,3523,'0',0,0,0,-1,0,0,3083.82,3822.36,142.924,1.07745,300,0,0,1,0,2,0,0,0,0,0,'',0),
(735407037,18880,530,3523,3523,'0',0,0,0,-1,0,0,3354.15,3934.2,194.995,6.15786,300,0,0,1,0,2,0,0,0,0,0,'',0),
(735407038,18880,530,3523,3523,'0',0,0,0,-1,0,0,3355.43,4002.26,172.045,5.00263,300,0,0,1,0,2,0,0,0,0,0,'',0),
(735407039,18880,530,3523,3523,'0',0,0,0,-1,0,0,2753.68,3675.19,135.096,4.2898,300,0,0,1,0,2,0,0,0,0,0,'',0),
(735407040,18880,530,3523,3523,'0',0,0,0,-1,0,0,3494.52,3825.95,138.826,2.31544,300,0,0,1,0,2,0,0,0,0,0,'',0),
(735407041,18880,530,3523,3523,'0',0,0,0,-1,0,0,2762.93,2945,117.643,5.05791,300,5,0,1,0,1,0,0,0,0,0,'',0),
(735407042,18880,530,3523,3523,'0',0,0,0,-1,0,0,2748.59,3009.8,120.497,3.74936,300,0,0,1,0,2,0,0,0,0,0,'',0),
(735407043,18880,530,3523,3523,'0',0,0,0,-1,0,0,2772.31,2938.49,117.357,3.081,300,5,0,1,0,1,0,0,0,0,0,'',0),
(735407044,18880,530,3523,3523,'0',0,0,0,-1,0,0,2834.56,3001.47,120.816,1.36919,300,0,0,1,0,2,0,0,0,0,0,'',0),
(735407045,18880,530,3523,3523,'0',0,0,0,-1,0,0,2848.07,3093.44,132.735,2.54624,300,0,0,1,0,2,0,0,0,0,0,'',0),
(735407046,18880,530,3523,3523,'0',0,0,0,-1,0,0,3211.06,2915.2,126.154,0.481113,300,0,0,1,0,2,0,0,0,0,0,'',0),
(735407047,18880,530,3523,3523,'0',0,0,0,-1,0,0,3410.32,3204.18,100.109,4.39867,300,5,0,1,0,1,0,0,0,0,0,'',0),
(735407048,18880,530,3523,3523,'0',0,0,0,-1,0,0,3426.87,3303.89,89.7291,3.16112,300,5,0,1,0,1,0,0,0,0,0,'',0);
INSERT INTO `creature_addon` (`guid`,`path_id`,`mount`,`bytes1`,`bytes2`,`emote`,`aiAnimKit`,`movementAnimKit`,`meleeAnimKit`,`visibilityDistanceType`,`auras`) VALUES
(735407032,676740,0,0,1,0,0,0,0,0,''),
(735407033,676750,0,0,1,0,0,0,0,0,''),
(735407034,676760,0,0,1,0,0,0,0,0,''),
(735407035,676770,0,0,1,0,0,0,0,0,''),
(735407036,676780,0,0,1,0,0,0,0,0,''),
(735407037,676800,0,0,1,0,0,0,0,0,''),
(735407038,676810,0,0,1,0,0,0,0,0,''),
(735407039,676820,0,0,1,0,0,0,0,0,''),
(735407040,676830,0,0,1,0,0,0,0,0,''),
(735407042,676860,0,0,1,0,0,0,0,0,''),
(735407044,676880,0,0,1,0,0,0,0,0,''),
(735407045,676890,0,0,1,0,0,0,0,0,''),
(735407046,676900,0,0,1,0,0,0,0,0,'');

-- check: nether_rays 19, on_paths 15, path_points_missing 0
SELECT (SELECT COUNT(*) FROM `creature` WHERE `id`=18880) AS nether_rays,
       (SELECT COUNT(*) FROM `creature` c JOIN `creature_addon` a ON a.`guid`=c.`guid` WHERE c.`id`=18880 AND a.`path_id`<>0 AND c.`MovementType`=2) AS on_paths,
       (SELECT COUNT(*) FROM `creature` c JOIN `creature_addon` a ON a.`guid`=c.`guid` WHERE c.`id`=18880 AND a.`path_id`<>0 AND NOT EXISTS (SELECT 1 FROM `waypoint_data` w WHERE w.`id`=a.`path_id`)) AS path_points_missing;
