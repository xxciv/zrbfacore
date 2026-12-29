-- Nexus-King Salhadaar (10408, Netherstorm): Salhadaar never turned hostile after the three Protectorate Disruptors.
-- * Template unit_flags were garbage (0x1FFFF40: IMMUNE_TO_PC, PACIFIED, STUNNED, ... but no NOT_SELECTABLE) -> TDB 0x2000040.
-- * TDB's own wake-up never fires: its out-of-combat rows need event phase 1-2, raised only by set data 1 1 that the
--   Disruptor sends to TDB guid 72462 (ours 77673), and even then one Disruptor would be enough.
--   AzerothCore's way is used instead: once no Salaadin's Energy Ball 20769 is alive within 60 yd he speaks, casts
--   Salaadin's Overspark, turns hostile (1796), becomes selectable and attacks the closest player. TDB combat kept.
-- * Disruptor GO 184561 / Energy Ball: dump pair (data 0 1 to target 11 with no range, ball dies) -> TDB: disruptor sets
--   data 1 1 on the closest ball (20 yd, AC), ball despawns; balls cast Salaadin's Tesla on him again (TDB visual).
-- * Respawns as TDB: Salhadaar 900 -> 300 s, balls 600 -> 300 s.
UPDATE `creature_template` SET `unit_flags`=33554496 WHERE `entry`=20454;
UPDATE `creature` SET `spawntimesecs`=300 WHERE `guid` IN (77673,92030,92031,92032);

DELETE FROM `smart_scripts` WHERE `entryorguid` IN (20454,20769) AND `source_type`=0;
DELETE FROM `smart_scripts` WHERE `entryorguid`=184561 AND `source_type`=1;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(20454,0,0,1,1,0,100,1,1000,1000,5000,5000,0,'',1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Nexus-King Salhadaar - Out of Combat - Say Line 0 (no Energy Ball alive within 60 yd, condition) (No Repeat)'),
(20454,0,1,2,61,0,100,0,0,0,0,0,0,'',11,35684,0,0,0,0,0,1,0,0,0,0,0,0,0,'Nexus-King Salhadaar - Link - Cast Salaadin''s Overspark'),
(20454,0,2,3,61,0,100,0,0,0,0,0,0,'',2,1796,0,0,0,0,0,1,0,0,0,0,0,0,0,'Nexus-King Salhadaar - Link - Set Faction 1796'),
(20454,0,3,4,61,0,100,0,0,0,0,0,0,'',19,33554432,0,0,0,0,0,1,0,0,0,0,0,0,0,'Nexus-King Salhadaar - Link - Remove Flag Not Selectable'),
(20454,0,4,0,61,0,100,0,0,0,0,0,0,'',49,0,0,0,0,0,0,21,50,0,0,0,0,0,0,'Nexus-King Salhadaar - Link - Attack Closest Player'),
(20454,0,5,0,0,0,100,0,5000,10000,15000,25000,0,'',11,36533,0,0,0,0,0,1,0,0,0,0,0,0,0,'Nexus-King Salhadaar - In Combat - Cast Gravity Flux'),
(20454,0,6,7,2,0,100,1,5,25,0,0,0,'',11,36848,0,0,0,0,0,1,0,0,0,0,0,0,0,'Nexus-King Salhadaar - Between 5-25% Health - Cast Mirror Image (No Repeat)'),
(20454,0,7,0,61,0,100,0,0,0,0,0,0,'',11,36847,0,0,0,0,0,1,0,0,0,0,0,0,0,'Nexus-King Salhadaar - Link - Cast Mirror Image'),
(20454,0,8,0,0,0,100,0,15000,25000,10000,30000,0,'',11,36527,0,0,0,0,0,5,0,0,0,0,0,0,0,'Nexus-King Salhadaar - In Combat - Cast Stasis'),
(20454,0,9,10,7,0,100,512,0,0,0,0,0,'',2,35,0,0,0,0,0,1,0,0,0,0,0,0,0,'Nexus-King Salhadaar - On Evade - Set Faction 35'),
(20454,0,10,11,61,0,100,512,0,0,0,0,0,'',18,33554432,0,0,0,0,0,1,0,0,0,0,0,0,0,'Nexus-King Salhadaar - Link - Set Flag Not Selectable'),
(20454,0,11,0,61,0,100,512,0,0,0,0,0,'',45,1,1,0,0,0,0,11,21425,20,0,0,0,0,0,'Nexus-King Salhadaar - Link - Set Data 1 1 on Mirror Images (despawn)'),
(20769,0,0,0,11,0,100,1,0,0,0,0,0,'',11,32566,0,0,0,0,0,1,0,0,0,0,0,0,0,'Salaadin''s Energy Ball - On Respawn - Cast Purple Banish State (No Repeat)'),
(20769,0,1,0,1,0,100,0,5000,5000,5000,5000,0,'',11,35515,0,0,0,0,0,11,20454,60,0,0,0,0,0,'Salaadin''s Energy Ball - Out of Combat - Cast Salaadin''s Tesla'),
(20769,0,2,0,38,0,100,512,1,1,0,0,0,'',41,100,0,0,0,0,0,1,0,0,0,0,0,0,0,'Salaadin''s Energy Ball - On Data Set 1 1 - Despawn In 100 ms'),
(184561,1,0,0,60,0,100,1,1000,1000,0,0,0,'',45,1,1,0,0,0,0,19,20769,20,0,0,0,0,0,'Protectorate Disruptor - On Update - Set Data 1 1 on closest Energy Ball (No Repeat)');

DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId`=22 AND `SourceGroup`=1 AND `SourceEntry`=20454 AND `SourceId`=0;
INSERT INTO `conditions` (`SourceTypeOrReferenceId`, `SourceGroup`, `SourceEntry`, `SourceId`, `ElseGroup`, `ConditionTypeOrReference`, `ConditionTarget`, `ConditionValue1`, `ConditionValue2`, `ConditionValue3`, `NegativeCondition`, `ErrorType`, `ErrorTextId`, `ScriptName`, `Comment`) VALUES
(22,1,20454,0,0,29,1,20769,60,0,1,0,0,'','Nexus-King Salhadaar wakes only when no Salaadin''s Energy Ball is alive within 60 yd');

SELECT 'nexus_king_salhadaar' AS `check`,
 (SELECT `unit_flags` FROM `creature_template` WHERE `entry`=20454) AS `unit_flags`,
 (SELECT COUNT(*) FROM `smart_scripts` WHERE (`entryorguid` IN (20454,20769) AND `source_type`=0) OR (`entryorguid`=184561 AND `source_type`=1)) AS `sai_rows`,
 (SELECT COUNT(*) FROM `conditions` WHERE `SourceTypeOrReferenceId`=22 AND `SourceEntry`=20454) AS `wake_condition`;
