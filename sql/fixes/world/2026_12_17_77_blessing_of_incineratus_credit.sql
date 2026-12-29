-- Blessing of Incineratus 9805, follow-up to _76 (Four, 2026-12-17): the huts now burn but give no credit.
-- The objectives are the 4 Windyreed Quest Credit bunnies (18110/18142/18143/18144), credit by "killing"
-- them. In TBC the quest credited the spell cast on them; that path is gone in BfA and nothing replaced it
-- (TDB 8.3.7 has no credit action either: the bunnies only burn the hut and kill the ogres inside).
-- Each bunny now credits the player whose Living Fire hit it.
DELETE FROM `smart_scripts` WHERE `entryorguid` IN (18110,18142,18143,18144) AND `source_type`=0 AND `id`=1;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(18110,0,1,0,8,0,100,0,31927,0,0,0,33,18110,0,0,0,0,0,7,0,0,0,0,0,0,0,'Windyreed Quest Credit (Big Hut) - On Spellhit Living Fire - Quest Credit'),
(18142,0,1,0,8,0,100,0,31927,0,0,0,33,18142,0,0,0,0,0,7,0,0,0,0,0,0,0,'Windyreed Quest Credit (Hut 01) - On Spellhit Living Fire - Quest Credit'),
(18143,0,1,0,8,0,100,0,31927,0,0,0,33,18143,0,0,0,0,0,7,0,0,0,0,0,0,0,'Windyreed Quest Credit (Hut 02) - On Spellhit Living Fire - Quest Credit'),
(18144,0,1,0,8,0,100,0,31927,0,0,0,33,18144,0,0,0,0,0,7,0,0,0,0,0,0,0,'Windyreed Quest Credit (Hut 03) - On Spellhit Living Fire - Quest Credit');
