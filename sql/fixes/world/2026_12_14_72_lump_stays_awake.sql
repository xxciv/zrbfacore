-- Not On My Watch! 9918 (Nagrand), Herald 2026-12-14. Follow-up to 2026_12_13_75.
-- Found (Four): Lump stands and fights now, but lies straight back down when he gives up.
-- His give-up script ended with Evade; reaching home runs his On Reset event, which casts
-- Sleeping Sleep again. Now he stops combat where he stands and stays awake to talk; 3 minutes
-- later he turns back to his own faction and goes home, where he falls asleep for the next player.
DELETE FROM `smart_scripts` WHERE `entryorguid`=1835100 AND `source_type`=9 AND `id` IN (4,6,7);
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(1835100,9,4,0,0,0,100,0,0,0,0,0,27,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Lump - Script - Stop Combat (stay awake to talk)'),
(1835100,9,6,0,0,0,100,0,180000,180000,0,0,2,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Lump - Script - After 3 min - Restore Default Faction'),
(1835100,9,7,0,0,0,100,0,0,0,0,0,24,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Lump - Script - Evade (go home, sleep again)');
