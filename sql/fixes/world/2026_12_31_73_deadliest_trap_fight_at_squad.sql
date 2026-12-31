-- The Deadliest Trap Ever Laid (11097 Scryer / 11101 Aldor), Four 2026-12-31 after _72: a few waves, then the
-- Skybreakers sat at their spawn spots in the air and the event stalled; Commander Hobb never joined in.
-- * _72's "set home on aggro" rows did nothing: our SmartAI only moves a home for a creature target, never for a
--   map position (target 8 gives no targets). Removed.
-- * Skybreakers now fly from their spawn spot to a point above their defender squad on (re)spawn and after every
--   reset, make that point their home and attack the closest defender. Their spawn spots are 90-170 yd from the
--   squad, past the ~66 yd a creature may fight from its home, so before this every attack ended in a return home.
--   The out-of-combat "attack closest defender" row now looks 60 yd around them (from the home above the squad).
-- * Commanders fight with the squad (as in AzerothCore) instead of standing passive and immune: they no longer
--   go home when a fight ends during the event (that would also wipe the kill count), and if a commander dies
--   the event fails and resets like the 15 min timeout. On respawn: normal again (go home on evade, aggressive).
-- Safe to run twice.

DELETE FROM `smart_scripts` WHERE `source_type`=0 AND `entryorguid` IN (23440,23441) AND `id` BETWEEN 6 AND 9;
UPDATE `smart_scripts` SET `target_param2`=60 WHERE `source_type`=0 AND `entryorguid` IN (23440,23441) AND `id`=5 AND `action_type`=49;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(23440,0,6,0,11,0,100,0,0,0,0,0,0,'',69,1,0,1,0,0,0,8,0,0,0,-4072,1048,50,0,'Dragonmaw Skybreaker - On Respawn - Fly above the Sanctum defenders'),
(23440,0,7,0,21,0,100,0,0,0,0,0,0,'',69,1,0,1,0,0,0,8,0,0,0,-4072,1048,50,0,'Dragonmaw Skybreaker - On Reached Home - Fly above the Sanctum defenders'),
(23440,0,8,9,34,0,100,0,8,1,0,0,0,'',101,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Dragonmaw Skybreaker - On Point 1 Reached - Set Home Position here'),
(23440,0,9,0,61,0,100,0,0,0,0,0,0,'',49,0,0,0,0,0,0,19,23435,60,0,0,0,0,0,'Dragonmaw Skybreaker - On Point 1 Reached - Attack Closest Defender'),
(23441,0,6,0,11,0,100,0,0,0,0,0,0,'',69,1,0,1,0,0,0,8,0,0,0,-3094,677,4,0,'Dragonmaw Skybreaker - On Respawn - Fly above the Altar defenders'),
(23441,0,7,0,21,0,100,0,0,0,0,0,0,'',69,1,0,1,0,0,0,8,0,0,0,-3094,677,4,0,'Dragonmaw Skybreaker - On Reached Home - Fly above the Altar defenders'),
(23441,0,8,9,34,0,100,0,8,1,0,0,0,'',101,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Dragonmaw Skybreaker - On Point 1 Reached - Set Home Position here'),
(23441,0,9,0,61,0,100,0,0,0,0,0,0,'',49,0,0,0,0,0,0,19,23453,60,0,0,0,0,0,'Dragonmaw Skybreaker - On Point 1 Reached - Attack Closest Defender');

-- Commanders: event start = no evade + aggressive (was passive + immune to NPCs)
UPDATE `smart_scripts` SET `action_type`=117, `action_param1`=1, `comment`=CONCAT(SUBSTRING_INDEX(`comment`,' - ',2),' - Disable Evade (keeps the kill count)')
 WHERE `source_type`=9 AND `entryorguid` IN (2343400,2345200) AND `id`=3;
UPDATE `smart_scripts` SET `action_type`=8, `action_param1`=2, `comment`=CONCAT(SUBSTRING_INDEX(`comment`,' - ',2),' - Set React Aggressive')
 WHERE `source_type`=9 AND `entryorguid` IN (2343400,2345200) AND `id`=4;
DELETE FROM `smart_scripts` WHERE `source_type`=0 AND `entryorguid` IN (23434,23452) AND `id` BETWEEN 7 AND 9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(23434,0,7,8,11,0,100,0,0,0,0,0,0,'',117,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Commander Hobb - On Respawn - Enable Evade'),
(23434,0,8,0,61,0,100,0,0,0,0,0,0,'',8,2,0,0,0,0,0,1,0,0,0,0,0,0,0,'Commander Hobb - On Respawn - Set React Aggressive'),
(23434,0,9,0,6,0,100,0,0,0,0,0,0,'',80,2343403,2,0,0,0,0,1,0,0,0,0,0,0,0,'Commander Hobb - On Death - Run Script (fail and reset the event)'),
(23452,0,7,8,11,0,100,0,0,0,0,0,0,'',117,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Commander Arcus - On Respawn - Enable Evade'),
(23452,0,8,0,61,0,100,0,0,0,0,0,0,'',8,2,0,0,0,0,0,1,0,0,0,0,0,0,0,'Commander Arcus - On Respawn - Set React Aggressive'),
(23452,0,9,0,6,0,100,0,0,0,0,0,0,'',80,2345203,2,0,0,0,0,1,0,0,0,0,0,0,0,'Commander Arcus - On Death - Run Script (fail and reset the event)');

SELECT 'deadliest_trap_squad' AS `check`,
 (SELECT COUNT(*) FROM `smart_scripts` WHERE `source_type`=0 AND `entryorguid` IN (23440,23441) AND `action_type` IN (69,101)) AS `fly_home_rows_6`,
 (SELECT COUNT(*) FROM `smart_scripts` WHERE `source_type`=9 AND `entryorguid` IN (2343400,2345200) AND `action_type` IN (18,8) AND `action_param1` IN (0,512)) AS `passive_immune_0`,
 (SELECT COUNT(*) FROM `smart_scripts` WHERE `entryorguid` IN (23434,23452,2343400,2345200) AND `action_type`=117) AS `evade_rows_4`;
