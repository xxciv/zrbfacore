-- The Deadliest Trap Ever Laid (11097 / 11101), Four 2026-12-31 after _74:
-- * Commander Hobb yelled victory but nobody got credit. The victory list gave credit with "group event happens"
--   (action 26), which only credits the player who triggered the script; the list is started by the kill
--   counter, which has no player behind it, so it did nothing. Now "area explored or event happens"
--   (action 15) on the stored party (target 12, stored when the quest was taken).
-- * The Skybreakers (and with them the defenders) all bunched up on one spot: _73 sent every Skybreaker to
--   the same point. Each now flies to a random defender of its squad (18 yd above it) and makes that its home;
--   only if no defender is alive does it use the old point over the squad.
-- * Four's video: in the fight every Skybreaker chased its target into melee from the same side and they
--   piled into one ball of drakes on the ground. Every 5-8 s in combat each now picks one of six sides
--   (60 degrees apart) to fight its target from, so they ring the target instead of stacking.
-- Safe to run twice.

UPDATE `smart_scripts` SET `action_type`=15, `comment`=CONCAT(SUBSTRING_INDEX(`comment`,' - ',2),' - Quest Event Happens (stored party)')
 WHERE `source_type`=9 AND `entryorguid` IN (2343402,2345202) AND `id`=3 AND `action_type` IN (15,26);

DELETE FROM `smart_scripts` WHERE `source_type`=0 AND `entryorguid` IN (23440,23441) AND `id` IN (6,7,10,11);
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(23440,0,6,0,11,0,100,0,0,0,0,0,0,'',69,1,0,1,0,0,0,18,23435,0,250,0,0,18,0,'Dragonmaw Skybreaker - On Respawn - Fly above a random Sanctum Defender'),
(23440,0,7,0,21,0,100,0,0,0,0,0,0,'',69,1,0,1,0,0,0,18,23435,0,250,0,0,18,0,'Dragonmaw Skybreaker - On Reached Home - Fly above a random Sanctum Defender'),
(23440,0,10,0,11,0,100,0,0,0,0,0,0,'',69,1,0,1,0,0,0,8,0,0,0,-4072,1048,50,0,'Dragonmaw Skybreaker - On Respawn (no defender alive) - Fly above the Sanctum squad spot'),
(23440,0,11,0,21,0,100,0,0,0,0,0,0,'',69,1,0,1,0,0,0,8,0,0,0,-4072,1048,50,0,'Dragonmaw Skybreaker - On Reached Home (no defender alive) - Fly above the Sanctum squad spot'),
(23441,0,6,0,11,0,100,0,0,0,0,0,0,'',69,1,0,1,0,0,0,18,23453,0,250,0,0,18,0,'Dragonmaw Skybreaker - On Respawn - Fly above a random Altar Defender'),
(23441,0,7,0,21,0,100,0,0,0,0,0,0,'',69,1,0,1,0,0,0,18,23453,0,250,0,0,18,0,'Dragonmaw Skybreaker - On Reached Home - Fly above a random Altar Defender'),
(23441,0,10,0,11,0,100,0,0,0,0,0,0,'',69,1,0,1,0,0,0,8,0,0,0,-3094,677,4,0,'Dragonmaw Skybreaker - On Respawn (no defender alive) - Fly above the Altar squad spot'),
(23441,0,11,0,21,0,100,0,0,0,0,0,0,'',69,1,0,1,0,0,0,8,0,0,0,-3094,677,4,0,'Dragonmaw Skybreaker - On Reached Home (no defender alive) - Fly above the Altar squad spot');

