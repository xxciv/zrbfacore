-- Dalaran Visitors (Northrend): Four 2026-12-26 found one hanging still in the air south of
-- Krasus' Landing and one circling on a drake. TDB 8.3.7 has no spawns or script for them; the
-- zone review removed the dump's hovering statics. AzerothCore flies them in: each of the 6
-- visitors (32596-32598, 32600-32602) spawns out over Crystalsong Forest, flies its path to
-- Krasus' Landing, lands, dismounts, walks into the city and despawns; it respawns out in the
-- air 1-3 minutes later and comes in again. Ported from AzerothCore (spawns, waypoints, SAI);
-- our core's "can fly" is action 119 and hovering is action 60; AC's 213 (no environment
-- update) has no equivalent and is left out, as are AC's respawn visibility blink rows.

-- 1. The dump's last two visitors (static 352284 high above the south edge, 87291 wandering).
DELETE FROM `creature_addon` WHERE `guid` IN (352284,87291);
DELETE FROM `creature` WHERE (`guid`=352284 AND `id`=32601) OR (`guid`=87291 AND `id`=32602);

-- 2. AzerothCore's 6 spawns (guids 735407026-735407031).
DELETE FROM `creature` WHERE `guid` BETWEEN 735407026 AND 735407031;
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`spawndist`,`currentwaypoint`,`curhealth`,`curmana`,`MovementType`,`npcflag`,`unit_flags`,`unit_flags2`,`unit_flags3`,`dynamicflags`,`ScriptName`,`VerifiedBuild`) VALUES
(735407026,32596,571,4395,4564,'0',0,0,0,-1,0,0,5866.54,252.983,680.473,1.81671,70,0,0,1,0,0,0,0,0,0,0,'',0),
(735407027,32597,571,4395,4564,'0',0,0,0,-1,0,0,5818.53,225.184,678.642,1.60465,151,0,0,1,0,0,0,0,0,0,0,'',0),
(735407028,32598,571,4395,4564,'0',0,0,0,-1,0,0,5729.43,217.839,682.97,1.24336,118,0,0,1,0,0,0,0,0,0,0,'',0),
(735407029,32600,571,4395,4564,'0',0,0,0,-1,0,0,5792.87,226.099,681.705,1.38473,135,0,0,1,0,0,0,0,0,0,0,'',0),
(735407030,32601,571,4395,4564,'0',0,0,0,-1,0,0,5684.8,293.537,678.417,1.05486,170,0,0,1,0,0,0,0,0,0,0,'',0),
(735407031,32602,571,4395,4564,'0',0,0,0,-1,0,0,5849.65,230.232,672.463,1.92272,93,0,0,1,0,0,0,0,0,0,0,'',0);

-- 3. Flight paths (AzerothCore waypoints).
DELETE FROM `waypoints` WHERE `entry` IN (32596,32597,32598,32600,32601,32602);
INSERT INTO `waypoints` (`entry`,`pointid`,`position_x`,`position_y`,`position_z`,`point_comment`) VALUES
(32596,1,5863.84,263.72,679.786,'Dalaran Visitor'),
(32596,2,5849.81,297.062,679.055,'Dalaran Visitor'),
(32596,3,5838.59,326.429,677.155,'Dalaran Visitor'),
(32596,4,5825.01,353.455,675.249,'Dalaran Visitor'),
(32596,5,5811.08,379.017,673.138,'Dalaran Visitor'),
(32596,6,5803.46,400.867,670.357,'Dalaran Visitor'),
(32596,7,5800.55,423.251,664.603,'Dalaran Visitor'),
(32596,8,5800.01,437.574,658.823,'Dalaran Visitor'),
(32597,1,5817.67,250.508,680.734,'Dalaran Visitor'),
(32597,2,5816.19,285.423,678.864,'Dalaran Visitor'),
(32597,3,5815.88,294.706,678.238,'Dalaran Visitor'),
(32597,4,5818.04,328.345,675.613,'Dalaran Visitor'),
(32597,5,5822.43,386.194,669.118,'Dalaran Visitor'),
(32597,6,5823.11,404.667,666.354,'Dalaran Visitor'),
(32597,7,5823.56,417.179,663.648,'Dalaran Visitor'),
(32597,8,5823.93,427.31,658.912,'Dalaran Visitor'),
(32598,1,5729.43,217.839,682.97,'Dalaran Visitor'),
(32598,2,5740.12,251.148,681.958,'Dalaran Visitor'),
(32598,3,5755.97,293.67,679.579,'Dalaran Visitor'),
(32598,4,5798.92,349.589,674.791,'Dalaran Visitor'),
(32598,5,5813.64,373.246,672.24,'Dalaran Visitor'),
(32598,6,5822.62,398.153,668.902,'Dalaran Visitor'),
(32598,7,5820.71,418.575,664.116,'Dalaran Visitor'),
(32598,8,5811.2,432.381,658.771,'Dalaran Visitor'),
(32600,1,5792.87,226.099,681.705,'Dalaran Visitor'),
(32600,2,5797.38,291.058,676.097,'Dalaran Visitor'),
(32600,3,5795.82,326.001,674.99,'Dalaran Visitor'),
(32600,4,5792.52,360.816,673.748,'Dalaran Visitor'),
(32600,5,5798.06,412.453,668.894,'Dalaran Visitor'),
(32600,6,5806.63,424.174,664.422,'Dalaran Visitor'),
(32600,7,5819.52,434.388,658.769,'Dalaran Visitor'),
(32601,1,5684.8,293.537,678.417,'Dalaran Visitor'),
(32601,2,5684.8,293.537,678.417,'Dalaran Visitor'),
(32601,3,5747.12,324.974,673.387,'Dalaran Visitor'),
(32601,4,5789.12,356.173,672.099,'Dalaran Visitor'),
(32601,5,5802.1,371.188,671.09,'Dalaran Visitor'),
(32601,6,5823.94,406.387,666.15,'Dalaran Visitor'),
(32601,7,5829.2,430.961,660.949,'Dalaran Visitor'),
(32601,8,5827.39,436.338,659.402,'Dalaran Visitor'),
(32602,1,5843.6,249.131,671.836,'Dalaran Visitor'),
(32602,2,5834.95,283.034,670.949,'Dalaran Visitor'),
(32602,3,5826.04,316.863,669.909,'Dalaran Visitor'),
(32602,4,5816.48,350.5,668.479,'Dalaran Visitor'),
(32602,5,5802.57,402.222,664.969,'Dalaran Visitor'),
(32602,6,5804.38,425.957,658.787,'Dalaran Visitor');

