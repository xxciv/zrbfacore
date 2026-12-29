-- Invasion Point: Cataclysm: the return teleporter did nothing.
-- Areatriggers 4561 and 4562 ("Invasion Point, Cataclysm (Return Point)") have no teleport row in our data or in
-- TDB 8.3.7. AzerothCore sends both to Legion Hold at -3278.63, 2831.31, 123.01 (o 1.56), just north of the
-- outgoing pad. Done with SmartAI (no world_safe_locs entry needed). Safe to run twice.

DELETE FROM `areatrigger_scripts` WHERE `entry` IN (4561,4562);
INSERT INTO `areatrigger_scripts` (`entry`,`ScriptName`) VALUES (4561,'SmartTrigger'),(4562,'SmartTrigger');

DELETE FROM `smart_scripts` WHERE `entryorguid` IN (4561,4562) AND `source_type`=2;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(4561,2,0,0,46,0,100,0,4561,0,0,0,62,530,0,0,0,0,0,7,0,0,0,-3278.63,2831.31,123.01,1.56,'Areatrigger Invasion Point: Cataclysm return - On trigger - Teleport invoker to Legion Hold (AC)'),
(4562,2,0,0,46,0,100,0,4562,0,0,0,62,530,0,0,0,0,0,7,0,0,0,-3278.63,2831.31,123.01,1.56,'Areatrigger Invasion Point: Cataclysm return - On trigger - Teleport invoker to Legion Hold (AC)');

SELECT 'invasion_point_return' AS `check`,
 (SELECT COUNT(*) FROM `areatrigger_scripts` WHERE `entry` IN (4561,4562) AND `ScriptName`='SmartTrigger') AS `triggers_2`,
 (SELECT COUNT(*) FROM `smart_scripts` WHERE `entryorguid` IN (4561,4562) AND `source_type`=2) AS `rows_2`;
