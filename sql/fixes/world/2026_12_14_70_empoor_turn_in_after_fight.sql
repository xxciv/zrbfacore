-- By Any Means Necessary 9978 (Terokkar), Herald 2026-12-14. Follow-up to 2026_12_13_74/_78.
-- Found (Four): the quest could be turned in without the fight (no objectives = complete on accept).
-- Retail: you "convince" Empoor first. Make it an event quest (SpecialFlags 2) completed when he
-- gives up: his give-up script credits players within 30 yards that have the quest.
-- His quest marker stays on, so Wind Trader Lathrai 9979 is offered normally afterwards.
UPDATE `quest_template_addon` SET `SpecialFlags`=`SpecialFlags`|2 WHERE `ID`=9978;
DELETE FROM `smart_scripts` WHERE `entryorguid`=1848201 AND `source_type`=9 AND `id`=3;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(1848201,9,3,0,0,0,100,0,0,0,0,0,15,9978,0,0,0,0,0,17,0,30,0,0,0,0,0,'Empoor - On Script - Quest Credit By Any Means Necessary (players within 30 yd)');
