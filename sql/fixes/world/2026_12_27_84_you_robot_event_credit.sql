-- You, Robot (10248) follow-up to _82: the kill objective showed complete but the quest never finished. The quest
-- has SpecialFlags 2 (needs an "event happened" credit as well), which TDB gives with Negatron's on-death
-- action 15. AzerothCore's success list (used in _82) only gives the kill credit, so add the event credit there
-- for the same stored party, plus TDB's own on-death row for the killer.
DELETE FROM `smart_scripts` WHERE `entryorguid`=1984900 AND `source_type`=9 AND `id`=6;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(1984900,9,6,0,0,0,100,512,0,0,0,0,0,'',15,10248,0,0,0,0,0,12,1,0,0,0,0,0,0,'Scrap Reaver X6000 - List - Quest Event Credit You, Robot (stored party)');
DELETE FROM `smart_scripts` WHERE `entryorguid`=19851 AND `source_type`=0 AND `id`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(19851,0,9,0,6,0,100,0,0,0,0,0,0,'',15,10248,0,0,0,0,0,7,0,0,0,0,0,0,0,'Negatron - On Death - Quest Event Credit You, Robot (TDB)');

SELECT 'you_robot_credit' AS `check`,
  (SELECT COUNT(*) FROM `smart_scripts` WHERE ((`entryorguid`=1984900 AND `source_type`=9) OR (`entryorguid`=19851 AND `source_type`=0)) AND `action_type`=15) AS `event_credit_rows`;
