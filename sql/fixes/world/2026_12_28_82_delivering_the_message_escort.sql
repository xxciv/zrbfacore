-- Delivering the Message (10406, Netherstorm): the Protectorate Demolitionist 20802 that Image of Commander Ameer
-- summons had faction 14 (hostile, players could attack the man they escort) and a dump script that waited for
-- waypoint 10 on an 8-point path, so he stopped at the conduits and nothing more happened. TDB's escort imported:
-- pauses and lines along the way, plants the disruptor at point 7 while two Nexus-Stalkers attack, runs to point 8,
-- completes the event for players within 40 yd (TDB: closest player within 15 yd); target 18 = all players within param1 yd and teleports away.
-- Faction 1795 (Protectorate) as TDB. Our waypoints 20802 already equal TDB's.
UPDATE `creature_template` SET `faction`=1795 WHERE `entry`=20802;
DELETE FROM `smart_scripts` WHERE `entryorguid`=20802 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(20802,0,0,0,54,0,100,512,0,0,0,0,0,'',1,0,4000,0,0,0,0,1,0,0,0,0,0,0,0,'Protectorate Demolitionist - Just Summoned - Say 0'),
(20802,0,1,0,52,0,100,512,0,20802,0,0,0,'',53,0,20802,0,0,0,0,1,0,0,0,0,0,0,0,'Protectorate Demolitionist - Text Over - Start Wp'),
(20802,0,2,3,40,0,100,512,3,20802,0,0,0,'',54,4000,0,0,0,0,0,1,0,0,0,0,0,0,0,'Protectorate Demolitionist - Reached WP 3 - Pause Wp'),
(20802,0,3,0,61,0,100,512,0,0,0,0,0,'',1,1,5000,0,0,0,0,1,0,0,0,0,0,0,0,'Protectorate Demolitionist - Link Event - Say 1'),
(20802,0,4,5,40,0,100,512,5,20802,0,0,0,'',54,4000,0,0,0,0,0,1,0,0,0,0,0,0,0,'Protectorate Demolitionist - Reached WP 5 - Pause Wp'),
(20802,0,5,0,61,0,100,512,0,0,0,0,0,'',1,2,4000,0,0,0,0,1,0,0,0,0,0,0,0,'Protectorate Demolitionist - Link Event - Say 2'),
(20802,0,6,7,40,0,100,512,7,20802,0,0,0,'',54,10000,0,0,0,0,0,1,0,0,0,0,0,0,0,'Protectorate Demolitionist - Reached WP 7 - Pause Wp'),
(20802,0,7,0,61,0,100,512,0,0,0,0,0,'',80,2080200,0,0,0,0,0,1,0,0,0,0,0,0,0,'Protectorate Demolitionist - Link - Start Script'),
(20802,0,8,9,40,0,100,512,8,20802,0,0,0,'',54,10000,0,0,0,0,0,1,0,0,0,0,0,0,0,'Protectorate Demolitionist - Reached WP 8 - Pause Wp'),
(20802,0,9,10,61,0,100,512,0,0,0,0,0,'',1,5,6000,0,0,0,0,1,0,0,0,0,0,0,0,'Protectorate Demolitionist - Link - Say 5'),
(20802,0,10,0,61,0,100,512,0,0,0,0,0,'',15,10406,0,0,0,0,0,18,40,0,0,0,0,0,0,'Protectorate Demolitionist - Link - Complete Quest'),
(20802,0,11,12,52,0,100,0,5,20802,0,0,0,'',11,35517,0,0,0,0,0,1,0,0,0,0,0,0,0,'Protectorate Demolitionist - Text Over - cast teleportaion visual'),
(20802,0,12,0,61,0,100,512,0,0,0,0,0,'',41,2000,0,0,0,0,0,1,0,0,0,0,0,0,0,'Protectorate Demolitionist - Text Over - despawn'),
(20802,0,13,0,4,0,100,0,0,0,0,0,0,'',1,6,0,0,0,0,0,1,0,0,0,0,0,0,0,'Protectorate Demolitionist - On aggro - talk');
DELETE FROM `smart_scripts` WHERE `entryorguid`=2080200 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(2080200,9,0,0,0,0,100,0,0,0,0,0,0,'',1,3,14000,0,0,0,0,1,0,0,0,0,0,0,0,'Protectorate Demolitionist - Script - Say 3'),
(2080200,9,1,0,0,0,100,0,500,500,0,0,0,'',5,28,0,0,0,0,0,1,0,0,0,0,0,0,0,'Protectorate Demolitionist - Script - Emote Work'),
(2080200,9,2,0,0,0,100,0,3500,3500,0,0,0,'',12,20474,2,30000,1,0,0,8,0,0,0,3866.84,2321.75,113.736,0.120686,'Protectorate Demolitionist - Script - Summon Nexus-Stalker'),
(2080200,9,3,0,0,0,100,0,0,0,0,0,0,'',12,20474,2,30000,1,0,0,8,0,0,0,3879.27,2321.94,115.065,3.13727,'Protectorate Demolitionist - Script - Summon Nexus-Stalker'),
(2080200,9,4,0,0,0,100,0,6000,6000,0,0,0,'',1,4,4000,0,0,0,0,1,0,0,0,0,0,0,0,'Protectorate Demolitionist - Script - Say 4'),
(2080200,9,5,0,0,0,100,0,0,0,0,0,0,'',59,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Protectorate Demolitionist - Script - Run'),
(2080200,9,6,0,0,0,100,0,0,0,0,0,0,'',65,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Protectorate Demolitionist - Script - Resume WP'),
(2080200,9,7,0,0,0,100,0,0,0,0,0,0,'',5,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Protectorate Demolitionist - Script - Emote Work');
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=20802;

SELECT 'delivering_the_message' AS `check`,
 (SELECT `faction` FROM `creature_template` WHERE `entry`=20802) AS `faction`,
 (SELECT COUNT(*) FROM `smart_scripts` WHERE (`entryorguid`=20802 AND `source_type`=0) OR (`entryorguid`=2080200 AND `source_type`=9)) AS `sai_rows`,
 (SELECT COUNT(*) FROM `smart_scripts` WHERE `entryorguid`=20802 AND `source_type`=0 AND `action_type`=15 AND `target_type`=18) AS `credit_rows`;
