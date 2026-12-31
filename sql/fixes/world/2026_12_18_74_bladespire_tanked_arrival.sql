-- Getting the Bladespire Tanked 10512, follow-up to _72 (Four, 2026-12-18): the Brute walked to the keg and then
-- wandered off; no drink, no credit, keg left standing. TDB starts the drink with a distance check (event 75) that
-- runs only every 5 s once he is called; he reaches the keg and resumes his random wander before it looks, so he is
-- rarely within 5 yd when it does. Now his walk ends on its own point (1999) and arriving starts the drink at once;
-- he is rooted while drinking and freed before he goes back to normal. The 5 s check stays as a fallback.
UPDATE `smart_scripts` SET `action_param1`=1999 WHERE `entryorguid`=1999501 AND `source_type`=9 AND `id`=2 AND `action_type`=69;
DELETE FROM `smart_scripts` WHERE `entryorguid`=19995 AND `source_type`=0 AND `id` IN (7,8,9);
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(19995,0,7,8,34,1,100,512,8,1999,0,0,0,'',22,2,0,0,0,0,0,1,0,0,0,0,0,0,0,'Bladespire Brute - On Reached Keg - Set Phase 2'),
(19995,0,8,9,61,0,100,512,0,0,0,0,0,'',103,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Bladespire Brute - On Reached Keg - Root'),
(19995,0,9,0,61,0,100,512,0,0,0,0,0,'',80,1999500,2,0,0,0,0,1,0,0,0,0,0,0,0,'Bladespire Brute - On Reached Keg - Run Script');
-- unroot before he goes back to normal (list ids 20-22 move to 21-23)
DELETE FROM `smart_scripts` WHERE `entryorguid`=1999500 AND `source_type`=9 AND `id`=23;
UPDATE `smart_scripts` SET `id`=`id`+1 WHERE `entryorguid`=1999500 AND `source_type`=9 AND `id` BETWEEN 20 AND 22 ORDER BY `id` DESC;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(1999500,9,20,0,0,0,100,0,0,0,0,0,0,'',103,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Bladespire Brute - Script - Unroot');
