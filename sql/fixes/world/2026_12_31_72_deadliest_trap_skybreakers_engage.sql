-- The Deadliest Trap Ever Laid (11097 Scryer / 11101 Aldor), Four 2026-12-31: the Dragonmaw Skybreakers shot down
-- a few defenders, then pulled back and hung in the air, out of a rogue's reach.
-- Their spawn spots (AzerothCore's) are 95-170 yd from the defender squads, and a creature only fights within
-- ~66 yd of its home unless it was hit in the last few seconds; once the nearest defenders died they flew home.
-- Their Shoot also had the "no combat movement" cast flag, so they stayed at bow range up in the air.
--  * On aggro each Skybreaker moves its home to the fight (above the defender squad), so it keeps fighting there
--    and comes back there after a reset.
--  * Shoot no longer stops their movement: between shots they close in on their target, down to ground level.
-- Safe to run twice.

UPDATE `smart_scripts` SET `action_param2`=0 WHERE `source_type`=0 AND `entryorguid` IN (23440,23441) AND `id`=0 AND `action_type`=11 AND `action_param1`=41440;

DELETE FROM `smart_scripts` WHERE `source_type`=0 AND `entryorguid` IN (23440,23441) AND `id`=6;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(23440,0,6,0,4,0,100,0,0,0,0,0,0,'',101,0,0,0,0,0,0,8,0,0,0,-4074,1048,42,1.57,'Dragonmaw Skybreaker - On Aggro - Set Home Position above the Sanctum defenders'),
(23441,0,6,0,4,0,100,0,0,0,0,0,0,'',101,0,0,0,0,0,0,8,0,0,0,-3080,678,-4,3.0,'Dragonmaw Skybreaker - On Aggro - Set Home Position above the Altar defenders');

SELECT 'skybreakers_engage' AS `check`,
 (SELECT COUNT(*) FROM `smart_scripts` WHERE `source_type`=0 AND `entryorguid` IN (23440,23441) AND `action_type`=101) AS `home_rows_2`,
 (SELECT COUNT(*) FROM `smart_scripts` WHERE `source_type`=0 AND `entryorguid` IN (23440,23441) AND `action_param1`=41440 AND `action_param2`=0) AS `shoot_moves_2`;
