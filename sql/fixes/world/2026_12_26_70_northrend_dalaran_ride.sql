-- Allies in Dalaran 29608 (Alliance) / Friends in Dalaran 29609 (Horde), patch 4.3: "Accept a gryphon ride to
-- Dalaran". The Northrend arrival flight masters should offer a ride straight to Dalaran while the quest is in
-- the log, even before you know the Dalaran flight point (Four, 2026-12-26: nothing offered it). TDB 8.3.7 has no
-- such option. The dump had a half-done Horde version: Turida Coldwind and Adeline Chambers replaced their menu
-- with an unrelated old menu 4106 (taxi-type options, no quest check) and both used Warsong Hold's path, which
-- cannot start at Vengeance Landing.
-- Now: each flight master's own menu gets "I need a ride to Dalaran." while the quest is in the log; choosing it
-- closes the window and starts the client's direct path to Dalaran from that flight point:
--   Pricilla Winterwind 23736 (Valgarde)        menu 13045 -> TaxiPath 2445 (183 -> 310)
--   Tomas Riverwell 26879 (Valiance Keep)       menu 13046 -> TaxiPath 2443 (245 -> 310)
--   Adeline Chambers 27344 (Vengeance Landing)  menu 13047 -> TaxiPath 2448 (191 -> 310)
--   Turida Coldwind 25288 (Warsong Hold)        menu 13048 -> TaxiPath 2440 (257 -> 310)
-- The path's normal fare applies (2g, less with reputation discounts).
-- The quest has no objectives, so it is already "complete" once accepted: the check is quest state in progress or
-- complete (condition 47, mask 2|8), not condition 9 (in progress only, never true for this quest).
DELETE FROM `gossip_menu_option` WHERE `MenuId` IN (13045,13046,13047,13048) AND `OptionIndex`=1;
INSERT INTO `gossip_menu_option` (`MenuId`,`OptionIndex`,`OptionIcon`,`OptionText`,`OptionBroadcastTextId`,`OptionType`,`OptionNpcFlag`,`VerifiedBuild`) VALUES
(13045,1,2,'I need a ride to Dalaran.',0,1,1,0),
(13046,1,2,'I need a ride to Dalaran.',0,1,1,0),
(13047,1,2,'I need a ride to Dalaran.',0,1,1,0),
(13048,1,2,'I need a ride to Dalaran.',0,1,1,0);
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId`=15 AND `SourceGroup` IN (13045,13046,13047,13048) AND `SourceEntry`=1;
INSERT INTO `conditions` (`SourceTypeOrReferenceId`,`SourceGroup`,`SourceEntry`,`SourceId`,`ElseGroup`,`ConditionTypeOrReference`,`ConditionTarget`,`ConditionValue1`,`ConditionValue2`,`ConditionValue3`,`NegativeCondition`,`ErrorType`,`ErrorTextId`,`ScriptName`,`Comment`) VALUES
(15,13045,1,0,0,47,0,29608,10,0,0,0,0,'','Pricilla Winterwind - Dalaran ride while Allies in Dalaran is in the log (state in progress or complete)'),
(15,13046,1,0,0,47,0,29608,10,0,0,0,0,'','Tomas Riverwell - Dalaran ride while Allies in Dalaran is in the log (state in progress or complete)'),
(15,13047,1,0,0,47,0,29609,10,0,0,0,0,'','Adeline Chambers - Dalaran ride while Friends in Dalaran is in the log (state in progress or complete)'),
(15,13048,1,0,0,47,0,29609,10,0,0,0,0,'','Turida Coldwind - Dalaran ride while Friends in Dalaran is in the log (state in progress or complete)');
DELETE FROM `smart_scripts` WHERE `entryorguid` IN (23736,26879,25288,27344) AND `source_type`=0 AND `id` IN (3,4);
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(23736,0,3,4,62,0,100,0,13045,1,0,0,0,'',72,0,0,0,0,0,0,7,0,0,0,0,0,0,0,'Pricilla Winterwind - On Gossip Option 1 Selected - Close Gossip'),
(23736,0,4,0,61,0,100,0,0,0,0,0,0,'',52,2445,0,0,0,0,0,7,0,0,0,0,0,0,0,'Pricilla Winterwind - Linked - Start Taxi Valgarde -> Dalaran'),
(26879,0,3,4,62,0,100,0,13046,1,0,0,0,'',72,0,0,0,0,0,0,7,0,0,0,0,0,0,0,'Tomas Riverwell - On Gossip Option 1 Selected - Close Gossip'),
(26879,0,4,0,61,0,100,0,0,0,0,0,0,'',52,2443,0,0,0,0,0,7,0,0,0,0,0,0,0,'Tomas Riverwell - Linked - Start Taxi Valiance Keep -> Dalaran'),
(27344,0,3,4,62,0,100,0,13047,1,0,0,0,'',72,0,0,0,0,0,0,7,0,0,0,0,0,0,0,'Adeline Chambers - On Gossip Option 1 Selected - Close Gossip'),
(27344,0,4,0,61,0,100,0,0,0,0,0,0,'',52,2448,0,0,0,0,0,7,0,0,0,0,0,0,0,'Adeline Chambers - Linked - Start Taxi Vengeance Landing -> Dalaran'),
(25288,0,3,4,62,0,100,0,13048,1,0,0,0,'',72,0,0,0,0,0,0,7,0,0,0,0,0,0,0,'Turida Coldwind - On Gossip Option 1 Selected - Close Gossip'),
(25288,0,4,0,61,0,100,0,0,0,0,0,0,'',52,2440,0,0,0,0,0,7,0,0,0,0,0,0,0,'Turida Coldwind - Linked - Start Taxi Warsong Hold -> Dalaran');
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry` IN (23736,26879,25288,27344) AND `ScriptName`='';
SELECT `MenuId`, `OptionText` FROM `gossip_menu_option` WHERE `MenuId` IN (13045,13046,13047,13048) AND `OptionIndex`=1;
