-- The Cipher of Damnation - Borak's Charge (10578), Shadowmoon Valley: Ruul the Darkener 21315.
-- TDB 8.3.7 and AzerothCore agree: Ruul flies a long patrol (path 21315) from the sky over the Netherwing Fields down
-- along the quest area, and his Netherdrake 22106 is summoned only when he dies. Ours: my 2026_12_29_76 put Ruul on
-- TDB's spawn spot (125 yd up), but his script had no flight or patrol, so he just hung in the sky out of sight; a
-- static Netherdrake stood on the ground away from the quest area. Now: TDB script (fly on, patrol, aggro lines, death
-- summon), TDB flight/flags, drake as TDB (summoned, attacks), static drake removed. Path 21315 is already in our
-- waypoints (same 47 points as TDB). Safe to run twice.

UPDATE `creature_template` SET `AIName`='SmartAI', `InhabitType`=4, `unit_flags`=33280 WHERE `entry`=21315;
UPDATE `creature` SET `position_x`=-3761.74, `position_y`=1081.67, `position_z`=125.316, `orientation`=4.5238, `spawndist`=0, `MovementType`=0, `spawntimesecs`=300 WHERE `guid`=73715 AND `id`=21315;
DELETE FROM `creature_addon` WHERE `guid`=372906;
DELETE FROM `creature` WHERE `guid`=372906 AND `id`=22106;

DELETE FROM `smart_scripts` WHERE `entryorguid` IN (21315,22106) AND `source_type`=0;
DELETE FROM `smart_scripts` WHERE `entryorguid`=2131500 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(21315,0,0,1,11,0,100,512,0,0,0,0,0,'',53,0,21315,0,0,0,2,1,0,0,0,0,0,0,0,'Ruul the Darkener - On Spawn - Start Waypoint'),
(21315,0,1,0,61,0,100,512,0,0,0,0,0,'',60,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Ruul the Darkener - On Spawn - Disable Gravity (fly)'),
(21315,0,2,0,40,0,100,512,47,21315,0,0,0,'',53,0,21315,0,0,0,2,1,0,0,0,0,0,0,0,'Ruul the Darkener - On Waypoint 47 Reached - Restart Waypoint'),
(21315,0,3,0,4,0,100,512,0,0,0,0,0,'',80,2131500,2,0,0,0,0,1,0,0,0,0,0,0,0,'Ruul the Darkener - On Aggro - Run Script'),
(21315,0,4,0,6,0,100,0,0,0,0,0,0,'',85,38343,1,0,0,0,0,1,0,0,0,0,0,0,0,'Ruul the Darkener - On Death - Invoker Cast Summon Ruul''s Netherdrake'),
(21315,0,5,0,0,0,100,0,3000,3000,6000,6000,0,'',11,36073,0,0,0,0,0,2,0,0,0,0,0,0,0,'Ruul the Darkener - In Combat - Cast Spellbreaker'),
(21315,0,6,0,0,0,100,0,5000,5000,5000,5000,0,'',11,39153,0,0,0,0,0,2,0,0,0,0,0,0,0,'Ruul the Darkener - In Combat - Cast Darkfury'),
(21315,0,7,0,0,0,100,0,1000,1000,4000,4000,0,'',11,15284,0,0,0,0,0,2,0,0,0,0,0,0,0,'Ruul the Darkener - In Combat - Cast Cleave'),
(2131500,9,0,0,0,0,100,0,0,0,0,0,0,'',1,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Ruul the Darkener - On Script - Say Line 1'),
(2131500,9,1,0,0,0,100,0,5000,5000,0,0,0,'',1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Ruul the Darkener - On Script - Say Line 0'),
(22106,0,0,0,0,0,100,0,3000,3000,5000,5000,0,'',11,38344,0,0,0,0,0,2,0,0,0,0,0,0,0,'Ruul''s Netherdrake - In Combat - Cast Arcane Blast'),
(22106,0,1,0,0,0,100,0,3000,3000,10000,10000,0,'',11,36513,0,0,0,0,0,1,0,0,0,0,0,0,0,'Ruul''s Netherdrake - In Combat - Cast Intangible Presence'),
(22106,0,2,0,54,0,100,512,0,0,0,0,0,'',49,0,0,0,0,0,0,21,25,0,0,0,0,0,0,'Ruul''s Netherdrake - On Just Summoned - Attack Closest Player');

SELECT 'ruul' AS `check`,
 (SELECT COUNT(*) FROM `smart_scripts` WHERE `entryorguid` IN (21315,2131500,22106)) AS `rows_13`,
 (SELECT COUNT(*) FROM `creature` WHERE `id`=22106) AS `static_drakes_0`,
 (SELECT COUNT(*) FROM `waypoints` WHERE `entry`=21315) AS `path_points_47`;
