-- It's a Fel Reaver, But with Heart (10309): Scrapped Fel Reaver 20243 lies in the "dead" stand state (template addon
-- bytes1 7, as TDB) so it looks like a scrap heap. Once killed, the corpse vanished (no model to click), so the Heart of
-- the Fel Reaver could not be looted. Stand it back up when it dies, so the normal corpse shows and can be looted.
DELETE FROM `smart_scripts` WHERE `entryorguid`=20243 AND `source_type`=0 AND `id`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(20243,0,9,0,6,0,100,512,0,0,0,0,0,'',91,7,0,0,0,0,0,1,0,0,0,0,0,0,0,'Scrapped Fel Reaver - On Just Died - Stand Up (corpse can be looted)');

SELECT 'scrapped_fel_reaver' AS `check`, (SELECT COUNT(*) FROM `smart_scripts` WHERE `entryorguid`=20243 AND `source_type`=0) AS `sai_rows`;
