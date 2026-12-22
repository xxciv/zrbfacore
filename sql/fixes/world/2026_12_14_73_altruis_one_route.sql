-- Survey the Land 9991 (Nagrand), Herald 2026-12-14. Revises 2026_12_13_73.
-- Four 2026-12-14: with both "Ready to survey the land." and the "I see twisted steel..."
-- conversation, the short option is redundant; keep only the lore conversation, which ends with
-- the survey flight and the credit (7715/0, unchanged). This matches TDB, which hides the short
-- option. Illidan's Pupil fix from _73 (7719/1 plain gossip) stays.
UPDATE `gossip_menu_option` SET `OptionType`=0, `OptionNpcFlag`=0 WHERE `MenuId`=7719 AND `OptionIndex`=2;
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId`=15 AND `SourceGroup`=7719 AND `SourceEntry`=2;
-- _73 put the short option's script on ids 3/4; TDB uses ids 3-6 for Altruis's quest-reward lines,
-- which the dump lacked (texts 0-2 exist). Restore them.
DELETE FROM `smart_scripts` WHERE `entryorguid`=18417 AND `source_type`=0 AND `id` IN (3,4,5,6);
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(18417,0,3,0,20,0,100,0,10640,0,0,0,1,0,0,0,0,0,0,7,0,0,0,0,0,0,0,'Altruis the Sufferer - On Quest reward 10640 - Say Line 0'),
(18417,0,4,0,20,0,100,0,10689,0,0,0,1,0,0,0,0,0,0,7,0,0,0,0,0,0,0,'Altruis the Sufferer - On Quest reward 10689 - Say Line 0'),
(18417,0,5,0,20,0,100,0,10649,0,0,0,1,1,4000,0,0,0,0,7,0,0,0,0,0,0,0,'Altruis the Sufferer - On Quest reward 10649 - Say Line 1'),
(18417,0,6,0,52,0,100,0,1,18417,0,0,1,2,0,0,0,0,0,7,0,0,0,0,0,0,0,'Altruis the Sufferer - On Text Over Line 1 - Say Line 2');
