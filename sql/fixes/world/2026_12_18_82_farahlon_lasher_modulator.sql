-- Energy Field Testing 10426 (Netherstorm event-wiring check, 2026-12-18): the Energy Field Modulator (spell 35772,
-- conditioned to Farahlon Lasher 20774) did nothing on hit: ours had no spellhit handler, so a Lasher never turned
-- into the Mutated Farahlon Lasher 20983 the quest asks you to kill. The quest only worked through 6 static Mutated
-- Lashers from the dump (TDB has none: they come from the modulator). TDB row: on spellhit, update template to 20983.
-- The static Mutated Lashers are removed separately in _83, after this is confirmed.
DELETE FROM `smart_scripts` WHERE `entryorguid`=20774 AND `source_type`=0 AND `event_type`=8 AND `event_param1`=35772;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(20774,0,5,0,8,0,100,1,35772,0,0,0,0,'',36,20983,0,0,0,0,0,1,0,0,0,0,0,0,0,'Farahlon Lasher - On Spellhit Energy Field Modulator - Update Template To Mutated Farahlon Lasher (TDB)');
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=20774 AND `ScriptName`='';
