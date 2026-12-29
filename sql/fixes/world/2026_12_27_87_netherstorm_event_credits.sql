-- Fel Reavers, No Thanks! (10855): the kill objective completes but the quest never finishes. It has
-- SpecialFlags 2, so it also needs an "event happened" credit. The dump script gave both; our Netherstorm pass
-- (2026_12_15_71) swapped in TDB 8.3.7's action list, which only gives the kill credit. Add the event credit to
-- the same step of the list (when the gas is loaded and the reaver goes haywire).
DELETE FROM `smart_scripts` WHERE `entryorguid`=2229300 AND `source_type`=9 AND `id`=4;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(2229300,9,4,0,0,0,100,0,0,0,0,0,0,'',15,10855,0,0,0,0,0,7,0,0,0,0,0,0,0,'Inactive Fel Reaver - Action list - Quest Event Credit Fel Reavers, No Thanks!');

-- Deathblow to the Legion (10409): same trap ahead. Kill Socrethar is its only objective, but it has SpecialFlags 2
-- and nothing gives the event credit (TDB neither), so it would stay unfinished after the kill. Give it to the
-- killer's group when Socrethar dies.
DELETE FROM `smart_scripts` WHERE `entryorguid`=20132 AND `source_type`=0 AND `id`=7;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(20132,0,7,0,6,0,100,0,0,0,0,0,0,'',26,10409,0,0,0,0,0,7,0,0,0,0,0,0,0,'Socrethar - On Death - Group Event Credit Deathblow to the Legion');

SELECT 'netherstorm_event_credits' AS `check`,
  (SELECT COUNT(*) FROM `smart_scripts` WHERE `entryorguid`=2229300 AND `source_type`=9 AND `action_type`=15 AND `action_param1`=10855) AS `fel_reaver_rows`,
  (SELECT COUNT(*) FROM `smart_scripts` WHERE `entryorguid`=20132 AND `source_type`=0 AND `action_type`=26 AND `action_param1`=10409) AS `socrethar_rows`;
