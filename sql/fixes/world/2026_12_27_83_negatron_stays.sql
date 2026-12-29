-- You, Robot (10248) follow-up to _82: Negatron arrived and yelled, then ran back to the spot he was summoned at.
-- A summoned creature's home is where it appeared, so when he left combat (or never got a target) he walked all
-- the way home. Now his arrival point near the Proving Grounds becomes his home when the path ends, and he looks
-- for the robot within 100 yd (was 60) when he turns hostile.
DELETE FROM `smart_scripts` WHERE `entryorguid`=1985101 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(1985101,9,0,0,0,0,100,0,0,0,0,0,0,'',101,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Negatron - List - Set Home Position here (stay at the Proving Grounds)'),
(1985101,9,1,0,0,0,100,0,2000,2000,0,0,0,'',66,0,0,0,0,0,0,19,19832,60,0,0,0,0,0,'Negatron - List - Face Doctor Vomisa'),
(1985101,9,2,0,0,0,100,0,150,150,0,0,0,'',1,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Negatron - List - Say Line 1 (I AM DEATH)'),
(1985101,9,3,0,0,0,100,0,6000,6000,0,0,0,'',19,768,0,0,0,0,0,1,0,0,0,0,0,0,0,'Negatron - List - Remove Immune To PC/NPC'),
(1985101,9,4,0,0,0,100,0,0,0,0,0,0,'',49,0,0,0,0,0,0,19,19849,100,0,0,0,0,0,'Negatron - List - Attack Scrap Reaver X6000');

SELECT 'negatron_home' AS `check`,
  (SELECT COUNT(*) FROM `smart_scripts` WHERE `entryorguid`=1985101 AND `source_type`=9 AND `action_type`=101) AS `set_home_rows`;
