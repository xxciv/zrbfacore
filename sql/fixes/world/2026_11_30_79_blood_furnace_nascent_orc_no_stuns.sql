-- The Blood Furnace (map 542): Nascent Fel Orcs without stuns, 2026-11-30. Goes after 2026_11_30_77.
--
-- Found (Four, 2026-11-30, after _77): "that did absolutely nothing for the cage orcs. they all spam stun one right
-- after another". _77 left each orc one Concussion Blow (a stun) every 20-30 s, but all orcs of a cell start their
-- timers together when the cell opens, so their first stuns still land back to back (NPC stuns get no diminishing
-- returns on players), and a wave keeps you locked down.
-- Changed: Concussion Blow removed too; instead the orcs get Pandaria's Frenzy (8269, "Rage" in its script: faster
-- attacks for a while) on a long timer. No stuns left on them. Pandaria's other spell, Charge, is left out.
-- Backup: zr_backup_bf_nascent_smart_scripts from _77 holds the original rows.
-- Undo (back to _77's state is not kept; to the original): DELETE FROM `smart_scripts` WHERE `entryorguid` = 17398 AND `source_type` = 0; INSERT INTO `smart_scripts` SELECT * FROM `zr_backup_bf_nascent_smart_scripts`;

DELETE FROM `smart_scripts` WHERE `entryorguid` = 17398 AND `source_type` = 0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(17398,0,0,0,0,0,100,0,4000,35000,21000,55000,0,'',11,8269,0,0,0,0,0,1,0,0,0,0,0,0,0,'Nascent Fel Orc - In Combat - Cast Frenzy (Pandaria; zrbfacore: no stuns, solo)');

-- Check: expect stun rows 0, Frenzy rows 1
SELECT CONCAT('Stun rows ', (SELECT COUNT(*) FROM `smart_scripts` WHERE `entryorguid` = 17398 AND `source_type` = 0 AND `action_param1` IN (22427,31900)),
    ', Frenzy rows ', (SELECT COUNT(*) FROM `smart_scripts` WHERE `entryorguid` = 17398 AND `source_type` = 0 AND `action_param1` = 8269)) AS `check`;
