-- Meeting at the Blackwing Coven (10722): Kolphis Darkscale 22019 back to TDB 8.3.7.
-- The dump gave the living NPC dynamicflags 4 (LOOTABLE; TDB 0), which can block talking to him,
-- and stacked a second set of SmartAI rows on his (duplicate ids 0 and 2, an Enrage at 30% next to
-- TDB's at 25%). Replace them with TDB's four rows (gossip credit on menu 8439, Whirlwind, Enrage).
UPDATE `creature_template` SET `dynamicflags`=0 WHERE `entry`=22019;

DELETE FROM `smart_scripts` WHERE `entryorguid`=22019 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(22019,0,0,0,62,0,100,512,8439,0,0,0,0,'',15,10722,0,0,0,0,0,7,0,0,0,0,0,0,0,'Kolphis Darkscale - On Gossip Option 0 Selected - Quest Credit ''Meeting at the Blackwing Coven'''),
(22019,0,1,0,0,0,50,0,3000,3000,8000,8000,0,'',11,37704,0,0,0,0,0,2,0,0,0,0,0,0,0,'Kolphis Darkscale - In Combat - Cast ''Whirlwind'''),
(22019,0,2,3,2,0,100,1,0,25,0,0,0,'',1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Kolphis Darkscale - Between 0-25% Health - Say Line 0 (No Repeat)'),
(22019,0,3,0,61,0,100,1,0,0,0,0,0,'',11,8599,0,0,0,0,0,1,0,0,0,0,0,0,0,'Kolphis Darkscale - Between 0-25% Health - Cast ''Enrage'' (No Repeat)');

SELECT 'kolphis' AS `check`, (SELECT `dynamicflags` FROM `creature_template` WHERE `entry`=22019) AS `dynflags`,
  (SELECT COUNT(*) FROM `smart_scripts` WHERE `entryorguid`=22019 AND `source_type`=0) AS `sai_rows`;
