-- By Any Means Necessary 9978 (Terokkar), Herald 2026-12-14. Follow-up to 2026_12_14_70.
-- Found (Four): after the fight the "or else!" option was still there; picking it again started a
-- second fight in which Empoor sat at 1 HP forever (his give-up trigger was no-repeat and never
-- re-armed, because giving up stopped combat without a reset).
-- 1) Option only while the quest is still incomplete (state mask 8). With _70 the quest stays
--    incomplete until he gives up, so the option disappears once you have the credit.
UPDATE `conditions` SET `ConditionValue2`=8, `Comment`='Empoor - Threat option only while By Any Means Necessary is incomplete'
    WHERE `SourceTypeOrReferenceId`=15 AND `SourceGroup`=7704 AND `SourceEntry`=0 AND `ConditionTypeOrReference`=47;
-- 2) Give-up trigger may fire again (2 s cooldown) so a fight can never get stuck at 1 HP.
UPDATE `smart_scripts` SET `event_flags`=0, `event_param3`=2000, `event_param4`=2000,
    `comment`='Empoor - Between 0-1% Health - Run Script (give up)'
    WHERE `entryorguid`=18482 AND `source_type`=0 AND `id`=3 AND `event_type`=2;
-- 3) After giving up he resets (heals, goes home) once the credit is given. Evade must stay the
--    last step: his On Evade event starts another script that replaces this one.
DELETE FROM `smart_scripts` WHERE `entryorguid`=1848201 AND `source_type`=9 AND `id`=4;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(1848201,9,4,0,0,0,100,0,3000,3000,0,0,24,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Empoor - On Script - Evade (reset after giving up)');
