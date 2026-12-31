-- Shadowmoon Valley follow-up (found by a game-wide scan after Getting the Bladespire Tanked, 2026-12-18): NPCs that
-- another script calls with Set Data but whose own SAI (dump) had no handler for it. Both callers match TDB 8.3.7.
-- Cyrukh the Firelord 21181 (The Cipher of Damnation 10588): Oronok Torn-heart's escort sets data 1 1 on him at the
--   end of his walk; the dump's Cyrukh only had combat spells and stood attackable from the start. TDB SAI: he is
--   immune until Oronok arrives, then walks in, attacks and calls Oronok's sons in; his death tells them.
-- Spirit of Ar'tor 21318: Ar'tor 21292 sets data 0 1 when his quest is turned in; the spirit's line never played.
DELETE FROM `smart_scripts` WHERE `entryorguid`=21181 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(21181,0,0,0,9,0,100,512,0,20,10000,15000,0,'',11,18945,2,0,0,0,0,7,0,0,0,0,0,0,0,'Cyrukh the Firelord <The Dirge of Karabor> - On Range - Cast Knock-Away'),
(21181,0,1,0,0,0,100,512,3000,5000,5000,11000,0,'',11,39429,2,0,0,0,0,5,0,0,0,0,0,0,0,'Cyrukh the Firelord <The Dirge of Karabor> - IC - Cast Fel Flamestrike'),
(21181,0,2,0,9,0,100,512,0,20,8000,13000,0,'',11,39425,2,0,0,0,0,5,0,0,0,0,0,0,0,'Cyrukh the Firelord <The Dirge of Karabor> - On Range - Cast Trample'),
(21181,0,3,0,11,0,100,512,0,0,0,0,0,'',18,768,0,0,0,0,0,1,0,0,0,0,0,0,0,'Cyrukh the Firelord <The Dirge of Karabor> - On Spawn - Set Unit Flags'),
(21181,0,4,0,38,0,100,512,1,1,0,0,0,'',53,0,21181,0,0,0,0,1,0,0,0,0,0,0,0,'Cyrukh the Firelord <The Dirge of Karabor> - On Data Set 1 1 - Start WP'),
(21181,0,5,6,40,0,100,512,1,21181,0,0,0,'',101,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Cyrukh the Firelord <The Dirge of Karabor> - On Reached WP1 - Set Home Position'),
(21181,0,6,7,61,0,100,512,0,0,0,0,0,'',19,768,0,0,0,0,0,1,0,0,0,0,0,0,0,'Cyrukh the Firelord <The Dirge of Karabor> - On Reached WP1 - Set Unit Flags'),
(21181,0,7,8,61,0,100,512,0,0,0,0,0,'',8,2,0,0,0,0,0,1,0,0,0,0,0,0,0,'Cyrukh the Firelord <The Dirge of Karabor> - On Reached WP1 - Set Aggresive'),
(21181,0,8,9,61,0,100,512,0,0,0,0,0,'',49,0,0,0,0,0,0,19,21685,0,0,0,0,0,0,'Cyrukh the Firelord <The Dirge of Karabor> - On Reached WP1 - Start Attack'),
(21181,0,9,10,61,0,100,512,0,0,0,0,0,'',45,2,2,0,0,0,0,19,21686,0,0,0,0,0,0,'Cyrukh the Firelord <The Dirge of Karabor> - On Reached WP1 - Start Attack'),
(21181,0,10,0,61,0,100,512,0,0,0,0,0,'',45,2,2,0,0,0,0,19,21687,0,0,0,0,0,0,'Cyrukh the Firelord <The Dirge of Karabor> - On Reached WP1 - Start Attack'),
(21181,0,11,0,1,0,100,0,0,0,15000,30000,0,'',1,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Cyrukh the Firelord <The Dirge of Karabor> - IC - Say'),
(21181,0,12,0,6,0,100,512,0,0,0,0,0,'',45,1,1,0,0,0,0,19,21024,0,0,0,0,0,0,'Cyrukh the Firelord <The Dirge of Karabor> - On Death - Set Data');
DELETE FROM `smart_scripts` WHERE `entryorguid`=21318 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(21318,0,0,0,38,0,100,0,0,1,0,0,0,'',1,0,0,0,0,0,0,21,30,0,0,0,0,0,0,'Spirit of Ar\'tor -On Data set - Talk'),
(21318,0,1,2,62,0,100,0,8288,0,0,0,0,'',85,36620,2,0,0,0,0,7,0,0,0,0,0,0,0,'Spirit of Ar\'tor - On Gossip Option 0 Selected - Invoker Cast Spirit of Ar\'tor'),
(21318,0,2,0,61,0,100,512,0,0,0,0,0,'',72,0,0,0,0,0,0,7,0,0,0,0,0,0,0,'Spirit of Ar\'tor - On Gossip Option 0 Selected - Close Gossip'),
(21318,0,3,0,19,0,100,0,10540,0,0,0,0,'',85,36620,2,0,0,0,0,7,0,0,0,0,0,0,0,'Spirit of Ar\'tor - On Quest Accept (10540) - Invoker Cast Spirit of Ar\'tor');
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=21181 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=21318 AND `ScriptName`='';
