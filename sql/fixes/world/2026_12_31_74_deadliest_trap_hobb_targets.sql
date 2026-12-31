-- The Deadliest Trap Ever Laid (11097 / 11101), Four 2026-12-31 after _73:
-- * A Skybreaker Aimed Shot hit for 4,221. Aimed Shot 38370 adds 8333 to the shot in 8.3.7 (1500 in TBC, which
--   AzerothCore's script was tuned for). The Skybreakers and both commanders now use Aimed Shot 27632 instead
--   (same 3 s cast and 6 s cooldown, adds 1080).
-- * Commander Hobb helped for a moment, then stood still: once his first target died he only picks a new one
--   that comes within his aggro range, and the Skybreakers fight in the air above it. During the event both
--   commanders now turn on the closest Skybreaker within 50 yd every 4 s (event phase 1, set at event start,
--   cleared on respawn).
-- Safe to run twice.

UPDATE `smart_scripts` SET `action_param1`=27632 WHERE `source_type`=0 AND `entryorguid` IN (23434,23440,23441,23452) AND `action_type`=11 AND `action_param1`=38370;

DELETE FROM `smart_scripts` WHERE `source_type`=9 AND `entryorguid` IN (2343400,2345200) AND `id`=16;
DELETE FROM `smart_scripts` WHERE `source_type`=0 AND `entryorguid` IN (23434,23452) AND `id` IN (10,11);
UPDATE `smart_scripts` SET `link`=10 WHERE `source_type`=0 AND `entryorguid` IN (23434,23452) AND `id`=8 AND `event_type`=61;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(2343400,9,16,0,0,0,100,0,0,0,0,0,0,'',22,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Commander Hobb - Actionlist - Set Event Phase 1 (fighting)'),
(2345200,9,16,0,0,0,100,0,0,0,0,0,0,'',22,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Commander Arcus - Actionlist - Set Event Phase 1 (fighting)'),
(23434,0,10,0,61,0,100,0,0,0,0,0,0,'',22,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Commander Hobb - On Respawn - Set Event Phase 0'),
(23434,0,11,0,60,1,100,0,1000,1000,4000,4000,0,'',49,0,0,0,0,0,0,19,23440,50,0,0,0,0,0,'Commander Hobb - Update (phase 1) - Attack Closest Dragonmaw Skybreaker'),
(23452,0,10,0,61,0,100,0,0,0,0,0,0,'',22,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Commander Arcus - On Respawn - Set Event Phase 0'),
(23452,0,11,0,60,1,100,0,1000,1000,4000,4000,0,'',49,0,0,0,0,0,0,19,23441,50,0,0,0,0,0,'Commander Arcus - Update (phase 1) - Attack Closest Dragonmaw Skybreaker');

SELECT 'deadliest_trap_hobb' AS `check`,
 (SELECT COUNT(*) FROM `smart_scripts` WHERE `source_type`=0 AND `entryorguid` IN (23434,23440,23441,23452) AND `action_param1`=38370 AND `action_type`=11) AS `old_aimed_shot_0`,
 (SELECT COUNT(*) FROM `smart_scripts` WHERE `source_type`=0 AND `entryorguid` IN (23434,23452) AND `event_type`=60 AND `event_phase_mask`=1) AS `commander_targeting_2`;
