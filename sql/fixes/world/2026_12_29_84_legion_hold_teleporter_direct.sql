-- Invasion Point: Cataclysm, second follow-up to 2026_12_29_81: walking onto the pad still did nothing.
-- Even a triggered cast keeps Use Legion Teleporter's 3 s cast time in this core, and a spell with a cast time
-- fails at once on a moving player (Spell::prepare), silently for triggered casts. Only standing still worked.
-- The pad now teleports the player straight to each spell's destination (spell_target_position, TDB = AC),
-- with the same conditions as _81 (alive, Gaining Access rewarded, faction). _82's focus size stays harmless.
-- Safe to run twice; run after 2026_12_29_81.

DELETE FROM `smart_scripts` WHERE `entryorguid`=4560 AND `source_type`=2;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(4560,2,0,0,46,0,100,0,4560,0,0,0,62,530,0,0,0,0,0,7,0,0,0,-2832.71,1950.02,201.25,4.06,'Areatrigger Legion Hold Teleporter - On trigger - Teleport invoker to Invasion Point: Cataclysm (Alliance, 37387 destination)'),
(4560,2,1,0,46,0,100,0,4560,0,0,0,62,530,0,0,0,0,0,7,0,0,0,-2742.77,2727,124.81,5.29,'Areatrigger Legion Hold Teleporter - On trigger - Teleport invoker to Invasion Point: Cataclysm (Horde, 37389 destination)');

SELECT 'legion_hold_teleporter_direct' AS `check`,
 (SELECT COUNT(*) FROM `smart_scripts` WHERE `entryorguid`=4560 AND `source_type`=2 AND `action_type`=62) AS `teleport_rows_2`,
 (SELECT COUNT(*) FROM `conditions` WHERE `SourceTypeOrReferenceId`=22 AND `SourceEntry`=4560) AS `conditions_6`;
