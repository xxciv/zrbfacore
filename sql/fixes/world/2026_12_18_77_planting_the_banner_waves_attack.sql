-- Planting the Banner 10518 (Four, 2026-12-18, screenshot): the banner's waves (event 13666) and Gurn Grubnosh are
-- summoned at the foot of the Northmaul Tower (TDB 8.3.7 and 12.1 coordinates) and just stood there, 30+ yards below
-- the player on the tower top, so Gurn never came for his helm. Neither TDB nor our data gave them anything to do
-- once summoned. Each wave creature now attacks whoever planted the banner as soon as it is summoned (event 54 only
-- fires for summons, so the static Bloodmaul spawns of these entries are unchanged).
DELETE FROM `smart_scripts` WHERE `source_type`=0 AND `event_type`=54 AND `entryorguid` IN (19952,19956,19991,20116,21238,21294);
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(19952,0,3,0,54,0,100,0,0,0,0,0,0,'',49,0,0,0,0,0,0,7,0,0,0,0,0,0,0,'Bloodmaul Geomancer - On Just Summoned - Attack Summoner (Planting the Banner)'),
(19956,0,0,0,54,0,100,0,0,0,0,0,0,'',49,0,0,0,0,0,0,7,0,0,0,0,0,0,0,'Bloodmaul Lookout - On Just Summoned - Attack Summoner (Planting the Banner)'),
(19991,0,5,0,54,0,100,0,0,0,0,0,0,'',49,0,0,0,0,0,0,7,0,0,0,0,0,0,0,'Bloodmaul Brute - On Just Summoned - Attack Summoner (Planting the Banner)'),
(20116,0,2,0,54,0,100,0,0,0,0,0,0,'',49,0,0,0,0,0,0,7,0,0,0,0,0,0,0,'Gurn Grubnosh - On Just Summoned - Attack Summoner (Planting the Banner)'),
(21238,0,4,0,54,0,100,0,0,0,0,0,0,'',49,0,0,0,0,0,0,7,0,0,0,0,0,0,0,'Bloodmaul Drudger - On Just Summoned - Attack Summoner (Planting the Banner)'),
(21294,0,2,0,54,0,100,0,0,0,0,0,0,'',49,0,0,0,0,0,0,7,0,0,0,0,0,0,0,'Bloodmaul Goon - On Just Summoned - Attack Summoner (Planting the Banner)');
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry` IN (19952,19956,19991,20116,21238,21294) AND `ScriptName`='';
