-- Shadowmoon Valley event-wiring check (2026-12-18): Illidan's two scripted appearances had no script of their own.
-- Illidan Stormrage 23467 (summoned by Overlord Mor'ghor's list 2313900, Netherwing "Lord Illidan Stormrage") and
-- Illidan's Presence 22865 (summoned by Akama's list 2170002). Both lists match TDB; only the summoned NPCs lacked
-- TDB SAI. Imported: Illidan arrives with a red lightning bolt; the Presence takes shadowform and answers Akama's
-- set-data cues with emotes. TDB's Fel Fire trap GO 185520 (no despawn time) is left out so it can't linger.
DELETE FROM `smart_scripts` WHERE `entryorguid`=22865 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(22865,0,0,0,54,0,100,512,0,0,0,0,0,'',11,37816,0,0,0,0,0,1,0,0,0,0,0,0,0,'Illidans Presence- On Just Summoned - Cast Shadowform'),
(22865,0,1,0,38,0,100,0,1,1,0,0,0,'',5,5,0,0,0,0,0,1,0,0,0,0,0,0,0,'Illidans Presence- On Data Set - Play Emote OneShotExclamation (5)'),
(22865,0,2,0,38,0,100,0,2,2,0,0,0,'',5,53,0,0,0,0,0,1,0,0,0,0,0,0,0,'Illidans Presence- On Data Set - Play Emote OneShotBattleRoar (53)');
DELETE FROM `smart_scripts` WHERE `entryorguid`=23467 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(23467,0,0,0,54,0,100,512,0,0,0,0,0,'',80,2346700,0,0,0,0,0,1,0,0,0,0,0,0,0,'Illidan - Just summoned - Action List');
DELETE FROM `smart_scripts` WHERE `entryorguid`=2346700 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(2346700,9,0,0,0,0,100,0,300,300,0,0,0,'',11,39990,0,0,0,0,0,1,0,0,0,0,0,0,0,'Illidan - Action List - cast');
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=23467 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=22865 AND `ScriptName`='';
