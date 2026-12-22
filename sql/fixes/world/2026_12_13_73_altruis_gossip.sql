-- Altruis the Sufferer 18417, gossip menu 7719 (Four, 2026-12-13).
-- 1) Survey the Land 9991: "Ready to survey the land." (option 2, the newer shortcut text) had no
--    script, so clicking it did nothing. The flight (taxi path 532) and the quest credit only ran at
--    the end of the old conversation: "I see twisted steel and smell sundered earth." -> Legion? ->
--    And now? -> How do you see them now? -> Forge camps? (menu 7715). Option 2 now starts the same
--    flight and credit, and only shows while Survey the Land is in the log (own addition; TDB 8.3.7
--    hides the option with OptionNpcFlag 0). The old conversation still works too.
-- 2) Illidan's Pupil 10646: the conversation that gives the credit (menus 8394 -> 8393 -> 8395 ->
--    8396 "That's quite a story.") starts from option 1 "Tell me about the demon hunter training
--    grounds at the Ruins of Karabor.", which was marked as a trainer option (type 5, npcflag 16).
--    Altruis is no trainer, so it never showed and the quest could not be finished. Now a plain
--    gossip option; it shows only while Illidan's Pupil is taken (condition from 2026_12_13_70).
UPDATE `gossip_menu_option` SET `OptionType`=1, `OptionNpcFlag`=1 WHERE `MenuId`=7719 AND `OptionIndex`=1;
UPDATE `gossip_menu_option` SET `OptionType`=1, `OptionNpcFlag`=1 WHERE `MenuId`=7719 AND `OptionIndex`=2;

DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId`=15 AND `SourceGroup`=7719 AND `SourceEntry`=2;
INSERT INTO `conditions` (`SourceTypeOrReferenceId`,`SourceGroup`,`SourceEntry`,`SourceId`,`ElseGroup`,`ConditionTypeOrReference`,`ConditionTarget`,`ConditionValue1`,`ConditionValue2`,`ConditionValue3`,`NegativeCondition`,`ErrorType`,`ErrorTextId`,`ScriptName`,`Comment`) VALUES
(15,7719,2,0,0,9,0,9991,0,0,0,0,0,'','Altruis - Ready to survey the land only while Survey the Land is taken');

DELETE FROM `smart_scripts` WHERE `entryorguid`=18417 AND `source_type`=0 AND `id` IN (3,4);
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(18417,0,3,4,62,0,100,0,7719,2,0,0,26,9991,0,0,0,0,0,7,0,0,0,0,0,0,0,'Altruis - On Gossip 7719 Option 2 - Quest Credit Survey the Land'),
(18417,0,4,0,61,0,100,0,0,0,0,0,52,532,0,0,0,0,0,7,0,0,0,0,0,0,0,'Altruis - Linked - Activate Taxi Path 532');
