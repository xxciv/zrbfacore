-- World fixes: Netherstorm Sunfury Technicians, 2026-12-27 (Wayfarer)
-- The manaforge shutdown consoles (Shutting Down Manaforge quests) summon Sunfury Technicians and set data on them:
-- B'naar 1, Coruu 2, Duro 3. Each data value picks one of two one-point walk paths to the console (action 87, random list).
-- TDB 8.3.7 (and so ours) shifted the pairs by one: data 2 picked 2021801 (a B'naar spot) or 2021802, data 3 picked
-- 2021803 or 2021804 (a Duro spot). Half the Coruu technicians ran straight across the sky to Manaforge B'naar
-- (Four saw them pass 2576, 3166 heading north-northwest). Pairs are now B'naar 2021800/01, Coruu 2021802/03, Duro 2021804/05
-- (2021805 exists in waypoints and as action list in TDB; it was never used). Safe to run twice.
UPDATE `smart_scripts` SET `action_param1`=2021802,`action_param2`=2021803 WHERE `entryorguid`=20218 AND `source_type`=0 AND `id`=12 AND `action_type`=87;
UPDATE `smart_scripts` SET `action_param1`=2021804,`action_param2`=2021805 WHERE `entryorguid`=20218 AND `source_type`=0 AND `id`=14 AND `action_type`=87;
DELETE FROM `smart_scripts` WHERE `entryorguid`=2021805 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(2021805,9,0,0,0,0,100,0,0,0,0,0,0,'',53,1,2021805,0,0,0,0,1,0,0,0,0,0,0,0,'Sunfury Technician - Script - Start wp');

-- check: coruu_pair 2021802-2021803, duro_pair 2021804-2021805, list_2021805 1
SELECT (SELECT CONCAT(`action_param1`,'-',`action_param2`) FROM `smart_scripts` WHERE `entryorguid`=20218 AND `source_type`=0 AND `id`=12) AS coruu_pair,
       (SELECT CONCAT(`action_param1`,'-',`action_param2`) FROM `smart_scripts` WHERE `entryorguid`=20218 AND `source_type`=0 AND `id`=14) AS duro_pair,
       (SELECT COUNT(*) FROM `smart_scripts` WHERE `entryorguid`=2021805 AND `source_type`=9) AS list_2021805;
