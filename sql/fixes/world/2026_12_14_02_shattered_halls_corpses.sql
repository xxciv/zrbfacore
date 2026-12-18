-- The Shattered Halls (map 540): set-dressing corpses, 2026-12-14.
--
-- Found (Four, 2026-12-14): a "dead" Shattered Hand Zealot (guid 91950) by the fire in Porung's hall could be
-- targeted and showed as hostile. Five spawns are dressed as corpses by their own guid scripts, which cast Feign
-- Death (228659) on spawn: Zealots 91950 and 91953, Gladiators 91959 and 91960, Rabid Warhound 91977. They stayed
-- selectable, attackable mobs.
-- Changed: the same spawn event now also sets not selectable (0x2000000), immune to players (0x100) and immune to
-- NPCs (0x200), so they are only scenery. Live mobs of the same entries are untouched.
--
-- Safe to run again.
-- Undo: DELETE FROM `smart_scripts` WHERE `entryorguid` IN (-91950,-91953,-91959,-91960,-91977) AND `source_type` = 0 AND `id` = 1;

DELETE FROM `smart_scripts` WHERE `entryorguid` IN (-91950,-91953,-91959,-91960,-91977) AND `source_type` = 0 AND `id` = 1;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(-91950,0,1,0,11,0,100,0,0,0,0,0,0,'',18,33555200,0,0,0,0,0,1,0,0,0,0,0,0,0,'Shattered Hand Zealot (corpse) - On Spawn - Set not selectable, immune'),
(-91953,0,1,0,11,0,100,0,0,0,0,0,0,'',18,33555200,0,0,0,0,0,1,0,0,0,0,0,0,0,'Shattered Hand Zealot (corpse) - On Spawn - Set not selectable, immune'),
(-91959,0,1,0,11,0,100,0,0,0,0,0,0,'',18,33555200,0,0,0,0,0,1,0,0,0,0,0,0,0,'Shattered Hand Gladiator (corpse) - On Spawn - Set not selectable, immune'),
(-91960,0,1,0,11,0,100,0,0,0,0,0,0,'',18,33555200,0,0,0,0,0,1,0,0,0,0,0,0,0,'Shattered Hand Gladiator (corpse) - On Spawn - Set not selectable, immune'),
(-91977,0,1,0,11,0,100,0,0,0,0,0,0,'',18,33555200,0,0,0,0,0,1,0,0,0,0,0,0,0,'Rabid Warhound (corpse) - On Spawn - Set not selectable, immune');

-- Check: expect corpse rows 10
SELECT CONCAT('corpse rows ', (SELECT COUNT(*) FROM `smart_scripts` WHERE `entryorguid` IN (-91950,-91953,-91959,-91960,-91977) AND `source_type` = 0)) AS `check`;