-- rows 6/7 only while a defender is alive within 250 yd, rows 10/11 only when none is
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId`=22 AND `SourceEntry` IN (23440,23441) AND `SourceId`=0 AND `SourceGroup` IN (7,8,11,12);
INSERT INTO `conditions` (`SourceTypeOrReferenceId`,`SourceGroup`,`SourceEntry`,`SourceId`,`ElseGroup`,`ConditionTypeOrReference`,`ConditionTarget`,`ConditionValue1`,`ConditionValue2`,`ConditionValue3`,`NegativeCondition`,`ErrorType`,`ErrorTextId`,`ScriptName`,`Comment`) VALUES
(22,7,23440,0,0,29,1,23435,250,0,0,0,0,'','Skybreaker flies to a defender only while one is alive'),
(22,8,23440,0,0,29,1,23435,250,0,0,0,0,'','Skybreaker flies to a defender only while one is alive'),
(22,11,23440,0,0,29,1,23435,250,0,1,0,0,'','Skybreaker uses the squad spot when no defender is alive'),
(22,12,23440,0,0,29,1,23435,250,0,1,0,0,'','Skybreaker uses the squad spot when no defender is alive'),
(22,7,23441,0,0,29,1,23453,250,0,0,0,0,'','Skybreaker flies to a defender only while one is alive'),
(22,8,23441,0,0,29,1,23453,250,0,0,0,0,'','Skybreaker flies to a defender only while one is alive'),
(22,11,23441,0,0,29,1,23453,250,0,1,0,0,'','Skybreaker uses the squad spot when no defender is alive'),
(22,12,23441,0,0,29,1,23453,250,0,1,0,0,'','Skybreaker uses the squad spot when no defender is alive');

DELETE FROM `smart_scripts` WHERE `source_type`=0 AND `entryorguid` IN (23440,23441) AND `id`=12;
DELETE FROM `smart_scripts` WHERE `source_type`=9 AND `entryorguid` BETWEEN 2344000 AND 2344005;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(23440,0,12,0,0,0,100,0,1000,2000,5000,8000,0,'',88,2344000,2344005,0,0,0,0,1,0,0,0,0,0,0,0,'Dragonmaw Skybreaker - In Combat - Pick a side of the target (random list)'),
(23441,0,12,0,0,0,100,0,1000,2000,5000,8000,0,'',88,2344000,2344005,0,0,0,0,1,0,0,0,0,0,0,0,'Dragonmaw Skybreaker - In Combat - Pick a side of the target (random list)'),
(2344000,9,0,0,0,0,100,0,0,0,0,0,0,'',79,5,0,0,0,0,0,1,0,0,0,0,0,0,0,'Dragonmaw Skybreaker - Actionlist - Chase at 0 degrees'),
(2344001,9,0,0,0,0,100,0,0,0,0,0,0,'',79,5,60,0,0,0,0,1,0,0,0,0,0,0,0,'Dragonmaw Skybreaker - Actionlist - Chase at 60 degrees'),
(2344002,9,0,0,0,0,100,0,0,0,0,0,0,'',79,5,120,0,0,0,0,1,0,0,0,0,0,0,0,'Dragonmaw Skybreaker - Actionlist - Chase at 120 degrees'),
(2344003,9,0,0,0,0,100,0,0,0,0,0,0,'',79,5,180,0,0,0,0,1,0,0,0,0,0,0,0,'Dragonmaw Skybreaker - Actionlist - Chase at 180 degrees'),
(2344004,9,0,0,0,0,100,0,0,0,0,0,0,'',79,5,240,0,0,0,0,1,0,0,0,0,0,0,0,'Dragonmaw Skybreaker - Actionlist - Chase at 240 degrees'),
(2344005,9,0,0,0,0,100,0,0,0,0,0,0,'',79,5,300,0,0,0,0,1,0,0,0,0,0,0,0,'Dragonmaw Skybreaker - Actionlist - Chase at 300 degrees');

SELECT 'deadliest_trap_credit' AS `check`,
 (SELECT COUNT(*) FROM `smart_scripts` WHERE `source_type`=9 AND `entryorguid` IN (2343402,2345202) AND `action_type`=15 AND `target_type`=12) AS `credit_rows_2`,
 (SELECT COUNT(*) FROM `smart_scripts` WHERE `source_type`=0 AND `entryorguid` IN (23440,23441) AND `action_type`=69 AND `target_type`=18) AS `spread_rows_4`,
 (SELECT COUNT(*) FROM `conditions` WHERE `SourceTypeOrReferenceId`=22 AND `SourceEntry` IN (23440,23441)) AS `conditions_8`,
 (SELECT COUNT(*) FROM `smart_scripts` WHERE `source_type`=9 AND `entryorguid` BETWEEN 2344000 AND 2344005 AND `action_type`=79) AS `side_lists_6`;