-- 4. Scripts: fly in, land on the last point, dismount, walk into the city, despawn.
UPDATE `creature_template` SET `AIName`='SmartAI',`InhabitType`=7 WHERE `entry` IN (32596,32597,32598,32600,32601,32602);
DELETE FROM `smart_scripts` WHERE (`entryorguid` IN (32596,32597,32598,32600,32601,32602) AND `source_type`=0) OR (`entryorguid`=3259600 AND `source_type`=9);
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(32596,0,0,1,25,0,100,0,0,0,0,0,0,'',119,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Dalaran Visitor - On Reset - Set Can Fly'),
(32596,0,1,2,61,0,100,0,0,0,0,0,0,'',60,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Dalaran Visitor - On Reset - Disable Gravity'),
(32596,0,2,3,61,0,100,0,0,0,0,0,0,'',48,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Dalaran Visitor - On Reset - Set Active'),
(32596,0,3,0,61,0,100,0,0,0,0,0,0,'',53,1,32596,0,0,0,0,1,0,0,0,0,0,0,0,'Dalaran Visitor - On Reset - Start Flight Path'),
(32596,0,4,5,40,0,100,0,8,0,0,0,0,'',119,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Dalaran Visitor - On Last Point - Set Can Fly Off'),
(32596,0,5,6,61,0,100,0,0,0,0,0,0,'',60,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Dalaran Visitor - On Last Point - Enable Gravity'),
(32596,0,6,0,61,0,100,0,0,0,0,0,0,'',80,3259600,2,0,0,0,0,1,0,0,0,0,0,0,0,'Dalaran Visitor - On Last Point - Run Script'),
(32597,0,0,1,25,0,100,0,0,0,0,0,0,'',119,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Dalaran Visitor - On Reset - Set Can Fly'),
(32597,0,1,2,61,0,100,0,0,0,0,0,0,'',60,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Dalaran Visitor - On Reset - Disable Gravity'),
(32597,0,2,3,61,0,100,0,0,0,0,0,0,'',48,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Dalaran Visitor - On Reset - Set Active'),
(32597,0,3,0,61,0,100,0,0,0,0,0,0,'',53,1,32597,0,0,0,0,1,0,0,0,0,0,0,0,'Dalaran Visitor - On Reset - Start Flight Path'),
(32597,0,4,5,40,0,100,0,8,0,0,0,0,'',119,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Dalaran Visitor - On Last Point - Set Can Fly Off'),
(32597,0,5,6,61,0,100,0,0,0,0,0,0,'',60,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Dalaran Visitor - On Last Point - Enable Gravity'),
(32597,0,6,0,61,0,100,0,0,0,0,0,0,'',80,3259600,2,0,0,0,0,1,0,0,0,0,0,0,0,'Dalaran Visitor - On Last Point - Run Script'),
(32598,0,0,1,25,0,100,0,0,0,0,0,0,'',119,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Dalaran Visitor - On Reset - Set Can Fly'),
(32598,0,1,2,61,0,100,0,0,0,0,0,0,'',60,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Dalaran Visitor - On Reset - Disable Gravity'),
(32598,0,2,3,61,0,100,0,0,0,0,0,0,'',48,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Dalaran Visitor - On Reset - Set Active'),
(32598,0,3,0,61,0,100,0,0,0,0,0,0,'',53,1,32598,0,0,0,0,1,0,0,0,0,0,0,0,'Dalaran Visitor - On Reset - Start Flight Path'),
(32598,0,4,5,40,0,100,0,8,0,0,0,0,'',119,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Dalaran Visitor - On Last Point - Set Can Fly Off'),
(32598,0,5,6,61,0,100,0,0,0,0,0,0,'',60,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Dalaran Visitor - On Last Point - Enable Gravity'),
(32598,0,6,0,61,0,100,0,0,0,0,0,0,'',80,3259600,2,0,0,0,0,1,0,0,0,0,0,0,0,'Dalaran Visitor - On Last Point - Run Script'),
(32600,0,0,1,25,0,100,0,0,0,0,0,0,'',119,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Dalaran Visitor - On Reset - Set Can Fly'),
(32600,0,1,2,61,0,100,0,0,0,0,0,0,'',60,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Dalaran Visitor - On Reset - Disable Gravity'),
(32600,0,2,3,61,0,100,0,0,0,0,0,0,'',48,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Dalaran Visitor - On Reset - Set Active'),
(32600,0,3,0,61,0,100,0,0,0,0,0,0,'',53,1,32600,0,0,0,0,1,0,0,0,0,0,0,0,'Dalaran Visitor - On Reset - Start Flight Path'),
(32600,0,4,5,40,0,100,0,7,0,0,0,0,'',119,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Dalaran Visitor - On Last Point - Set Can Fly Off'),
(32600,0,5,6,61,0,100,0,0,0,0,0,0,'',60,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Dalaran Visitor - On Last Point - Enable Gravity'),
(32600,0,6,0,61,0,100,0,0,0,0,0,0,'',80,3259600,2,0,0,0,0,1,0,0,0,0,0,0,0,'Dalaran Visitor - On Last Point - Run Script'),
(32601,0,0,1,25,0,100,0,0,0,0,0,0,'',119,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Dalaran Visitor - On Reset - Set Can Fly'),
(32601,0,1,2,61,0,100,0,0,0,0,0,0,'',60,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Dalaran Visitor - On Reset - Disable Gravity'),
(32601,0,2,3,61,0,100,0,0,0,0,0,0,'',48,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Dalaran Visitor - On Reset - Set Active'),
(32601,0,3,0,61,0,100,0,0,0,0,0,0,'',53,1,32601,0,0,0,0,1,0,0,0,0,0,0,0,'Dalaran Visitor - On Reset - Start Flight Path'),
(32601,0,4,5,40,0,100,0,8,0,0,0,0,'',119,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Dalaran Visitor - On Last Point - Set Can Fly Off'),
(32601,0,5,6,61,0,100,0,0,0,0,0,0,'',60,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Dalaran Visitor - On Last Point - Enable Gravity'),
(32601,0,6,0,61,0,100,0,0,0,0,0,0,'',80,3259600,2,0,0,0,0,1,0,0,0,0,0,0,0,'Dalaran Visitor - On Last Point - Run Script'),
(32602,0,0,1,25,0,100,0,0,0,0,0,0,'',119,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Dalaran Visitor - On Reset - Set Can Fly'),
(32602,0,1,2,61,0,100,0,0,0,0,0,0,'',60,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Dalaran Visitor - On Reset - Disable Gravity'),
(32602,0,2,3,61,0,100,0,0,0,0,0,0,'',48,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Dalaran Visitor - On Reset - Set Active'),
(32602,0,3,0,61,0,100,0,0,0,0,0,0,'',53,1,32602,0,0,0,0,1,0,0,0,0,0,0,0,'Dalaran Visitor - On Reset - Start Flight Path'),
(32602,0,4,5,40,0,100,0,6,0,0,0,0,'',119,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Dalaran Visitor - On Last Point - Set Can Fly Off'),
(32602,0,5,6,61,0,100,0,0,0,0,0,0,'',60,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Dalaran Visitor - On Last Point - Enable Gravity'),
(32602,0,6,0,61,0,100,0,0,0,0,0,0,'',80,3259600,2,0,0,0,0,1,0,0,0,0,0,0,0,'Dalaran Visitor - On Last Point - Run Script'),
(3259600,9,0,0,0,0,100,0,1500,1500,0,0,0,'',43,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Dalaran Visitor - Script - Dismount'),
(3259600,9,1,0,0,0,100,0,1500,1500,0,0,0,'',69,1,0,0,0,0,0,8,0,0,0,5830.49,513.89,657.75,0,'Dalaran Visitor - Script - Walk into the city'),
(3259600,9,2,0,0,0,100,0,11000,11000,0,0,0,'',41,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Dalaran Visitor - Script - Despawn');

SELECT
  (SELECT COUNT(*) FROM `creature` WHERE `id` IN (32596,32597,32598,32600,32601,32602)) AS visitors,
  (SELECT COUNT(*) FROM `waypoints` WHERE `entry` IN (32596,32597,32598,32600,32601,32602)) AS flight_points,
  (SELECT COUNT(*) FROM `smart_scripts` WHERE `entryorguid` IN (32596,32597,32598,32600,32601,32602,3259600)) AS script_rows;
