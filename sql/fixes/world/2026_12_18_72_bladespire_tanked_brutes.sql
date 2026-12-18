-- Getting the Bladespire Tanked 10512 (Four, 2026-12-18): a planted Bloodmaul Brutebane Keg (spell 35129: keg GO
-- 184315 + Bloodmaul Brutebane Stout Trigger 21241) did nothing. The trigger's SAI sends data 1 1 to the closest
-- Bladespire Brute 19995, but the dump's Brute SAI (Bloodmaul Intoxication on its victim + Cleave) had no data-set,
-- distance or drink script, so no Brute ever came. TDB 8.3.7 SAI copied: on data 1 1 the Brute walks to the keg;
-- within 5 yd it drinks (texts 4/5, eat emotes, Bloodmaul Intoxication 35240), gives the keg's owner the 21241
-- credit and goes back to fighting. Aggro/death texts as TDB (death text only after Into the Soulgrinder 11000).
DELETE FROM `smart_scripts` WHERE `entryorguid`=19995 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(19995,0,1,0,4,0,35,0,0,0,0,0,0,'',1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Bladespire Brute - On Aggro - Say Text 0'),
(19995,0,2,0,0,0,100,0,9000,12000,8000,18000,0,'',11,15496,0,0,0,0,0,1,0,0,0,0,0,0,0,'Bladespire Brute - In Combat - Cast Cleave'),
(19995,0,0,0,6,0,100,0,0,0,0,0,0,'',1,1,0,0,0,0,0,2,0,0,0,0,0,0,0,'Bladespire Brute - On Death - Say text 1 CONDITIONED'),
(19995,0,4,5,75,1,100,512,0,21241,5,5000,0,'',22,2,0,0,0,0,0,1,0,0,0,0,0,0,0,'Bladespire Brute - On Creature Range - Set Phase 2'),
(19995,0,5,0,61,0,100,512,0,0,0,0,0,'',80,1999500,2,0,0,0,0,1,0,0,0,0,0,0,0,'Bladespire Brute - On Creature Range - Run Script'),
(19995,0,6,0,38,0,100,512,1,1,0,0,0,'',80,1999501,2,0,0,0,0,1,0,0,0,0,0,0,0,'Bladespire Brute - On Data Set 1 1 - Run Script 2');
DELETE FROM `smart_scripts` WHERE `entryorguid`=1999500 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(1999500,9,0,0,0,0,100,0,0,0,0,0,0,'',41,0,0,0,0,0,0,19,21241,0,0,0,0,0,0,'Bladespire Brute - Script - Despawn Trigger'),
(1999500,9,1,0,0,0,100,0,0,0,0,0,0,'',5,16,0,0,0,0,0,1,0,0,0,0,0,0,0,'Bladespire Brute - Script - Play Emote OneShotKneel (16)'),
(1999500,9,2,0,0,0,100,0,2000,2000,0,0,0,'',70,300,0,0,0,0,0,20,184315,0,0,0,0,0,0,'Bladespire Brute - Script - Despawn GO'),
(1999500,9,3,0,0,0,100,0,0,0,0,0,0,'',71,0,0,2703,0,0,0,1,0,0,0,0,0,0,0,'Bladespire Brute - Script - Update Virtual Item Slot ID 1'),
(1999500,9,4,0,0,0,100,0,0,0,0,0,0,'',1,4,0,0,0,0,0,1,0,0,0,0,0,0,0,'Bladespire Brute - Script - Say Line 4'),
(1999500,9,5,0,0,0,100,0,2000,2000,0,0,0,'',5,92,0,0,0,0,0,1,0,0,0,0,0,0,0,'Bladespire Brute - Script - Play Emote OneShotEatNoSheathe'),
(1999500,9,6,0,0,0,100,0,1000,1000,0,0,0,'',5,92,0,0,0,0,0,1,0,0,0,0,0,0,0,'Bladespire Brute - Script - Play Emote OneShotEatNoSheathe'),
(1999500,9,7,0,0,0,100,0,1000,1000,0,0,0,'',5,92,0,0,0,0,0,1,0,0,0,0,0,0,0,'Bladespire Brute - Script - Play Emote OneShotEatNoSheathe'),
(1999500,9,8,0,0,0,100,0,1000,1000,0,0,0,'',5,92,0,0,0,0,0,1,0,0,0,0,0,0,0,'Bladespire Brute - Script - Play Emote OneShotEatNoSheathe'),
(1999500,9,9,0,0,0,100,0,1000,1000,0,0,0,'',5,92,0,0,0,0,0,1,0,0,0,0,0,0,0,'Bladespire Brute - Script - Play Emote OneShotEatNoSheathe'),
(1999500,9,10,0,0,0,100,0,1000,1000,0,0,0,'',5,92,0,0,0,0,0,1,0,0,0,0,0,0,0,'Bladespire Brute - Script - Play Emote OneShotEatNoSheathe'),
(1999500,9,11,0,0,0,100,0,1000,1000,0,0,0,'',5,92,0,0,0,0,0,1,0,0,0,0,0,0,0,'Bladespire Brute - Script - Play Emote OneShotEatNoSheathe'),
(1999500,9,12,0,0,0,100,0,1000,1000,0,0,0,'',5,92,0,0,0,0,0,1,0,0,0,0,0,0,0,'Bladespire Brute - Script - Play Emote OneShotEatNoSheathe'),
(1999500,9,13,0,0,0,100,0,1000,1000,0,0,0,'',5,92,0,0,0,0,0,1,0,0,0,0,0,0,0,'Bladespire Brute - Script - Play Emote OneShotEatNoSheathe'),
(1999500,9,14,0,0,0,100,0,2000,2000,0,0,0,'',11,35240,0,0,0,0,0,1,0,0,0,0,0,0,0,'Bladespire Brute - Script - Cast Bloodmaul Intoxication'),
(1999500,9,15,0,0,0,100,0,0,0,0,0,0,'',71,0,0,14874,0,0,0,1,0,0,0,0,0,0,0,'Bladespire Brute - Script - Update Virtual Item Slot ID 1'),
(1999500,9,16,0,0,0,100,0,0,0,0,0,0,'',17,93,0,0,0,0,0,1,0,0,0,0,0,0,0,'Bladespire Brute - Script - Set Emote State 93'),
(1999500,9,17,0,0,0,100,0,0,0,0,0,0,'',33,21241,0,0,0,0,0,12,1,0,0,0,0,0,0,'Bladespire Brute - Script - Kill Credit'),
(1999500,9,18,0,0,0,100,0,0,0,0,0,0,'',1,5,0,0,0,0,0,1,0,0,0,0,0,0,0,'Bladespire Brute - Script - Say Line 5'),
(1999500,9,19,0,0,0,100,0,30000,30000,0,0,0,'',17,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Bladespire Brute - Script - Set Emote State 93'),
(1999500,9,20,0,0,0,100,0,0,0,0,0,0,'',22,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Bladespire Brute - Script - Set Phase 1'),
(1999500,9,21,0,0,0,100,0,0,0,0,0,0,'',8,2,0,0,0,0,0,1,0,0,0,0,0,0,0,'Bladespire Brute - Script - Set Aggresive'),
(1999500,9,22,0,0,0,100,0,0,0,0,0,0,'',24,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Bladespire Brute - Script - Evade');
DELETE FROM `smart_scripts` WHERE `entryorguid`=1999501 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(1999501,9,0,0,0,0,100,0,0,0,0,0,0,'',8,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Bladespire Brute - Script 2 - Set Defensive'),
(1999501,9,1,0,0,0,100,0,0,0,0,0,0,'',22,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Bladespire Brute - Script 2 - Set Set Phase 1'),
(1999501,9,2,0,0,0,100,0,0,0,0,0,0,'',69,0,0,0,0,0,0,19,21241,0,0,0,0,0,0,'Bladespire Brute - Script 2 - Move to Position');
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=19995 AND `ScriptName`='';
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId`=22 AND `SourceEntry`=19995 AND `SourceId`=0;
INSERT INTO `conditions` (`SourceTypeOrReferenceId`,`SourceGroup`,`SourceEntry`,`SourceId`,`ElseGroup`,`ConditionTypeOrReference`,`ConditionTarget`,`ConditionValue1`,`ConditionValue2`,`ConditionValue3`,`NegativeCondition`,`ErrorType`,`ErrorTextId`,`ScriptName`,`Comment`) VALUES
(22,1,19995,0,0,8,0,11000,0,0,0,0,0,'','SAI - Bladespire Brute says text on death if quest 11000 is rewarded');
